-- 1. Verificar que los datos existen
SELECT 'sistemas' as tabla, COUNT(*) as filas FROM sistemas
UNION ALL
SELECT 'lecturas', COUNT(*) FROM lecturas;

-- 2. Asegurar que RLS está desactivado y el rol anon puede leer
ALTER TABLE sistemas DISABLE ROW LEVEL SECURITY;
ALTER TABLE lecturas DISABLE ROW LEVEL SECURITY;

GRANT SELECT ON sistemas TO anon;
GRANT SELECT ON lecturas TO anon;
