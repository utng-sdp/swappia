-- ==============================================================================
-- MIGRACIÓN COMPLETA CONSOLIDADA PARA SUPABASE (Swappia)
-- Ejecuta este script completo en: Supabase Dashboard -> SQL Editor -> New Query -> Run
-- Es idempotente: puedes correrlo aunque algunas tablas o políticas ya existan.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. TABLA PROFILES + TRIGGER DE REGISTRO AUTOMÁTICO
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    nombre TEXT NOT NULL,
    colonia_comunidad TEXT NOT NULL,
    telefono TEXT NOT NULL,
    calificacion_acumulada NUMERIC(3, 2) DEFAULT 0.0 CHECK (calificacion_acumulada >= 0.0 AND calificacion_acumulada <= 5.0),
    total_calificaciones INTEGER DEFAULT 0 CHECK (total_calificaciones >= 0),
    rating_avg NUMERIC(3, 2) DEFAULT 0.0 CHECK (rating_avg >= 0.0 AND rating_avg <= 5.0),
    foto_url TEXT,
    fecha_registro TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

ALTER TABLE public.profiles
    ADD COLUMN IF NOT EXISTS rating_avg NUMERIC(3, 2) DEFAULT 0.0
    CHECK (rating_avg >= 0.0 AND rating_avg <= 5.0);

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Permitir lectura de perfiles a usuarios autenticados" ON public.profiles;
CREATE POLICY "Permitir lectura de perfiles a usuarios autenticados"
    ON public.profiles FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS "Permitir a usuarios insertar su propio perfil" ON public.profiles;
CREATE POLICY "Permitir a usuarios insertar su propio perfil"
    ON public.profiles FOR INSERT TO authenticated WITH CHECK (auth.uid() = id);

DROP POLICY IF EXISTS "Permitir a usuarios actualizar su propio perfil" ON public.profiles;
CREATE POLICY "Permitir a usuarios actualizar su propio perfil"
    ON public.profiles FOR UPDATE TO authenticated
    USING (auth.uid() = id) WITH CHECK (auth.uid() = id);

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.profiles (id, nombre, colonia_comunidad, telefono, foto_url)
    VALUES (
        new.id,
        COALESCE(new.raw_user_meta_data->>'nombre', 'Vecino Swappia'),
        COALESCE(new.raw_user_meta_data->>'colonia_comunidad', new.raw_user_meta_data->>'colonia', 'Dolores Hidalgo'),
        COALESCE(new.raw_user_meta_data->>'telefono', ''),
        new.raw_user_meta_data->>'foto_url'
    )
    ON CONFLICT (id) DO NOTHING;
    RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- ------------------------------------------------------------------------------
-- 2. TABLA OFFERS + BUCKET DE STORAGE (offer_images)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.offers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    usuario_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    titulo TEXT NOT NULL CHECK (char_length(trim(titulo)) >= 3),
    descripcion TEXT NOT NULL CHECK (char_length(trim(descripcion)) >= 5),
    categoria TEXT NOT NULL,
    colonia_comunidad TEXT NOT NULL,
    foto_url TEXT NOT NULL,
    modalidad TEXT NOT NULL DEFAULT 'trueque' CHECK (modalidad IN ('trueque', 'dinero', 'mixto')),
    lo_que_busca TEXT,
    precio_estimado NUMERIC(10, 2) CHECK (precio_estimado IS NULL OR precio_estimado >= 0),
    fecha_publicacion TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    activa BOOLEAN DEFAULT true NOT NULL,
    estado TEXT NOT NULL DEFAULT 'disponible'
);

ALTER TABLE public.offers
    ADD COLUMN IF NOT EXISTS estado TEXT NOT NULL DEFAULT 'disponible';

CREATE INDEX IF NOT EXISTS idx_offers_colonia ON public.offers(colonia_comunidad);
CREATE INDEX IF NOT EXISTS idx_offers_usuario ON public.offers(usuario_id);
CREATE INDEX IF NOT EXISTS idx_offers_activa_fecha ON public.offers(activa, fecha_publicacion DESC);
CREATE INDEX IF NOT EXISTS idx_offers_categoria ON public.offers(categoria);
CREATE INDEX IF NOT EXISTS idx_offers_colonia_fecha ON public.offers(colonia_comunidad, fecha_publicacion DESC) WHERE activa = true;
CREATE INDEX IF NOT EXISTS idx_offers_categoria_fecha ON public.offers(categoria, fecha_publicacion DESC) WHERE activa = true;
CREATE INDEX IF NOT EXISTS idx_offers_colonia_categoria_fecha ON public.offers(colonia_comunidad, categoria, fecha_publicacion DESC) WHERE activa = true;

ALTER TABLE public.offers ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Permitir lectura publica de ofertas activas" ON public.offers;
CREATE POLICY "Permitir lectura publica de ofertas activas"
    ON public.offers FOR SELECT USING (activa = true);

DROP POLICY IF EXISTS "Permitir crear ofertas a usuarios autenticados" ON public.offers;
CREATE POLICY "Permitir crear ofertas a usuarios autenticados"
    ON public.offers FOR INSERT TO authenticated WITH CHECK (auth.uid() = usuario_id);

DROP POLICY IF EXISTS "Permitir modificar ofertas al propietario" ON public.offers;
CREATE POLICY "Permitir modificar ofertas al propietario"
    ON public.offers FOR UPDATE TO authenticated
    USING (auth.uid() = usuario_id) WITH CHECK (auth.uid() = usuario_id);

DROP POLICY IF EXISTS "Permitir eliminar ofertas al propietario" ON public.offers;
CREATE POLICY "Permitir eliminar ofertas al propietario"
    ON public.offers FOR DELETE TO authenticated USING (auth.uid() = usuario_id);

-- Bucket de imágenes
INSERT INTO storage.buckets (id, name, public)
VALUES ('offer_images', 'offer_images', true)
ON CONFLICT (id) DO UPDATE SET public = true;

DROP POLICY IF EXISTS "Permitir lectura publica de fotos de ofertas" ON storage.objects;
CREATE POLICY "Permitir lectura publica de fotos de ofertas"
    ON storage.objects FOR SELECT USING (bucket_id = 'offer_images');

DROP POLICY IF EXISTS "Permitir subir fotos de ofertas a usuarios autenticados" ON storage.objects;
CREATE POLICY "Permitir subir fotos de ofertas a usuarios autenticados"
    ON storage.objects FOR INSERT TO authenticated WITH CHECK (bucket_id = 'offer_images');

DROP POLICY IF EXISTS "Permitir actualizar fotos al propietario" ON storage.objects;
CREATE POLICY "Permitir actualizar fotos al propietario"
    ON storage.objects FOR UPDATE TO authenticated
    USING (bucket_id = 'offer_images' AND auth.uid() = owner);

DROP POLICY IF EXISTS "Permitir eliminar fotos al propietario" ON storage.objects;
CREATE POLICY "Permitir eliminar fotos al propietario"
    ON storage.objects FOR DELETE TO authenticated
    USING (bucket_id = 'offer_images' AND auth.uid() = owner);

-- ------------------------------------------------------------------------------
-- 3. TABLA EXCHANGES + REALTIME
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.exchanges (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    offer_id UUID NOT NULL REFERENCES public.offers(id) ON DELETE CASCADE,
    usuario_proponente_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    usuario_receptor_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    modalidad TEXT NOT NULL DEFAULT 'trueque' CHECK (modalidad IN ('trueque', 'dinero', 'mixto')),
    propuesta TEXT NOT NULL CHECK (char_length(trim(propuesta)) >= 3),
    monto_efectivo NUMERIC(10, 2) CHECK (monto_efectivo IS NULL OR monto_efectivo >= 0),
    bien_ofrecido_id UUID REFERENCES public.offers(id) ON DELETE SET NULL,
    bien_ofrecido_titulo TEXT,
    estado TEXT NOT NULL DEFAULT 'pendiente_aceptacion'
        CHECK (estado IN ('pendiente_aceptacion', 'en_propuesta', 'aceptada', 'rechazada', 'cancelada', 'completada')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE INDEX IF NOT EXISTS idx_exchanges_offer ON public.exchanges(offer_id);
CREATE INDEX IF NOT EXISTS idx_exchanges_proponente ON public.exchanges(usuario_proponente_id);
CREATE INDEX IF NOT EXISTS idx_exchanges_receptor ON public.exchanges(usuario_receptor_id);
CREATE INDEX IF NOT EXISTS idx_exchanges_estado ON public.exchanges(estado, created_at DESC);

ALTER TABLE public.exchanges ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Permitir ver propuestas a participantes" ON public.exchanges;
CREATE POLICY "Permitir ver propuestas a participantes"
    ON public.exchanges FOR SELECT TO authenticated
    USING (auth.uid() = usuario_proponente_id OR auth.uid() = usuario_receptor_id);

DROP POLICY IF EXISTS "Permitir crear propuestas al proponente autenticado" ON public.exchanges;
CREATE POLICY "Permitir crear propuestas al proponente autenticado"
    ON public.exchanges FOR INSERT TO authenticated
    WITH CHECK (auth.uid() = usuario_proponente_id);

DROP POLICY IF EXISTS "Permitir actualizar estado a participantes" ON public.exchanges;
CREATE POLICY "Permitir actualizar estado a participantes"
    ON public.exchanges FOR UPDATE TO authenticated
    USING (auth.uid() = usuario_proponente_id OR auth.uid() = usuario_receptor_id)
    WITH CHECK (auth.uid() = usuario_proponente_id OR auth.uid() = usuario_receptor_id);

DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_publication WHERE pubname = 'supabase_realtime') THEN
        IF NOT EXISTS (
            SELECT 1 FROM pg_publication_tables
            WHERE pubname = 'supabase_realtime' AND schemaname = 'public' AND tablename = 'exchanges'
        ) THEN
            EXECUTE 'ALTER PUBLICATION supabase_realtime ADD TABLE public.exchanges;';
        END IF;
    END IF;
END $$;

-- ------------------------------------------------------------------------------
-- 4. TABLA RATINGS + TRIGGER DE REPUTACIÓN
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ratings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    evaluador_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    evaluado_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    intercambio_id UUID REFERENCES public.exchanges(id) ON DELETE SET NULL,
    estrellas INTEGER NOT NULL CHECK (estrellas >= 1 AND estrellas <= 5),
    comentario TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    CONSTRAINT chk_no_self_rating CHECK (evaluador_id <> evaluado_id)
);

CREATE INDEX IF NOT EXISTS idx_ratings_evaluado ON public.ratings(evaluado_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_ratings_evaluador ON public.ratings(evaluador_id);
CREATE INDEX IF NOT EXISTS idx_ratings_intercambio ON public.ratings(intercambio_id);

ALTER TABLE public.ratings ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Permitir lectura de calificaciones a usuarios autenticados" ON public.ratings;
CREATE POLICY "Permitir lectura de calificaciones a usuarios autenticados"
    ON public.ratings FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS "Permitir insertar calificaciones al evaluador autenticado" ON public.ratings;
CREATE POLICY "Permitir insertar calificaciones al evaluador autenticado"
    ON public.ratings FOR INSERT TO authenticated
    WITH CHECK (auth.uid() = evaluador_id AND evaluador_id <> evaluado_id);

CREATE OR REPLACE FUNCTION public.recalculate_user_rating()
RETURNS TRIGGER AS $$
DECLARE
    target_user_id UUID;
    avg_score NUMERIC(3, 2);
    total_count INTEGER;
BEGIN
    target_user_id := COALESCE(NEW.evaluado_id, OLD.evaluado_id);

    SELECT
        COALESCE(ROUND(AVG(estrellas)::numeric, 2), 0.0),
        COUNT(*)::integer
    INTO avg_score, total_count
    FROM public.ratings
    WHERE evaluado_id = target_user_id;

    UPDATE public.profiles
    SET
        rating_avg = avg_score,
        calificacion_acumulada = avg_score,
        total_calificaciones = total_count
    WHERE id = target_user_id;

    RETURN COALESCE(NEW, OLD);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

DROP TRIGGER IF EXISTS trg_ratings_recalculate_reputation ON public.ratings;
CREATE TRIGGER trg_ratings_recalculate_reputation
    AFTER INSERT OR UPDATE OR DELETE ON public.ratings
    FOR EACH ROW EXECUTE FUNCTION public.recalculate_user_rating();
