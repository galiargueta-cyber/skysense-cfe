-- Corregir periodos con formato largo "28 FEB 26-31 MAR 26" → "MAR 26"

-- Paso 1: Borrar filas con formato largo que ya tienen un duplicado en formato corto
DELETE FROM lecturas
WHERE periodo ~ '-[0-9]+ [A-Z]{3} [0-9]{2}$'
AND EXISTS (
  SELECT 1 FROM lecturas l2
  WHERE l2.rpu = lecturas.rpu
  AND l2.periodo = regexp_replace(lecturas.periodo, '^.+-[0-9]+ ([A-Z]{3}) ([0-9]{2})\s*$', '\1 \2')
  AND l2.id != lecturas.id
);

-- Paso 2: Actualizar las que quedaron (sin duplicado)
UPDATE lecturas
SET periodo = regexp_replace(periodo, '^.+-[0-9]+ ([A-Z]{3}) ([0-9]{2})\s*$', '\1 \2')
WHERE periodo ~ '-[0-9]+ [A-Z]{3} [0-9]{2}$';

-- Verificar resultado
SELECT periodo, COUNT(*) FROM lecturas GROUP BY periodo ORDER BY periodo;
