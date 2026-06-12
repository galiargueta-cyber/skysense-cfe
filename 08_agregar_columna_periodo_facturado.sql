-- Agregar columna para guardar el periodo completo tal como aparece en el recibo
-- Ej: "31 ENE 22-28 FEB 22"

ALTER TABLE lecturas ADD COLUMN IF NOT EXISTS periodo_facturado TEXT;

-- Los registros existentes quedarán en NULL y el dashboard mostrará el periodo corto (FEB 22)
-- Los nuevos recibos que se suban guardarán el texto completo
