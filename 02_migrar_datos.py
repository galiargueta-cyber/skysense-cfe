"""
Panel de Monitoreo CFE — Skysense Energy Analytics
Script de migración de datos a Supabase

INSTRUCCIONES:
  1. Asegúrate de haber ejecutado 01_schema.sql en Supabase SQL Editor primero.
  2. Instala la dependencia: pip install requests
  3. Ejecuta: python 02_migrar_datos.py
"""

import json, requests, os, time

# ── Configuración ──────────────────────────────────────────────────
SUPABASE_URL = "https://ywqfqytpdlfzxuylotvb.supabase.co"
SUPABASE_KEY = "sb_publishable_lCmjrgllYSIlGNtxpmhkRQ_kQuGXLvf"
# ──────────────────────────────────────────────────────────────────

HEADERS = {
    "apikey": SUPABASE_KEY,
    "Authorization": f"Bearer {SUPABASE_KEY}",
    "Content-Type": "application/json",
    "Prefer": "resolution=merge-duplicates",   # upsert si ya existe
}

BASE_DIR = os.path.dirname(os.path.abspath(__file__))

def post(table, records, chunk=50):
    """Inserta registros en lotes."""
    url = f"{SUPABASE_URL}/rest/v1/{table}"
    total = len(records)
    ok = 0
    for i in range(0, total, chunk):
        batch = records[i:i+chunk]
        r = requests.post(url, headers=HEADERS, json=batch, timeout=30)
        if r.status_code in (200, 201):
            ok += len(batch)
            print(f"  [{table}] {ok}/{total} registros insertados...", end="\r")
        else:
            print(f"\n  ⚠ Error lote {i}-{i+chunk}: {r.status_code} {r.text[:200]}")
        time.sleep(0.1)   # no saturar la API
    print(f"\n  ✓ {table}: {ok}/{total} insertados")
    return ok

def main():
    print("=" * 55)
    print("  Migración de datos CFE → Supabase")
    print("=" * 55)

    # Cargar datos
    with open(os.path.join(BASE_DIR, "sistemas.json"), encoding="utf-8") as f:
        sistemas = json.load(f)
    with open(os.path.join(BASE_DIR, "lecturas.json"), encoding="utf-8") as f:
        lecturas = json.load(f)

    print(f"\nDatos cargados: {len(sistemas)} sistemas, {len(lecturas)} lecturas")

    # Test de conexión
    print("\nVerificando conexión a Supabase...")
    r = requests.get(f"{SUPABASE_URL}/rest/v1/sistemas?limit=1", headers=HEADERS, timeout=10)
    if r.status_code == 200:
        print("  ✓ Conexión exitosa")
    else:
        print(f"  ✗ Error de conexión: {r.status_code} {r.text}")
        print("\n  ¿Ejecutaste el archivo 01_schema.sql en Supabase SQL Editor?")
        return

    # Insertar sistemas
    print("\n[1/2] Insertando sistemas...")
    post("sistemas", sistemas)

    # Insertar lecturas
    print("\n[2/2] Insertando lecturas...")
    post("lecturas", lecturas, chunk=100)

    print("\n" + "=" * 55)
    print("  ✓ Migración completada exitosamente")
    print("=" * 55)

if __name__ == "__main__":
    main()
