-- =====================================================================
-- MedSim Pro: Bộ test môn học (Subject Test Bank) — Zero-Leak Security
-- Chạy script này trong Supabase Dashboard -> SQL Editor
-- Script có tính idempotent (chạy lại nhiều lần không bị lỗi)
-- =====================================================================

-- ── 1. Bảng public.test_subjects (Danh mục môn học) ─────────────────
CREATE TABLE IF NOT EXISTS public.test_subjects (
    id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    code        text NOT NULL UNIQUE,
    name        text NOT NULL,
    description text NOT NULL DEFAULT '',
    sort_order  int NOT NULL DEFAULT 0,
    is_active   boolean NOT NULL DEFAULT true,
    created_by  uuid REFERENCES auth.users(id) ON DELETE SET NULL,
    created_at  timestamptz NOT NULL DEFAULT now(),
    updated_at  timestamptz NOT NULL DEFAULT now()
);

-- ── 2. Bảng public.test_questions (Ngân hàng câu hỏi) ───────────────
CREATE TABLE IF NOT EXISTS public.test_questions (
    id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    subject_id    uuid NOT NULL REFERENCES public.test_subjects(id) ON DELETE CASCADE,
    question_code text NOT NULL DEFAULT '',
    question_type text NOT NULL DEFAULT 'single' CHECK (question_type IN ('single', 'multi', 'true_false')),
    stem          text NOT NULL,
    options       jsonb NOT NULL,
    correct_keys  text[] NOT NULL,
    explanation   text NOT NULL DEFAULT '',
    source_note   text NOT NULL DEFAULT '',
    chapter       text NOT NULL DEFAULT '',
    exam_year     int,
    difficulty    text NOT NULL DEFAULT 'medium' CHECK (difficulty IN ('basic', 'medium', 'expert')),
    tags          text[] NOT NULL DEFAULT '{}',
    is_active     boolean NOT NULL DEFAULT true,
    created_by    uuid REFERENCES auth.users(id) ON DELETE SET NULL,
    created_at    timestamptz NOT NULL DEFAULT now(),
    updated_at    timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_test_questions_filter
    ON public.test_questions (subject_id, is_active, chapter, difficulty, exam_year);

CREATE UNIQUE INDEX IF NOT EXISTS ux_test_questions_subject_code
    ON public.test_questions (subject_id, question_code)
    WHERE question_code <> '';

-- ── 3. Bảng public.test_daily_unlocks (Quota mở câu theo ngày VN) ───
CREATE TABLE IF NOT EXISTS public.test_daily_unlocks (
    user_id       uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    usage_date    date NOT NULL,
    question_id   uuid NOT NULL REFERENCES public.test_questions(id) ON DELETE CASCADE,
    unlocked_at   timestamptz NOT NULL DEFAULT now(),
    answered_at   timestamptz,
    selected_keys text[],
    is_correct    boolean,
    PRIMARY KEY (user_id, usage_date, question_id)
);

CREATE INDEX IF NOT EXISTS idx_test_daily_unlocks_user_date
    ON public.test_daily_unlocks (user_id, usage_date);

-- ── 4. Bảng public.test_user_progress (Lịch sử luyện tập cá nhân) ───
CREATE TABLE IF NOT EXISTS public.test_user_progress (
    user_id            uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    question_id        uuid NOT NULL REFERENCES public.test_questions(id) ON DELETE CASCADE,
    last_selected_keys text[] NOT NULL DEFAULT '{}',
    last_is_correct    boolean,
    attempts_count     int NOT NULL DEFAULT 0,
    correct_count      int NOT NULL DEFAULT 0,
    last_attempted_at  timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, question_id)
);

-- ── 5. KHÓA BẢO MẬT TUYỆT ĐỐI (Chặn truy cập trực tiếp từ client) ───
-- Chỉ Cloudflare Worker dùng SUPABASE_SERVICE_KEY mới đọc/ghi được.
-- Tài khoản free/vip/pro gọi trực tiếp PostgREST bằng JWT sẽ bị từ chối.
ALTER TABLE public.test_subjects       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.test_questions      ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.test_daily_unlocks  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.test_user_progress  ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.test_subjects       FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE public.test_questions      FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE public.test_daily_unlocks  FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE public.test_user_progress  FROM PUBLIC, anon, authenticated;

GRANT ALL ON TABLE public.test_subjects       TO service_role;
GRANT ALL ON TABLE public.test_questions      TO service_role;
GRANT ALL ON TABLE public.test_daily_unlocks  TO service_role;
GRANT ALL ON TABLE public.test_user_progress  TO service_role;

-- ── 6. RPC 1: Tổng quan danh sách môn học & tiến độ ─────────────────
CREATE OR REPLACE FUNCTION public.get_test_subjects_summary(
    p_user_id    uuid,
    p_usage_date date
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_used_today int := 0;
    v_subjects   jsonb := '[]'::jsonb;
BEGIN
    SELECT COUNT(*)::int
    INTO v_used_today
    FROM public.test_daily_unlocks u
    WHERE u.user_id = p_user_id
      AND u.usage_date = p_usage_date;

    SELECT COALESCE(jsonb_agg(row_json ORDER BY sort_order ASC, name ASC), '[]'::jsonb)
    INTO v_subjects
    FROM (
        SELECT
            s.sort_order,
            s.name,
            jsonb_build_object(
                'id',              s.id,
                'code',            s.code,
                'name',            s.name,
                'description',     s.description,
                'sort_order',      s.sort_order,
                'total_questions', COUNT(q.id)::int,
                'chapters',        COALESCE(
                    (SELECT jsonb_agg(ch ORDER BY ch)
                     FROM (SELECT DISTINCT q2.chapter AS ch
                           FROM public.test_questions q2
                           WHERE q2.subject_id = s.id AND q2.is_active = true AND q2.chapter <> '') t_ch),
                    '[]'::jsonb
                ),
                'years',           COALESCE(
                    (SELECT jsonb_agg(yr ORDER BY yr DESC)
                     FROM (SELECT DISTINCT q3.exam_year AS yr
                           FROM public.test_questions q3
                           WHERE q3.subject_id = s.id AND q3.is_active = true AND q3.exam_year IS NOT NULL) t_yr),
                    '[]'::jsonb
                ),
                'attempted_count', COUNT(p.question_id)::int,
                'correct_count',   COALESCE(SUM(CASE WHEN p.last_is_correct = true THEN 1 ELSE 0 END), 0)::int
            ) AS row_json
        FROM public.test_subjects s
        LEFT JOIN public.test_questions q
               ON q.subject_id = s.id AND q.is_active = true
        LEFT JOIN public.test_user_progress p
               ON p.question_id = q.id AND p.user_id = p_user_id
        WHERE s.is_active = true
        GROUP BY s.id, s.code, s.name, s.description, s.sort_order
    ) sub;

    RETURN jsonb_build_object(
        'used_today', v_used_today,
        'subjects',   v_subjects
    );
END;
$$;

-- ── 7. RPC 2: Rút câu hỏi (khóa advisory tránh lách quota đồng thời) ─
-- KHÔNG BAO GIỜ trả về correct_keys, explanation, hay source_note.
CREATE OR REPLACE FUNCTION public.claim_test_questions(
    p_user_id         uuid,
    p_usage_date      date,
    p_subject_id      uuid,
    p_requested_count int,
    p_daily_limit     int,
    p_chapter         text DEFAULT NULL,
    p_difficulty      text DEFAULT NULL,
    p_exam_year       int DEFAULT NULL,
    p_filter_mode     text DEFAULT 'all',
    p_order_mode      text DEFAULT 'random'
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_used      int := 0;
    v_take      int := 0;
    v_questions jsonb := '[]'::jsonb;
    v_chapter   text := NULLIF(btrim(COALESCE(p_chapter, '')), '');
    v_diff      text := NULLIF(btrim(COALESCE(p_difficulty, '')), '');
    v_filter    text := COALESCE(NULLIF(btrim(p_filter_mode), ''), 'all');
    v_order     text := COALESCE(NULLIF(btrim(p_order_mode), ''), 'random');
    v_claimed   uuid[];
BEGIN
    -- Khóa giao dịch theo user + ngày để 2 request gửi cùng lúc không thể vượt quota
    PERFORM pg_advisory_xact_lock(hashtext('test_quota:' || p_user_id::text || ':' || p_usage_date::text));

    SELECT COUNT(*)::int
    INTO v_used
    FROM public.test_daily_unlocks u
    WHERE u.user_id = p_user_id
      AND u.usage_date = p_usage_date;

    IF p_daily_limit IS NOT NULL THEN
        -- Tài khoản bị giới hạn (free / vip)
        v_take := LEAST(GREATEST(1, COALESCE(p_requested_count, 10)), GREATEST(0, p_daily_limit - v_used));

        IF v_take > 0 THEN
            WITH candidates AS (
                SELECT q.id
                FROM public.test_questions q
                LEFT JOIN public.test_user_progress p
                       ON p.question_id = q.id AND p.user_id = p_user_id
                LEFT JOIN public.test_daily_unlocks u
                       ON u.question_id = q.id AND u.user_id = p_user_id AND u.usage_date = p_usage_date
                WHERE q.subject_id = p_subject_id
                  AND q.is_active = true
                  AND u.question_id IS NULL
                  AND (v_chapter IS NULL OR q.chapter = v_chapter)
                  AND (v_diff IS NULL OR v_diff = 'all' OR q.difficulty = v_diff)
                  AND (p_exam_year IS NULL OR q.exam_year = p_exam_year)
                ORDER BY
                    CASE WHEN p.question_id IS NULL THEN 0 ELSE 1 END ASC,
                    random()
                LIMIT v_take
            ),
            inserted AS (
                INSERT INTO public.test_daily_unlocks (user_id, usage_date, question_id)
                SELECT p_user_id, p_usage_date, c.id
                FROM candidates c
                ON CONFLICT (user_id, usage_date, question_id) DO NOTHING
                RETURNING question_id
            )
            SELECT COALESCE(array_agg(question_id), ARRAY[]::uuid[])
            INTO v_claimed
            FROM inserted;

            SELECT COALESCE(jsonb_agg(
                jsonb_build_object(
                    'id',            q.id,
                    'subject_id',    q.subject_id,
                    'question_code', q.question_code,
                    'question_type', q.question_type,
                    'stem',          q.stem,
                    'options',       q.options,
                    'chapter',       q.chapter,
                    'exam_year',     q.exam_year,
                    'difficulty',    q.difficulty,
                    'tags',          q.tags
                ) ORDER BY random()
            ), '[]'::jsonb)
            INTO v_questions
            FROM public.test_questions q
            WHERE q.id = ANY(COALESCE(v_claimed, ARRAY[]::uuid[]));
        END IF;

        SELECT COUNT(*)::int
        INTO v_used
        FROM public.test_daily_unlocks u
        WHERE u.user_id = p_user_id
          AND u.usage_date = p_usage_date;
    ELSE
        -- Tài khoản không giới hạn (pro / ultra / admin)
        v_take := LEAST(GREATEST(1, COALESCE(p_requested_count, 20)), 200);

        IF v_order = 'sequential' THEN
            SELECT COALESCE(jsonb_agg(row_json ORDER BY sort_code ASC, sort_created ASC), '[]'::jsonb)
            INTO v_questions
            FROM (
                SELECT
                    q.question_code AS sort_code,
                    q.created_at    AS sort_created,
                    jsonb_build_object(
                        'id',            q.id,
                        'subject_id',    q.subject_id,
                        'question_code', q.question_code,
                        'question_type', q.question_type,
                        'stem',          q.stem,
                        'options',       q.options,
                        'chapter',       q.chapter,
                        'exam_year',     q.exam_year,
                        'difficulty',    q.difficulty,
                        'tags',          q.tags
                    ) AS row_json
                FROM public.test_questions q
                LEFT JOIN public.test_user_progress p
                       ON p.question_id = q.id AND p.user_id = p_user_id
                WHERE q.subject_id = p_subject_id
                  AND q.is_active = true
                  AND (v_chapter IS NULL OR q.chapter = v_chapter)
                  AND (v_diff IS NULL OR v_diff = 'all' OR q.difficulty = v_diff)
                  AND (p_exam_year IS NULL OR q.exam_year = p_exam_year)
                  AND (
                      v_filter = 'all'
                      OR (v_filter = 'unseen' AND p.question_id IS NULL)
                      OR (v_filter = 'wrong'  AND p.last_is_correct = false)
                  )
                ORDER BY q.question_code ASC, q.created_at ASC
                LIMIT v_take
            ) t_seq;
        ELSE
            SELECT COALESCE(jsonb_agg(row_json), '[]'::jsonb)
            INTO v_questions
            FROM (
                SELECT
                    jsonb_build_object(
                        'id',            q.id,
                        'subject_id',    q.subject_id,
                        'question_code', q.question_code,
                        'question_type', q.question_type,
                        'stem',          q.stem,
                        'options',       q.options,
                        'chapter',       q.chapter,
                        'exam_year',     q.exam_year,
                        'difficulty',    q.difficulty,
                        'tags',          q.tags
                    ) AS row_json
                FROM public.test_questions q
                LEFT JOIN public.test_user_progress p
                       ON p.question_id = q.id AND p.user_id = p_user_id
                WHERE q.subject_id = p_subject_id
                  AND q.is_active = true
                  AND (v_chapter IS NULL OR q.chapter = v_chapter)
                  AND (v_diff IS NULL OR v_diff = 'all' OR q.difficulty = v_diff)
                  AND (p_exam_year IS NULL OR q.exam_year = p_exam_year)
                  AND (
                      v_filter = 'all'
                      OR (v_filter = 'unseen' AND p.question_id IS NULL)
                      OR (v_filter = 'wrong'  AND p.last_is_correct = false)
                  )
                ORDER BY random()
                LIMIT v_take
            ) t_rnd;
        END IF;
    END IF;

    RETURN jsonb_build_object(
        'used_today', v_used,
        'questions',  v_questions
    );
END;
$$;

-- ── 8. RPC 3: Xem lại các câu đã mở trong ngày hôm nay ──────────────
-- Chỉ trả đáp án & giải thích cho câu mà user đã nộp bài (answered_at IS NOT NULL).
CREATE OR REPLACE FUNCTION public.get_today_unlocked_questions(
    p_user_id    uuid,
    p_usage_date date,
    p_subject_id uuid DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_used_today int := 0;
    v_questions  jsonb := '[]'::jsonb;
BEGIN
    SELECT COUNT(*)::int
    INTO v_used_today
    FROM public.test_daily_unlocks u
    WHERE u.user_id = p_user_id
      AND u.usage_date = p_usage_date;

    SELECT COALESCE(jsonb_agg(row_json ORDER BY unlocked_at ASC), '[]'::jsonb)
    INTO v_questions
    FROM (
        SELECT
            u.unlocked_at,
            CASE
                WHEN u.answered_at IS NOT NULL THEN
                    jsonb_build_object(
                        'id',            q.id,
                        'subject_id',    q.subject_id,
                        'question_code', q.question_code,
                        'question_type', q.question_type,
                        'stem',          q.stem,
                        'options',       q.options,
                        'chapter',       q.chapter,
                        'exam_year',     q.exam_year,
                        'difficulty',    q.difficulty,
                        'tags',          q.tags,
                        'answered',      true,
                        'selected_keys', COALESCE(u.selected_keys, ARRAY[]::text[]),
                        'is_correct',    u.is_correct,
                        'correct_keys',  q.correct_keys,
                        'explanation',   q.explanation,
                        'source_note',   q.source_note
                    )
                ELSE
                    jsonb_build_object(
                        'id',            q.id,
                        'subject_id',    q.subject_id,
                        'question_code', q.question_code,
                        'question_type', q.question_type,
                        'stem',          q.stem,
                        'options',       q.options,
                        'chapter',       q.chapter,
                        'exam_year',     q.exam_year,
                        'difficulty',    q.difficulty,
                        'tags',          q.tags,
                        'answered',      false
                    )
            END AS row_json
        FROM public.test_daily_unlocks u
        JOIN public.test_questions q ON q.id = u.question_id
        WHERE u.user_id = p_user_id
          AND u.usage_date = p_usage_date
          AND (p_subject_id IS NULL OR q.subject_id = p_subject_id)
    ) sub;

    RETURN jsonb_build_object(
        'used_today', v_used_today,
        'questions',  v_questions
    );
END;
$$;

-- ── 9. Khóa quyền gọi RPC: CHỈ service_role được phép thực thi ──────
REVOKE ALL ON FUNCTION public.get_test_subjects_summary(uuid, date) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.claim_test_questions(uuid, date, uuid, int, int, text, text, int, text, text) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.get_today_unlocked_questions(uuid, date, uuid) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.get_test_subjects_summary(uuid, date) TO service_role;
GRANT EXECUTE ON FUNCTION public.claim_test_questions(uuid, date, uuid, int, int, text, text, int, text, text) TO service_role;
GRANT EXECUTE ON FUNCTION public.get_today_unlocked_questions(uuid, date, uuid) TO service_role;
