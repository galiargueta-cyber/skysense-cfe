-- Corregir datos de Brom FEB 22 (974060302060) con valores del PDF 2022-02.pdf

UPDATE lecturas
SET
  kwh_base = 40716,
  kwh_intermedia = 170981,
  kwh_punta = 35063,
  kw_base = 423,
  kw_intermedia = 993,
  kw_punta = 914,
  kwmax = 993,
  kvarh = 93713,
  factor_potencia = 93.49,
  suministro = 505.90,
  distribucion = 42989.25,
  transmision = 43380.41,
  cenace = 1826.03,
  generacion_b = 33350.48,
  generacion_i = 250692.34,
  generacion_p = 61055.20,
  capacidad = 232161.30,
  scnmem = 1480.57,
  total_mem = 667441.48,
  cargo_fijo = 505.90,
  energia = 666935.58,
  bonificacion_fp = -6006.97,
  subtotal = 661434.51,
  iva = 105829.52,
  facturacion_periodo = 767264.03,
  total_a_pagar = 767264.29
WHERE rpu = '974060302060' AND periodo = 'FEB 22';

-- Verificar
SELECT * FROM lecturas WHERE rpu = '974060302060' AND periodo = 'FEB 22';
