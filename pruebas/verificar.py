from pathlib import Path
import sqlite3,sys,tempfile,shutil,re,os
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from app.datos import ROOT,conectar,calcular
from app.render import renderizar,resumen
with conectar() as c:
    assert c.execute('PRAGMA integrity_check').fetchone()[0]=='ok'
    assert not c.execute('PRAGMA foreign_key_check').fetchall()
    for t,n in [('departamentos',12),('funciones',79),('automatizaciones',163)]:assert c.execute('SELECT count(*) FROM '+t).fetchone()[0]==n
    assert not c.execute('SELECT p.id FROM pedidos p JOIN ofertas o ON o.id=p.oferta_id JOIN clientes cl ON cl.id=p.cliente_id WHERE p.producto_id<>o.producto_id OR cl.lead_id<>o.lead_id').fetchall()
    assert not c.execute("SELECT f.id FROM facturas f WHERE f.total_cent<>(SELECT coalesce(sum(p.importe_cent),0) FROM pagos p WHERE p.factura_id=f.id AND p.estado='confirmado')").fetchall()
    assert not c.execute('SELECT p.id FROM pagos p WHERE p.importe_cent<(SELECT coalesce(sum(r.importe_cent),0) FROM reembolsos r WHERE r.pago_id=p.id)').fetchall()
    assert not c.execute('SELECT pp.id FROM propuestas_puja pp JOIN pujas p ON p.id=pp.puja_id WHERE pp.importe_cent>p.tope_cent').fetchall()
    ctx=calcular(c);h=renderizar(c);r=resumen(c)
    assert len(r['departamentos'])==11
    assert sum(len(p['indicadores']) for p in r['departamentos'])==54
    assert '{{' not in h and '}}' not in h
    assert ctx['euro'](ctx['ingresos']) in h
    print('OK: integridad SQLite, 12 departamentos, 79 funciones, 163 AUT, 54 indicadores, coherencia financiera y relaciones.')
with tempfile.TemporaryDirectory() as t:
    copy=Path(t)/'test.sqlite3';shutil.copy2(ROOT/'base_datos/JiVitola.sqlite3',copy)
    with sqlite3.connect(copy) as c:
        old=calcular(c)['data']['inicio.kpi.0.value']
        fid=c.execute("SELECT id FROM facturas WHERE substr(fecha,1,7)='2026-11' ORDER BY id LIMIT 1").fetchone()[0]
        c.execute('UPDATE facturas SET total_cent=total_cent+12345 WHERE id=?',(fid,))
        c.execute('UPDATE pagos SET importe_cent=importe_cent+12345 WHERE factura_id=?',(fid,));c.commit()
        new=calcular(c)['data']['inicio.kpi.0.value'];assert old!=new
        assert new in renderizar(c)
        print('OK: una escritura en copia de prueba modifica ingresos y HTML:',old,'→',new)
    restored=Path(t)/'restore.sqlite3'
    with sqlite3.connect(restored) as c:
        c.execute('PRAGMA foreign_keys=ON');c.executescript((ROOT/'base_datos/esquema.sql').read_text());c.executescript((ROOT/'base_datos/datos_demo.sql').read_text());assert not c.execute('PRAGMA foreign_key_check').fetchall()
        assert c.execute('SELECT count(*) FROM clientes').fetchone()[0]==723
        print('OK: restauración íntegra desde los SQL en SQLite.')
