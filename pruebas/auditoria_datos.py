from pathlib import Path
from collections import Counter
from xml.etree import ElementTree as ET
import sqlite3,json,zipfile,sys,tempfile,shutil,re
root=Path(__file__).resolve().parents[1];sys.path.insert(0,str(root))
from app.administracion import datos_admin,RUTAS
from app.datos import calcular
from app.render import renderizar,resumen
c=sqlite3.connect(root/'base_datos/JiVitola.sqlite3');prev=sqlite3.connect(root.parent/'JiVitola_Suite_V5/base_datos/JiVitola.sqlite3')
assert c.execute('pragma integrity_check').fetchone()==('ok',)
assert not c.execute('pragma foreign_key_check').fetchall()
names=[t for t, in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%' order by name")];assert len(names)==76
counts={t:c.execute(f'SELECT count(*) FROM "{t}"').fetchone()[0] for t in names};assert all(counts.values());assert sum(counts.values())==27603
# Check actual Excel serialization against SQL. No spreadsheet edit in this script.
ns={'x':'http://schemas.openxmlformats.org/spreadsheetml/2006/main','r':'http://schemas.openxmlformats.org/officeDocument/2006/relationships','p':'http://schemas.openxmlformats.org/package/2006/relationships'}
with zipfile.ZipFile(root/'base_datos/JiVitola_Datos_V6.xlsx') as z:
    book=ET.fromstring(z.read('xl/workbook.xml'));rels=ET.fromstring(z.read('xl/_rels/workbook.xml.rels'));targets={r.attrib['Id']:r.attrib['Target'] for r in rels};shared=[]
    if 'xl/sharedStrings.xml' in z.namelist():
        shared=[''.join(t.text or '' for t in si.findall('.//x:t',ns)) for si in ET.fromstring(z.read('xl/sharedStrings.xml')).findall('x:si',ns)]
    sheets={s.attrib['name']:s.attrib['{'+ns['r']+'}id'] for s in book.findall('.//x:sheet',ns)};assert set(sheets)==set(names)|{'Inventario'}
    def read_sheet(t,cols):
        target=targets[sheets[t]];target=target.lstrip('/') if target.startswith('/') else 'xl/'+target;xml=ET.fromstring(z.read(target));out=[]
        for row in xml.findall('.//x:sheetData/x:row',ns):
            rr=[None]*cols
            for cell in row.findall('x:c',ns):
                letters=re.match('[A-Z]+',cell.attrib['r']).group();idx=0
                for ch in letters:idx=idx*26+ord(ch)-64
                if idx>cols:continue
                v=cell.find('x:v',ns);typ=cell.attrib.get('t','n')
                if typ=='s':val=shared[int(v.text)]
                elif typ=='inlineStr':val=''.join(q.text or '' for q in cell.findall('.//x:t',ns))
                elif v is None or v.text is None:val=None
                elif typ=='b':val=int(v.text)
                elif typ=='n':val=float(v.text) if '.' in v.text or 'e' in v.text.lower() else int(v.text)
                else:val=v.text
                rr[idx-1]=val
            out.append(tuple(rr))
        return out
    for t in names:
        cur=c.execute(f'select * from "{t}"');headers=tuple(x[0] for x in cur.description);expected=[headers]+cur.fetchall();actual=read_sheet(t,len(headers));assert actual==expected,(t,len(actual),len(expected),next(((i,a,b) for i,(a,b) in enumerate(zip(actual,expected)) if a!=b),None))
print('OK: Excel, 76 hojas de datos + inventario; 27.603 filas de datos coinciden exactamente con SQLite.',flush=True)
# Compare full table restore and old data.
with tempfile.TemporaryDirectory() as tmp:
    r=sqlite3.connect(Path(tmp)/'restaurada.sqlite3');r.execute('pragma foreign_keys=on');r.executescript((root/'base_datos/esquema.sql').read_text());r.executescript((root/'base_datos/datos_demo.sql').read_text());assert not r.execute('pragma foreign_key_check').fetchall()
    for t in names:
        orig=Counter(c.execute(f'select * from "{t}"'));before=Counter(prev.execute(f'select * from "{t}"'));restore=Counter(r.execute(f'select * from "{t}"'));assert orig==restore,t
        if t=='ajustes':before.pop(('version','V4'),None)
        assert not (before-orig),(t,before-orig)
print('OK: 76/76 tablas restauradas exactamente desde SQL, 76/76 contrastadas con V5; 0 registros operativos perdidos.',flush=True)
checks={
 'clientes y personas de origen':"select count(*) from clientes c join leads l on c.lead_id=l.id where c.persona_id<>l.persona_id",
 'pedido, oferta, cliente y producto':"select count(*) from pedidos p join ofertas o on p.oferta_id=o.id join clientes c on p.cliente_id=c.id where p.producto_id<>o.producto_id or o.lead_id<>c.lead_id",
 'factura y cobros confirmados':"select count(*) from facturas f where f.total_cent<>(select coalesce(sum(p.importe_cent),0) from pagos p where p.factura_id=f.id and p.estado='confirmado')",
 'moneda de cobros y facturas':"select count(*) from pagos p join facturas f on p.factura_id=f.id where p.moneda<>f.moneda",
 'reembolsos no superiores al pago':"select count(*) from pagos p where p.importe_cent<(select coalesce(sum(r.importe_cent),0) from reembolsos r where r.pago_id=p.id)",
 'pujas dentro del límite':"select count(*) from propuestas_puja o join pujas p on o.puja_id=p.id where o.importe_cent>p.tope_cent",
 'campaña y landing':"select count(*) from marketing_diario m join landings l on m.landing_id=l.id where m.campana_id<>l.campana_id",
 'experimentos: conversiones no superiores a visitas':"select count(*) from experimentos where conversiones_a>visitas_a or conversiones_b>visitas_b or conversiones_a<0 or conversiones_b<0",
 'cada persona con ficha administrativa':"select count(*) from personas p left join admin_personas a on p.id=a.persona_id where a.persona_id is null",
 'cada documento con versión':"select count(*) from documentos d where not exists(select 1 from admin_documento_versiones v where v.documento_id=d.id)",
 'contenido documental no aceptado bloqueado':"select count(*) from admin_documento_versiones where estado<>'aceptado' and contenido_demo is not null",
 'tamaño de contenido de muestra':"select count(*) from admin_documento_versiones where contenido_demo is not null and tamano_bytes<>length(cast(contenido_demo as blob))",
 'detalle de citas':"select count(*) from citas c where not exists(select 1 from admin_cita_detalles d where d.cita_id=c.id)",
 'detalle de correos':"select count(*) from correos c where not exists(select 1 from admin_correo_detalles d where d.correo_id=c.id)",
 'correos salientes preparados no enviados':"select count(*) from correos c join admin_correo_detalles d on c.id=d.correo_id where d.direccion='saliente' and c.estado<>'preparado'",
 'correos sin asignar pendientes':"select count(*) from correos where cliente_id is null and estado<>'pendiente'",
 'liquidación corresponde al partner del pedido':"select count(*) from liquidaciones l join pedidos p on l.pedido_id=p.id where l.colaborador_id<>p.colaborador_id",
}
issues={}
for k,q in checks.items():
    n=c.execute(q).fetchone()[0];print(('OK' if n==0 else 'HALLAZGO')+': '+k+'; '+str(n),flush=True)
    if n:issues[k]=n
D=datos_admin(c);mapping={'leads':'leads','clientes':'clientes','expedientes':'expedientes','documentos':'documentos','citas':'citas','correos':'correos','seguimiento':'admin_seguimiento','duplicados':'admin_revision_identidad','notas':'admin_notas','pagos':'pagos','pedidos':'pedidos','hitos':'hitos','requisitos':'requisitos_producto','tickets':'tickets','llamadas':'llamadas','conversaciones':'conversaciones','mensajes':'mensajes','consentimientos':'consentimientos','versiones_documentos':'admin_documento_versiones','reembolsos':'reembolsos','facturas':'facturas','tareas':'tareas','actividad':'actividad'}
for k,t in mapping.items():assert len(D[k])==counts[t],(k,len(D[k]),counts[t])
print('OK: 23/23 conjuntos de datos de Administración coinciden en número de registros con su tabla de origen.',flush=True)
# Existing indicators and all 29 static screens present in rendered server HTML.
h=renderizar(c);assert len(RUTAS)==29;assert all(f'id="adm-{r}"' in h for r in RUTAS);assert 'Preparando datos del módulo' not in h
assert sum(len(p['indicadores']) for p in resumen(c)['departamentos'])==54
print('OK: 29 vistas con HTML inicial de servidor; 54 indicadores de Home y departamentos.',flush=True)
print('RESULTADO: '+json.dumps({'tablas':len(names),'registros':sum(counts.values()),'hallazgos':issues,'datasets':len(mapping)},ensure_ascii=False),flush=True)
(root/'pruebas'/'inventario_auditado.json').write_text(json.dumps({'tablas':counts,'registros':sum(counts.values()),'consultas':{k:{'tabla':t,'filas':len(D[k])} for k,t in mapping.items()},'hallazgos':issues},ensure_ascii=False,indent=2))
