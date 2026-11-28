from pathlib import Path
import sqlite3, tempfile, shutil
from collections import Counter
root=Path(__file__).resolve().parents[1];old=root.parent/'JiVitola_Suite_V12'/'base_datos'/'JiVitola.sqlite3';c=sqlite3.connect(root/'base_datos/JiVitola.sqlite3');p=sqlite3.connect(old)
names=[x[0] for x in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'")];counts={t:c.execute(f'SELECT count(*) FROM "{t}"').fetchone()[0] for t in names};assert len(names)==134 and sum(counts.values())==47216 and all(counts.values());assert c.execute('pragma integrity_check').fetchone()==('ok',);assert not c.execute('pragma foreign_key_check').fetchall()
for t, in p.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'"):
 before=Counter(p.execute(f'SELECT * FROM "{t}"'));after=Counter(c.execute(f'SELECT * FROM "{t}"'))
 if t=='ajustes':before.pop(('version','V12'),None)
 assert not before-after,t
with tempfile.TemporaryDirectory() as td:
 r=sqlite3.connect(Path(td)/'restore.sqlite3');r.executescript((root/'base_datos/esquema.sql').read_text());r.executescript((root/'base_datos/datos_demo.sql').read_text());assert not r.execute('pragma foreign_key_check').fetchall();assert r.execute('pragma integrity_check').fetchone()==('ok',)
 m=Path(td)/'migration.sqlite3';shutil.copy2(old,m);m=sqlite3.connect(m);m.executescript((root/'base_datos/migracion_V13.sql').read_text());assert not m.execute('pragma foreign_key_check').fetchall()
 for t in names:
  expected=Counter(c.execute(f'SELECT * FROM "{t}"'));assert expected==Counter(r.execute(f'SELECT * FROM "{t}"'))==Counter(m.execute(f'SELECT * FROM "{t}"')),t
assert c.execute('select count(*) from dir_gastos_demo').fetchone()==(72,)
assert c.execute('select count(*) from dir_liquidaciones_demo').fetchone()==(190,)
assert c.execute('select count(*) from dir_aprobacion_demo').fetchone()==(4,)
assert c.execute('select count(*) from dir_consultas_demo').fetchone()==(3,)
print('OK 134 tablas, 47216 filas, 46947 registros previos conservados (solo cambia ajuste versión), restauración y migración exactas; 269 nuevos registros de dirección.')
