from pathlib import Path
import sqlite3,sys,json,shutil,tempfile,subprocess,time,urllib.request
from collections import Counter
from playwright.sync_api import sync_playwright
root=Path('/mnt/data/JiVitola_Suite_V11');sys.path.insert(0,str(root))
from app.colaboradores import contenido
from app.legal import contenido_legal
from app.finanzas import contenido_finanzas
from app.comercial import contenido_comercial
from app.atencion import contenido_atencion
from app.administracion import GRUPOS,datos_admin
old=Path('/mnt/data/JiVitola_Suite_V10/base_datos');c=sqlite3.connect(root/'base_datos/JiVitola.sqlite3');p=sqlite3.connect(old/'JiVitola.sqlite3');names=[x[0] for x in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'")];counts={t:c.execute(f'SELECT count(*) FROM "{t}"').fetchone()[0] for t in names};assert len(names)==126 and sum(counts.values())==46647 and all(counts.values());assert c.execute('pragma integrity_check').fetchone()==('ok',);assert not c.execute('pragma foreign_key_check').fetchall()
for t, in p.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'"):
 before=Counter(p.execute(f'SELECT * FROM "{t}"'));after=Counter(c.execute(f'SELECT * FROM "{t}"'))
 if t=='ajustes':before.pop(('version','V10'),None)
 assert not before-after,t
with tempfile.TemporaryDirectory() as td:
 r=sqlite3.connect(Path(td)/'restore.sqlite3');r.executescript((root/'base_datos/esquema.sql').read_text());r.executescript((root/'base_datos/datos_demo.sql').read_text());assert not r.execute('pragma foreign_key_check').fetchall();assert r.execute('pragma integrity_check').fetchone()==('ok',)
 m=Path(td)/'migration.sqlite3';shutil.copy2(old/'JiVitola.sqlite3',m);m=sqlite3.connect(m);m.executescript((root/'base_datos/migracion_V11.sql').read_text());assert not m.execute('pragma foreign_key_check').fetchall()
 for t in names:
  expected=Counter(c.execute(f'SELECT * FROM "{t}"'));assert expected==Counter(r.execute(f'SELECT * FROM "{t}"'))==Counter(m.execute(f'SELECT * FROM "{t}"')),t
print('OK 126 tablas, 46647 filas, restauración y migración exactas, registros operativos V10 conservados',flush=True)
G,short,V=contenido(c);assert len(V)==32;d=datos_admin(c)
GL,SL,VL=contenido_legal(c);assert len(VL)==30
GF,SF,VF=contenido_finanzas(c);assert len(VF)==34
GC,SC,VC=contenido_comercial(c);assert len(VC)==36
GA,SA,VA=contenido_atencion(c);assert len(VA)==29
html=(root/'JiVitola_Suite_V11.html').read_text();total=0
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
 for js in (False,True):
  for w,h in [(1440,900),(1024,850),(390,844)]:
   pg=b.new_page(viewport={'width':w,'height':h},java_script_enabled=js);errors=[];pg.on('pageerror',lambda e:errors.append(str(e)));pg.set_content(html,wait_until='domcontentloaded',timeout=60000)
   def click(s):assert pg.evaluate('(s)=>{let a=document.querySelector(s);if(!a)return false;a.click();return true}',s),s
   click('#inicio a.dept-card[href="#atencion"]')
   for i,(g,title,metrics,l,r,ref) in enumerate(VA):
    rid=f'atc-{i+1:02}';prev=f'atc-{i:02}'
    if i==0 or VA[i-1][0]!=g:click(f'#atencion a.module[href="#{rid}"]')
    else:click(f'#{prev} .p-tabs a[href="#{rid}"]')
    state=pg.evaluate("""id=>{let s=document.getElementById(id);return {visible:getComputedStyle(s).display!='none',title:s.querySelector('h1').textContent,n:s.querySelectorAll('.panel').length,text:s.innerText,overflow:document.documentElement.scrollWidth>innerWidth+2}}""",rid)
    assert state['visible'] and state['title']==title and state['n']>0 and not state['overflow'] and len(state['text'])>150,(rid,w,js,state['overflow']);total+=1
    if i==10:
     click(f'#{rid} .atc-extra summary');assert pg.evaluate(f"document.querySelector('#{rid} .atc-extra').open");assert pg.evaluate(f"document.querySelector('#{rid} .atc-extra tbody').children.length")==25;click(f'#{rid} .atc-extra summary')
    if i==10 and w==1440 and not js:pg.screenshot(path='/tmp/jiv11_pc.png',full_page=True)
    if i==12 and w==390 and not js:pg.screenshot(path='/tmp/jiv11_mobile.png',full_page=True)
    if i==len(VA)-1 or VA[i+1][0]!=g:click(f'#{rid} .p-back')
   click('#atencion a[href="#inicio"]')
   click('#inicio a.dept-card[href="#comercial"]')
   for i,(g,title,metrics,l,r,ref) in enumerate(VC):
    rid=f'com-{i+1:02}';prev=f'com-{i:02}'
    if i==0 or VC[i-1][0]!=g:click(f'#comercial a.module[href="#{rid}"]')
    else:click(f'#{prev} .p-tabs a[href="#{rid}"]')
    state=pg.evaluate("""id=>{let s=document.getElementById(id);return {visible:getComputedStyle(s).display!='none',title:s.querySelector('h1').textContent,n:s.querySelectorAll('.panel').length,text:s.innerText,overflow:document.documentElement.scrollWidth>innerWidth+2}}""",rid)
    assert state['visible'] and state['title']==title and state['n']>0 and not state['overflow'] and len(state['text'])>150,(rid,w,js,state['overflow']);total+=1
    if i==0:
     click(f'#{rid} .com-extra summary');assert pg.evaluate(f"document.querySelector('#{rid} .com-extra').open");assert pg.evaluate(f"document.querySelector('#{rid} .com-extra tbody').children.length")==25;click(f'#{rid} .com-extra summary')
    if i==0 and w==1440 and not js:pg.screenshot(path='/tmp/jiv11_previous_com_pc.png',full_page=True)
    if i==14 and w==390 and not js:pg.screenshot(path='/tmp/jiv11_previous_com_mobile.png',full_page=True)
    if i==len(VC)-1 or VC[i+1][0]!=g:click(f'#{rid} .p-back')
   click('#comercial a[href="#inicio"]')
   click('#inicio a.dept-card[href="#finanzas"]')
   for i,(g,title,metrics,l,r,ref) in enumerate(VF):
    rid=f'fin-{i+1:02}';prev=f'fin-{i:02}'
    if i==0 or VF[i-1][0]!=g:click(f'#finanzas a.module[href="#{rid}"]')
    else:click(f'#{prev} .p-tabs a[href="#{rid}"]')
    state=pg.evaluate("""id=>{let s=document.getElementById(id);return {visible:getComputedStyle(s).display!='none',title:s.querySelector('h1').textContent,n:s.querySelectorAll('.panel').length,text:s.innerText,overflow:document.documentElement.scrollWidth>innerWidth+2}}""",rid)
    assert state['visible'] and state['title']==title and state['n']>0 and not state['overflow'] and len(state['text'])>150,(rid,w,js,state['overflow']);total+=1
    if i==0:
     click(f'#{rid} .fin-extra summary');assert pg.evaluate(f"document.querySelector('#{rid} .fin-extra').open");assert pg.evaluate(f"document.querySelector('#{rid} .fin-extra tbody').children.length")==25;click(f'#{rid} .fin-extra summary')
    if i==0 and w==1440 and not js:pg.screenshot(path='/tmp/jiv9_pc.png',full_page=True)
    if i==14 and w==390 and not js:pg.screenshot(path='/tmp/jiv9_mobile.png',full_page=True)
    if i==len(VF)-1 or VF[i+1][0]!=g:click(f'#{rid} .p-back')
   click('#finanzas a[href="#inicio"]')
   click('#inicio a.dept-card[href="#legal"]')
   for i,(g,title,metrics,l,r,ref) in enumerate(VL):
    rid=f'leg-{i+1:02}';prev=f'leg-{i:02}'
    if i==0 or VL[i-1][0]!=g:click(f'#legal a.module[href="#{rid}"]')
    else:click(f'#{prev} .p-tabs a[href="#{rid}"]')
    state=pg.evaluate("""id=>{let s=document.getElementById(id);return {visible:getComputedStyle(s).display!='none',title:s.querySelector('h1').textContent,n:s.querySelectorAll('.panel').length,text:s.innerText,overflow:document.documentElement.scrollWidth>innerWidth+2}}""",rid)
    assert state['visible'] and state['title']==title and state['n']>0 and not state['overflow'] and len(state['text'])>150,(rid,w,js,state['overflow']);total+=1
    if i==0 and w==1440 and not js:pg.screenshot(path='/tmp/jiv9_legal_pc.png',full_page=True)
    if i==14 and w==390 and not js:pg.screenshot(path='/tmp/jiv9_legal_mobile.png',full_page=True)
    if i==len(VL)-1 or VL[i+1][0]!=g:click(f'#{rid} .p-back')
   click('#legal a[href="#inicio"]')
   click('#inicio a.dept-card[href="#colaboradores"]')
   for i,(g,title,metrics,l,r,ref) in enumerate(V):
    rid=f'par-{i+1:02}';prev=f'par-{i:02}'
    if i==0 or V[i-1][0]!=g:click(f'#colaboradores a.module[href="#{rid}"]')
    else:click(f'#{prev} .p-tabs a[href="#{rid}"]')
    state=pg.evaluate('''id=>{let s=document.getElementById(id);return {visible:getComputedStyle(s).display!='none',title:s.querySelector('h1').textContent,n:s.querySelectorAll('.panel').length,text:s.innerText,overflow:document.documentElement.scrollWidth>innerWidth+2,home:getComputedStyle(document.getElementById('inicio')).display}}''',rid)
    assert state['visible'] and state['title']==title and state['n']>0 and not state['overflow'] and state['home']=='none' and len(state['text'])>150,(rid,w,js,state['overflow'],state['home']);total+=1
    if i==0 and w==1440 and not js:pg.screenshot(path='/tmp/jiv8_previous_pc.png',full_page=True)
    if i==24 and w==390 and not js:pg.screenshot(path='/tmp/jiv8_previous_mobile.png',full_page=True)
    if i==len(V)-1 or V[i+1][0]!=g:click(f'#{rid} .p-back')
   click('#colaboradores a[href="#inicio"]');click('#inicio a.dept-card[href="#administracion"]')
   for group,items in GRUPOS:
    first=items[0][0];click(f'#administracion a.module[href="#adm-{first}"]');last=first
    for route,title in items:
     if route!=last:click(f'#adm-{last} .adm-tabs a[href="#adm-{route}"]')
     if js:pg.wait_for_function("id=>document.querySelector('#adm-'+id+' .adm-content').dataset.renderer==='js'&&location.hash==='#adm-'+id",arg=route,timeout=8000)
     state=pg.evaluate("id=>{let s=document.getElementById('adm-'+id),b=s.querySelector('.adm-content');return {visible:getComputedStyle(s).display!='none',text:b.innerText,overflow:document.documentElement.scrollWidth>innerWidth+2}}",route);assert state['visible'] and not state['overflow'] and len(state['text'])>100,(route,w,js);total+=1;last=route
    click(f'#adm-{last} .adm-foot a')
   assert not errors,errors;print(f'OK {w}×{h}, JS={js}: 29 atención + 36 comercial + 34 finanzas + 30 legal + 32 colaboradores + 29 administración',flush=True);pg.close()
 b.close()
print('OK',total,'comprobaciones',flush=True)
proc=subprocess.Popen([sys.executable,str(root/'servidor.py'),'--port','18779','--sin-navegador'],cwd=root,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
try:
 for i in range(30):
  try:live=urllib.request.urlopen('http://127.0.0.1:18779/',timeout=10).read().decode();break
  except OSError:time.sleep(.2)
 else:raise RuntimeError('HTTP no disponible')
 assert 'atc-29' in live and 'AS11-0001' in live and 'com-36' in live and 'OP10-01' in live and 'fin-34' in live and 'INTF-00001' in live and 'leg-30' in live and 'CONV8-001' in live and 'par-32' in live and 'adm-clientes' in live and 'PRV7-001' in live;assert len(json.load(urllib.request.urlopen('http://127.0.0.1:18779/api/catalogo')))==79;assert urllib.request.urlopen('http://127.0.0.1:18779/css/colaboradores.css').status==200
 print('OK HTTP servidor local y catálogo; navegador probado con HTML independiente',flush=True)
finally:proc.terminate();proc.wait()
