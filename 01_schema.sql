-- ============================================================
-- Panel de Monitoreo CFE — Skysense Energy Analytics
-- Ejecuta este SQL en: Supabase Dashboard → SQL Editor → New query
-- ============================================================

-- 1. SISTEMAS (un registro por RPU)
CREATE TABLE IF NOT EXISTS sistemas (
  id          SERIAL PRIMARY KEY,
  rpu         TEXT UNIQUE NOT NULL,
  nickname    TEXT NOT NULL,
  nombre_recibo TEXT,
  ubicacion   TEXT,
  grupo       TEXT NOT NULL DEFAULT 'INDUSTRIALES',
  tarifa      TEXT,
  medidor     TEXT,
  multiplicador      NUMERIC,
  demanda_contratada NUMERIC,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

-- 2. LECTURAS (un registro por sistema × mes)
CREATE TABLE IF NOT EXISTS lecturas (
  id              SERIAL PRIMARY KEY,
  rpu             TEXT NOT NULL REFERENCES sistemas(rpu) ON DELETE CASCADE,
  periodo         TEXT NOT NULL,           -- ej. "MAY 23"
  kwh_base        NUMERIC,
  kwh_intermedia  NUMERIC,
  kwh_punta       NUMERIC,
  kw_base         NUMERIC,
  kw_intermedia   NUMERIC,
  kw_punta        NUMERIC,
  kwmax           NUMERIC,
  kvarh           NUMERIC,
  factor_potencia NUMERIC,
  suministro      NUMERIC,
  distribucion    NUMERIC,
  transmision     NUMERIC,
  cenace          NUMERIC,
  generacion_b    NUMERIC,
  generacion_i    NUMERIC,
  generacion_p    NUMERIC,
  capacidad       NUMERIC,
  scnmem          NUMERIC,
  total_mem       NUMERIC,
  cargo_fijo      NUMERIC,
  energia         NUMERIC,
  bonificacion_fp NUMERIC,
  subtotal        NUMERIC,
  iva             NUMERIC,
  facturacion_periodo NUMERIC,
  total_a_pagar   NUMERIC,
  created_at      TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(rpu, periodo)
);

-- 3. Deshabilitar RLS para acceso libre (habilitar con políticas más adelante)
ALTER TABLE sistemas  DISABLE ROW LEVEL SECURITY;
ALTER TABLE lecturas  DISABLE ROW LEVEL SECURITY;

-- 4. Índices para consultas rápidas
CREATE INDEX IF NOT EXISTS idx_lecturas_rpu     ON lecturas(rpu);
CREATE INDEX IF NOT EXISTS idx_lecturas_periodo ON lecturas(periodo);
CREATE INDEX IF NOT EXISTS idx_sistemas_grupo   ON sistemas(grupo);

SELECT 'Esquema creado correctamente ✓' AS resultado;
