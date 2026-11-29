from artifact_tool import Workbook,SpreadsheetFile
import sqlite3,sys
from pathlib import Path
c=sqlite3.connect(sys.argv[1]);out=sys.argv[2];names=[t for t, in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%' order by name")];
if '--rrhh' in sys.argv:names=[t for t in names if t.startswith('rrh_') or t in ['puestos','candidatos','entrevistas','evaluaciones','trabajadores','remuneraciones','formaciones','oficinas']]
wb=Workbook.create();s=wb.worksheets.add('Inventario');counts=[(t,c.execute(f'SELECT count(*) FROM "{t}"').fetchone()[0]) for t in names];s.get_range_by_indexes(0,0,len(counts)+1,2).values=[['Tabla','Registros']]+[list(r) for r in counts];s.get_range('A1:B1').format={'fill':'#152B23','font':{'bold':True,'color':'#CDF36C'},'row_height':24};s.get_range('A:A').format.column_width=36;s.get_range('B:B').format.column_width=16;s.freeze_panes.freeze_rows(1)
for t,n in counts:
 cur=c.execute(f'SELECT * FROM "{t}"');heads=[x[0] for x in cur.description];rows=[list(r) for r in cur.fetchall()];sh=wb.worksheets.add(t);sh.get_range_by_indexes(0,0,len(rows)+1,len(heads)).values=[heads]+rows;sh.get_range_by_indexes(0,0,1,len(heads)).format={'fill':'#152B23','font':{'bold':True,'color':'#CDF36C'},'row_height':23};sh.freeze_panes.freeze_rows(1)
 for j,h in enumerate(heads):sh.get_range_by_indexes(0,j,1,1).format.column_width=min(42,max(15,len(h)+2,max((min(40,len(str(r[j]))) for r in rows[:40] if r[j] is not None),default=0)+2))
print(wb.inspect({'kind':'table','range':'Inventario!A1:B10','include':'values','table_max_rows':10,'table_max_cols':2}).ndjson)
if '--rrhh' in sys.argv:
 try:wb.render({'sheet_name':'Inventario','range':'A1:B19','scale':1}).save('/tmp/jiv14_excel.png')
 except Exception as exc:print('Vista previa Excel:',exc)
SpreadsheetFile.export_xlsx(wb).save(out);print('Exportadas',len(counts),'tablas;',sum(n for _,n in counts),'registros')
