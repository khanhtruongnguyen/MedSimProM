-- =====================================================================
-- MedSim Pro: Cộng đồng ẩn danh (Community Chat)
-- Chạy script này trong Supabase Dashboard -> SQL Editor
-- Script có tính idempotent (chạy lại nhiều lần không bị lỗi)
-- Cơ chế tự xóa:
--   1. Tự xóa sạch nếu 5 giờ liên tiếp không có tin nhắn mới
--   2. Luôn reset cứng toàn bộ phòng mỗi sau 2 ngày dù có tin mới hay không
-- Ẩn danh:
--   - Bảng community_messages KHÔNG chứa user_id / email / username thật
--   - Chỉ lưu sender_hash (xoay vòng mỗi chu kỳ 2 ngày) để phân biệt tin của mình
--   - Bảng community_message_owners chỉ dành riêng cho RPC & Admin (RLS chặn user thường)
-- =====================================================================

-- ── 1. Bảng trạng thái phòng chat (1 dòng duy nhất) ──────────────────
CREATE TABLE IF NOT EXISTS public.community_meta (
    id               int PRIMARY KEY DEFAULT 1 CHECK (id = 1),
    cycle_started_at timestamptz NOT NULL DEFAULT now(),
    last_message_at  timestamptz,
    updated_at       timestamptz NOT NULL DEFAULT now()
);

INSERT INTO public.community_meta (id)
VALUES (1)
ON CONFLICT (id) DO NOTHING;

-- ── 2. Bảng tin nhắn ẩn danh (KHÔNG lưu PII) ─────────────────────────
CREATE TABLE IF NOT EXISTS public.community_messages (
    id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    nickname    text NOT NULL CHECK (char_length(btrim(nickname)) BETWEEN 2 AND 24),
    content     text NOT NULL CHECK (char_length(btrim(content)) BETWEEN 1 AND 500),
    sender_hash text NOT NULL,
    created_at  timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_community_messages_created
    ON public.community_messages (created_at ASC);

-- ── 3. Bảng ánh xạ tác giả riêng tư (rate-limit & xóa tin) ───────────
CREATE TABLE IF NOT EXISTS public.community_message_owners (
    message_id uuid PRIMARY KEY REFERENCES public.community_messages(id) ON DELETE CASCADE,
    user_id    uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_community_owners_user_created
    ON public.community_message_owners (user_id, created_at DESC);

-- ── 4. Row Level Security (RLS) ──────────────────────────────────────
ALTER TABLE public.community_meta ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_message_owners ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS community_meta_select_auth ON public.community_meta;
CREATE POLICY community_meta_select_auth ON public.community_meta
    FOR SELECT
    TO authenticated
    USING (true);

DROP POLICY IF EXISTS community_messages_select_auth ON public.community_messages;
CREATE POLICY community_messages_select_auth ON public.community_messages
    FOR SELECT
    TO authenticated
    USING (true);

DROP POLICY IF EXISTS community_owners_select_admin ON public.community_message_owners;
CREATE POLICY community_owners_select_admin ON public.community_message_owners
    FOR SELECT
    TO authenticated
    USING (EXISTS (
        SELECT 1 FROM public.profiles
        WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
    ));

-- Không tạo policy INSERT/UPDATE/DELETE trực tiếp cho client:
-- mọi thao tác ghi đều đi qua các hàm RPC SECURITY DEFINER bên dưới.

-- ── 5. RPC dọn tự động & trả trạng thái chu kỳ ───────────────────────
CREATE OR REPLACE FUNCTION public.community_cleanup_and_status()
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_uid            uuid := auth.uid();
    v_meta           public.community_meta%ROWTYPE;
    v_cleared_reason text := NULL;
    v_now            timestamptz := now();
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Bạn cần đăng nhập để truy cập Cộng đồng.';
    END IF;

    INSERT INTO public.community_meta (id, cycle_started_at, last_message_at, updated_at)
    VALUES (1, v_now, NULL, v_now)
    ON CONFLICT (id) DO NOTHING;

    SELECT * INTO v_meta
    FROM public.community_meta
    WHERE id = 1
    FOR UPDATE;

    -- 1. Reset cứng mỗi 2 ngày dù có tin nhắn mới hay không
    IF v_now - v_meta.cycle_started_at >= interval '2 days' THEN
        DELETE FROM public.community_messages;
        UPDATE public.community_meta
        SET cycle_started_at = v_now,
            last_message_at  = NULL,
            updated_at       = v_now
        WHERE id = 1
        RETURNING * INTO v_meta;
        v_cleared_reason := 'cycle_2d';

    -- 2. Tự xóa nếu 5 giờ không có tin nhắn mới
    ELSIF v_meta.last_message_at IS NOT NULL
          AND v_now - v_meta.last_message_at >= interval '5 hours' THEN
        DELETE FROM public.community_messages;
        UPDATE public.community_meta
        SET last_message_at = NULL,
            updated_at      = v_now
        WHERE id = 1
        RETURNING * INTO v_meta;
        v_cleared_reason := 'inactivity_5h';
    END IF;

    RETURN jsonb_build_object(
        'cycle_started_at',    v_meta.cycle_started_at,
        'last_message_at',     v_meta.last_message_at,
        'next_cycle_reset_at', v_meta.cycle_started_at + interval '2 days',
        'inactivity_reset_at', CASE
            WHEN v_meta.last_message_at IS NOT NULL
            THEN v_meta.last_message_at + interval '5 hours'
            ELSE NULL
        END,
        'my_sender_hash', substr(md5(v_uid::text || ':' || v_meta.cycle_started_at::text), 1, 10),
        'cleared_reason', v_cleared_reason
    );
END;
$$;

-- ── 6. RPC gửi tin nhắn ẩn danh (có chống spam 2 giây) ───────────────
CREATE OR REPLACE FUNCTION public.community_send_message(
    p_nickname text,
    p_content  text
)
RETURNS public.community_messages
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_uid       uuid := auth.uid();
    v_is_active boolean := false;
    v_nick      text;
    v_body      text;
    v_last_own  timestamptz;
    v_cycle     timestamptz;
    v_hash      text;
    v_msg       public.community_messages%ROWTYPE;
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Bạn cần đăng nhập để gửi tin nhắn.';
    END IF;

    SELECT is_active INTO v_is_active
    FROM public.profiles
    WHERE id = v_uid;

    IF NOT COALESCE(v_is_active, false) THEN
        RAISE EXCEPTION 'Tài khoản của bạn đang bị vô hiệu hóa.';
    END IF;

    v_nick := btrim(COALESCE(p_nickname, ''));
    v_body := btrim(COALESCE(p_content, ''));

    IF char_length(v_nick) < 2 OR char_length(v_nick) > 24 THEN
        RAISE EXCEPTION 'Biệt danh phải từ 2 đến 24 ký tự.';
    END IF;

    IF char_length(v_body) < 1 OR char_length(v_body) > 500 THEN
        RAISE EXCEPTION 'Nội dung tin nhắn phải từ 1 đến 500 ký tự.';
    END IF;

    -- Dọn phòng trước nếu đã quá hạn 5h hoặc 2 ngày
    PERFORM public.community_cleanup_and_status();

    -- Chống spam: giãn cách tối thiểu 2 giây giữa 2 tin của cùng 1 user
    SELECT max(created_at) INTO v_last_own
    FROM public.community_message_owners
    WHERE user_id = v_uid;

    IF v_last_own IS NOT NULL AND now() - v_last_own < interval '2 seconds' THEN
        RAISE EXCEPTION 'Bạn nhắn hơi nhanh, chờ 2 giây rồi gửi lại nhé.';
    END IF;

    SELECT cycle_started_at INTO v_cycle
    FROM public.community_meta
    WHERE id = 1;

    v_hash := substr(md5(v_uid::text || ':' || v_cycle::text), 1, 10);

    INSERT INTO public.community_messages (nickname, content, sender_hash)
    VALUES (v_nick, v_body, v_hash)
    RETURNING * INTO v_msg;

    INSERT INTO public.community_message_owners (message_id, user_id, created_at)
    VALUES (v_msg.id, v_uid, v_msg.created_at);

    UPDATE public.community_meta
    SET last_message_at = v_msg.created_at,
        updated_at      = now()
    WHERE id = 1;

    RETURN v_msg;
END;
$$;

-- ── 7. RPC xóa tin nhắn (tác giả tự xóa hoặc admin xóa) ──────────────
CREATE OR REPLACE FUNCTION public.community_delete_message(p_message_id uuid)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_uid      uuid := auth.uid();
    v_is_admin boolean := false;
    v_owner    uuid;
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Bạn cần đăng nhập để thực hiện thao tác này.';
    END IF;

    SELECT EXISTS (
        SELECT 1 FROM public.profiles
        WHERE id = v_uid AND role = 'admin'
    ) INTO v_is_admin;

    SELECT user_id INTO v_owner
    FROM public.community_message_owners
    WHERE message_id = p_message_id;

    IF v_owner IS NULL THEN
        RETURN false;
    END IF;

    IF v_owner <> v_uid AND NOT v_is_admin THEN
        RAISE EXCEPTION 'Bạn không có quyền xóa tin nhắn này.';
    END IF;

    DELETE FROM public.community_messages WHERE id = p_message_id;

    UPDATE public.community_meta
    SET last_message_at = (SELECT max(created_at) FROM public.community_messages),
        updated_at      = now()
    WHERE id = 1;

    RETURN true;
END;
$$;

-- ── 8. RPC reset phòng thủ công (chỉ Admin) ──────────────────────────
CREATE OR REPLACE FUNCTION public.community_reset_room()
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_uid      uuid := auth.uid();
    v_is_admin boolean := false;
    v_now      timestamptz := now();
BEGIN
    IF v_uid IS NULL THEN
        RAISE EXCEPTION 'Bạn cần đăng nhập để thực hiện thao tác này.';
    END IF;

    SELECT EXISTS (
        SELECT 1 FROM public.profiles
        WHERE id = v_uid AND role = 'admin'
    ) INTO v_is_admin;

    IF NOT v_is_admin THEN
        RAISE EXCEPTION 'Chỉ admin mới có quyền reset phòng chat.';
    END IF;

    DELETE FROM public.community_messages;

    INSERT INTO public.community_meta (id, cycle_started_at, last_message_at, updated_at)
    VALUES (1, v_now, NULL, v_now)
    ON CONFLICT (id) DO UPDATE
    SET cycle_started_at = v_now,
        last_message_at  = NULL,
        updated_at       = v_now;

    RETURN jsonb_build_object(
        'cycle_started_at',    v_now,
        'last_message_at',     NULL,
        'next_cycle_reset_at', v_now + interval '2 days',
        'inactivity_reset_at', NULL,
        'my_sender_hash',      substr(md5(v_uid::text || ':' || v_now::text), 1, 10),
        'cleared_reason',      'manual_reset'
    );
END;
$$;

-- Cấp quyền gọi RPC cho tài khoản đã đăng nhập
GRANT EXECUTE ON FUNCTION public.community_cleanup_and_status() TO authenticated;
GRANT EXECUTE ON FUNCTION public.community_send_message(text, text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.community_delete_message(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.community_reset_room() TO authenticated;

-- ── 9. Bật Supabase Realtime cho 2 bảng công khai ────────────────────
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_publication WHERE pubname = 'supabase_realtime') THEN
        IF NOT EXISTS (
            SELECT 1 FROM pg_publication_tables
            WHERE pubname = 'supabase_realtime'
              AND schemaname = 'public'
              AND tablename = 'community_messages'
        ) THEN
            ALTER PUBLICATION supabase_realtime ADD TABLE public.community_messages;
        END IF;

        IF NOT EXISTS (
            SELECT 1 FROM pg_publication_tables
            WHERE pubname = 'supabase_realtime'
              AND schemaname = 'public'
              AND tablename = 'community_meta'
        ) THEN
            ALTER PUBLICATION supabase_realtime ADD TABLE public.community_meta;
        END IF;
    END IF;
END;
$$;
