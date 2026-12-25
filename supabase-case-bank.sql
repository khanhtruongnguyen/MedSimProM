-- =====================================================================
-- MedSim Pro: Cơ sở dữ liệu Case Bank & Đóng góp Case kèm ảnh
-- Chạy script này trong Supabase Dashboard -> SQL Editor
-- Script có tính idempotent (chạy lại nhiều lần không bị lỗi)
-- =====================================================================

-- ── 1. Bảng public.case_bank (Kho case chính thức) ──────────────────
CREATE TABLE IF NOT EXISTS public.case_bank (
    id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    title        text NOT NULL,
    specialty    text NOT NULL,
    difficulty   text NOT NULL CHECK (difficulty IN ('basic', 'medium', 'expert')),
    tags         text[] NOT NULL DEFAULT '{}',
    case_content text NOT NULL,
    answer_key   text NOT NULL,
    created_by   uuid REFERENCES auth.users(id) ON DELETE SET NULL,
    created_at   timestamptz NOT NULL DEFAULT now(),
    updated_at   timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_case_bank_filter
    ON public.case_bank (specialty, difficulty);

ALTER TABLE public.case_bank ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS case_bank_select_auth ON public.case_bank;
CREATE POLICY case_bank_select_auth ON public.case_bank
    FOR SELECT
    TO authenticated
    USING (true);

DROP POLICY IF EXISTS case_bank_admin_insert ON public.case_bank;
CREATE POLICY case_bank_admin_insert ON public.case_bank
    FOR INSERT
    TO authenticated
    WITH CHECK (EXISTS (
        SELECT 1 FROM public.profiles
        WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
    ));

DROP POLICY IF EXISTS case_bank_admin_update ON public.case_bank;
CREATE POLICY case_bank_admin_update ON public.case_bank
    FOR UPDATE
    TO authenticated
    USING (EXISTS (
        SELECT 1 FROM public.profiles
        WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
    ))
    WITH CHECK (EXISTS (
        SELECT 1 FROM public.profiles
        WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
    ));

DROP POLICY IF EXISTS case_bank_admin_delete ON public.case_bank;
CREATE POLICY case_bank_admin_delete ON public.case_bank
    FOR DELETE
    TO authenticated
    USING (EXISTS (
        SELECT 1 FROM public.profiles
        WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
    ));

-- ── 2. Bảng public.case_contributions (Đóng góp từ người dùng) ──────
CREATE TABLE IF NOT EXISTS public.case_contributions (
    id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id      uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    username     text NOT NULL DEFAULT '',
    title        text NOT NULL,
    specialty    text NOT NULL,
    difficulty   text NOT NULL CHECK (difficulty IN ('basic', 'medium', 'expert')),
    case_content text NOT NULL DEFAULT '',
    answer_key   text NOT NULL DEFAULT '',
    note         text NOT NULL DEFAULT '',
    image_paths  text[] NOT NULL DEFAULT '{}',
    created_at   timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_case_contributions_created
    ON public.case_contributions (created_at DESC);

ALTER TABLE public.case_contributions ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS contributions_insert_own ON public.case_contributions;
CREATE POLICY contributions_insert_own ON public.case_contributions
    FOR INSERT
    TO authenticated
    WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS contributions_select_own_or_admin ON public.case_contributions;
CREATE POLICY contributions_select_own_or_admin ON public.case_contributions
    FOR SELECT
    TO authenticated
    USING (
        auth.uid() = user_id
        OR EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
        )
    );

DROP POLICY IF EXISTS contributions_delete_admin_or_own ON public.case_contributions;
CREATE POLICY contributions_delete_admin_or_own ON public.case_contributions
    FOR DELETE
    TO authenticated
    USING (
        auth.uid() = user_id
        OR EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
        )
    );

-- ── 3. Storage bucket cho ảnh đóng góp (private, tối đa 5MB/ảnh) ────
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
    'case-contributions',
    'case-contributions',
    false,
    5242880,
    ARRAY['image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS contrib_img_insert ON storage.objects;
CREATE POLICY contrib_img_insert ON storage.objects
    FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'case-contributions'
        AND (storage.foldername(name))[1] = auth.uid()::text
    );

DROP POLICY IF EXISTS contrib_img_select ON storage.objects;
CREATE POLICY contrib_img_select ON storage.objects
    FOR SELECT
    TO authenticated
    USING (
        bucket_id = 'case-contributions'
        AND (
            (storage.foldername(name))[1] = auth.uid()::text
            OR EXISTS (
                SELECT 1 FROM public.profiles
                WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
            )
        )
    );

DROP POLICY IF EXISTS contrib_img_delete ON storage.objects;
CREATE POLICY contrib_img_delete ON storage.objects
    FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'case-contributions'
        AND (
            (storage.foldername(name))[1] = auth.uid()::text
            OR EXISTS (
                SELECT 1 FROM public.profiles
                WHERE profiles.id = auth.uid() AND profiles.role = 'admin'
            )
        )
    );
