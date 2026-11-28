from pathlib import Path
from collections import Counter
from xml.etree import ElementTree as ET
import sqlite3,json,zipfile,sys,tempfile,shutil,re
root=Path('/mnt/data/JiVitola_Suite_V9');sys.path.insert(0,str(root))
from app.administracion import datos_admin,RUTAS
from app.datos import calcular
from app.render import renderizar,resumen
c=sqlite3.connect(root/'base_datos/JiVitola.sqlite3');prev=sqlite3.connect('/mnt/data/JiVitola_Suite_V8/base_datos/JiVitola.sqlite3')
assert c.execute('pragma integrity_check').fetchone()==('ok',)
assert not c.execute('pragma foreign_key_check').fetchall()
names=[t for t, in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%' order by name")];assert len(names)==105
counts={t:c.execute(f'SELECT count(*) FROM "{t}"').fetchone()[0] for t in names};assert all(counts.values());assert sum(counts.values())==35459
# Check actual Excel serialization against SQL. No spreadsheet edit in this script.
ns={'x':'http://schemas.openxmlformats.org/spreadsheetml/2006/main','r':'http://schemas.openxmlformats.org/officeDocument/2006/relationships','p':'http://schemas.openxmlformats.org/package/2006/relationships'}
with zipfile.ZipFile('/mnt/data/JiVitola_Datos_V9.xlsx') as z:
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
print('OK: Excel, 105 hojas de datos + inventario; 35.459 filas de datos coinciden exactamente con SQLite.',flush=True)
