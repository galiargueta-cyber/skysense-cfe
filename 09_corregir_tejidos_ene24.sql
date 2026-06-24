-- Corregir datos de Tejidos y Texturizados Windsor ENE 24 (965721006862)
-- Fuente: PDF 2024-01.pdf  |  Total a Pagar: $159,098.36

UPDATE lecturas
SET
  kwh_base = 13540,
  kwh_intermedia = 26417,
  kwh_punta = 6117,
  kw_base = 126,
  kw_intermedia = 283,
  kw_punta = 119,
  kwmax = 283,
  kvarh = 24896,
  factor_potencia = 87.98,
  suministro = 568.65,
  distribucion = 9754.41,
  transmision = 8150.50,
  cenace = 299.48,
  generacion_b = 12619.28,
  generacion_i = 43865.43,
  generacion_p = 12079.85,
  capacidad = 44782.65,
  scnmem = 285.67,
  total_mem = 132405.92,
  cargo_fijo = 568.65,
  energia = 131837.27,
  bonificacion_fp = 1853.68,   -- "Cargo Factor de Potencia" este mes (FP < umbral)
  subtotal = 134259.60,
  iva = 21481.54,
  facturacion_periodo = 155741.14,
  total_a_pagar = 159098.36
WHERE rpu = '965721006862' AND periodo = 'ENE 24';

-- Verificar
SELECT rpu, periodo, kwh_base, kwh_intermedia, kwh_punta, kw_punta, factor_potencia, total_a_pagar
FROM lecturas
WHERE rpu = '965721006862' AND periodo = 'ENE 24';
