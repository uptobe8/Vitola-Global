from pathlib import Path
import sqlite3, tempfile, shutil
from collections import Counter
root=Path(__file__).resolve().parents[1];old=root.parent/'JiVitola_Suite_V11'/'base_datos'/'JiVitola.sqlite3';c=sqlite3.connect(root/'base_datos/JiVitola.sqlite3');p=sqlite3.connect(old)
names=[x[0] for x in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'")];counts={t:c.execute(f'SELECT count(*) FROM "{t}"').fetchone()[0] for t in names};assert len(names)==130 and sum(counts.values())==46947 and all(counts.values());assert c.execute('pragma integrity_check').fetchone()==('ok',);assert not c.execute('pragma foreign_key_check').fetchall()
for t, in p.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'"):
 before=Counter(p.execute(f'SELECT * FROM "{t}"'));after=Counter(c.execute(f'SELECT * FROM "{t}"'))
 if t=='ajustes':before.pop(('version','V11'),None)
 assert not before-after,t
with tempfile.TemporaryDirectory() as td:
 r=sqlite3.connect(Path(td)/'restore.sqlite3');r.executescript((root/'base_datos/esquema.sql').read_text());r.executescript((root/'base_datos/datos_demo.sql').read_text());assert not r.execute('pragma foreign_key_check').fetchall();assert r.execute('pragma integrity_check').fetchone()==('ok',)
 m=Path(td)/'migration.sqlite3';shutil.copy2(old,m);m=sqlite3.connect(m);m.executescript((root/'base_datos/migracion_V12.sql').read_text());assert not m.execute('pragma foreign_key_check').fetchall()
 for t in names:
  expected=Counter(c.execute(f'SELECT * FROM "{t}"'));assert expected==Counter(r.execute(f'SELECT * FROM "{t}"'))==Counter(m.execute(f'SELECT * FROM "{t}"')),t
assert c.execute('select count(*) from marketing_conjuntos').fetchone()==(24,)
assert c.execute('select count(*) from landings').fetchone()==(72,)
assert not c.execute("select conjunto_id from marketing_variantes group by conjunto_id having count(*)!=3 or count(distinct variante)!=3 or group_concat(distinct variante) not in ('A,B,C','A,C,B','B,A,C','B,C,A','C,A,B','C,B,A')").fetchall()
assert not c.execute('select v.landing_id from marketing_variantes v join marketing_conjuntos g on v.conjunto_id=g.id join landings l on v.landing_id=l.id where l.producto_id!=g.producto_id or l.campana_id!=g.campana_id or l.variante!=v.variante').fetchall()
assert c.execute("select count(*),sum(importe_cent) from marketing_presupuestos where moneda='EUR' and periodicidad='Mensual' and fecha_inicio='2026-11-01' and fecha_fin='2026-11-30'").fetchone()==(12,1997200)
print('OK 130 tablas, 46947 filas, 46647 registros previos conservados (solo cambia ajuste versión), restauración y migración exactas; 24 conjuntos con 3 variantes, 12 presupuestos EUR mensuales por 19972 EUR.')
