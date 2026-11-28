from pathlib import Path
import sqlite3, tempfile, shutil
from collections import Counter
root=Path(__file__).resolve().parents[1];import sys
old=Path(sys.argv[1]) if len(sys.argv)>1 else root.parent/'JiVitola_Suite_V13'/'base_datos'/'JiVitola.sqlite3';assert old.is_file();c=sqlite3.connect(root/'base_datos/JiVitola.sqlite3');p=sqlite3.connect(old)
names=[x[0] for x in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'")];counts={t:c.execute(f'SELECT count(*) FROM "{t}"').fetchone()[0] for t in names};assert len(names)==144 and sum(counts.values())==48390 and all(counts.values());assert c.execute('pragma integrity_check').fetchone()==('ok',);assert not c.execute('pragma foreign_key_check').fetchall()
for t, in p.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'"):
 before=Counter(p.execute(f'SELECT * FROM "{t}"'));after=Counter(c.execute(f'SELECT * FROM "{t}"'))
 if t=='ajustes':before.pop(('version','V13'),None)
 assert not before-after,t
with tempfile.TemporaryDirectory() as td:
 r=sqlite3.connect(Path(td)/'restore.sqlite3');r.executescript((root/'base_datos/esquema.sql').read_text());r.executescript((root/'base_datos/datos_demo.sql').read_text());assert not r.execute('pragma foreign_key_check').fetchall();assert r.execute('pragma integrity_check').fetchone()==('ok',)
 m=Path(td)/'migration.sqlite3';shutil.copy2(old,m);m=sqlite3.connect(m);m.executescript((root/'base_datos/migracion_V14.sql').read_text());assert not m.execute('pragma foreign_key_check').fetchall()
 for t in names:
  expected=Counter(c.execute(f'SELECT * FROM "{t}"'));assert expected==Counter(r.execute(f'SELECT * FROM "{t}"'))==Counter(m.execute(f'SELECT * FROM "{t}"')),t
assert len([t for t in names if t.startswith('rrh_')])==10
assert sum(counts[t] for t in names if t.startswith('rrh_'))==1174
print('OK 144 tablas, 48.390 registros, 1.174 nuevos. Restauración y migración exactas; sin relaciones rotas.',flush=True)
