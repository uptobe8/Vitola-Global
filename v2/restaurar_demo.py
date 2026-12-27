from pathlib import Path
import argparse,sqlite3
p=argparse.ArgumentParser(description='Crea una copia nueva de la base de demostración; no sobrescribe archivos existentes.')
p.add_argument('archivo',help='Ruta del nuevo archivo .sqlite3')
a=p.parse_args();target=Path(a.archivo).resolve();root=Path(__file__).resolve().parent/'base_datos'
if target.exists():raise SystemExit('El archivo ya existe; no se sobrescribirá.')
try:
    with sqlite3.connect(target) as c:
        c.execute('PRAGMA foreign_keys=ON');c.executescript((root/'esquema.sql').read_text(encoding='utf-8'));c.executescript((root/'datos_demo.sql').read_text(encoding='utf-8'))
        if c.execute('PRAGMA foreign_key_check').fetchall():raise ValueError('Error de relaciones')
except Exception:
    target.unlink(missing_ok=True);raise
print('Base creada:',target)
