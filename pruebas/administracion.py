from pathlib import Path
import sys,subprocess,time,urllib.request,json,re
from playwright.sync_api import sync_playwright
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT))
from app.administracion import GRUPOS,datos_admin
from app.datos import conectar
with conectar() as c:d=datos_admin(c)
html=(ROOT/'JiVitola_Suite_V6.html').read_text()
expected={'crm':'Leads totales','leads':d['leads'][0]['nombre'],'lead':d['leads'][0]['nombre'],'seguimiento':d['seguimiento'][0]['titulo'],'duplicados':d['duplicados'][0]['nombre_a'],'clientes':d['clientes'][0]['nombre'],'cliente':d['clientes'][0]['nombre'],'pedidos':d['pedidos'][0]['id'],'historial':d['correos'][0]['asunto'],'informes':'Clientes por país','expedientes':d['expedientes'][0]['id'],'expediente':d['expedientes'][0]['id'],'hitos':d['hitos'][0]['nombre'],'requisitos':d['requisitos'][0]['nombre'],'incidencias':d['tickets'][0]['asunto'],'documentos':d['documentos'][0]['nombre'],'documento':'Metadatos','carga':'documentos pendientes','versiones':'Historial de versiones','vigencia':'Vigencia documental','agenda':'Calendario semanal','cita':d['citas'][0]['titulo'],'disponibilidad':'Recursos ocupados','recordatorios':d['citas'][0]['titulo'],'correo':next(m['asunto'] for m in d['correos'] if m['direccion']=='entrante'),'hilo':d['correos'][0]['cuerpo'],'redactar':'Borradores de demostración','salida':'Respuesta de seguimiento de expediente','triaje':'Consulta sin referencia de expediente'}
# A native anchor is clicked in Chromium for every route; no direct manipulation of CSS or content.
def test(pg,js):
 mode='js' if js else 'html';total=0
 def click(sel):
  ok=pg.evaluate('(s)=>{let a=document.querySelector(s);if(!a)return false;a.click();return true}',sel);assert ok,sel
 def verify(route):
  if js:pg.wait_for_function("id=>document.querySelector('#adm-'+id+' .adm-content').dataset.renderer==='js'&&location.hash==='#adm-'+id",arg=route,timeout=8000)
  state=pg.evaluate("""id=>{const s=document.getElementById('adm-'+id),b=s.querySelector('.adm-content');return {display:getComputedStyle(s).display,mode:b.dataset.renderer,text:b.innerText,overflow:document.documentElement.scrollWidth>innerWidth+2,panels:b.querySelectorAll('.adm-card,.adm-tablebox,.adm-kpi').length}}""",route)
  assert state['display']!='none' and state['mode']==mode and not state['overflow'] and state['panels'] and expected[route].lower() in state['text'].lower(),(route,mode,state['display'],state['overflow'],expected[route],state['text'][:200])
 click('#inicio a.dept-card[href="#administracion"]')
 for group,items in GRUPOS:
  first=items[0][0];click(f'#administracion a.module[href="#adm-{first}"]');last=first
  for route,title in items:
   if route!=last:click(f'#adm-{last} .adm-tabs a[href="#adm-{route}"]')
   verify(route);total+=1;last=route
  click(f'#adm-{last} .adm-foot a')
 assert total==29
 click('#administracion a.module[href="#adm-clientes"]')
 verify('clientes');first=d['clientes'][0]['nombre'];cl=pg.locator('#adm-clientes')
 if js:
  assert cl.locator('tbody tr').count()==10
  pg.locator('#adm-clientes button[data-page="1"]').click();assert d['clientes'][10]['nombre'] in cl.locator('tbody').inner_text();pg.locator('#adm-clientes button[data-clear]').click();cl.locator('input[data-search]').fill(first);pg.wait_for_timeout(250);assert first in cl.locator('tbody').inner_text();assert '@' not in cl.locator('tbody').inner_text()
  cl.locator('tbody a').first.click();pg.locator('#adm-cliente .adm-detailhead').wait_for();assert first in pg.locator('#adm-cliente .adm-detailhead').inner_text();pg.locator('#adm-cliente a[href="#adm-expediente"][data-entity]').first.click();pg.locator('#adm-expediente .adm-detailhead').wait_for();assert pg.locator('#adm-expediente .adm-kpi').count()==4;pg.locator('#adm-expediente a[href="#adm-documento"][data-entity]').first.click();pg.locator('#adm-documento .adm-detailhead').wait_for()
 else:
  assert cl.locator('.adm-tablebox').first.get_attribute('data-static-total')=='723';assert cl.locator('.adm-tablebox').first.locator('tbody tr').count()==723
  click('#adm-clientes .adm-native-pages > summary');click('#adm-clientes .adm-native-pages > details > summary');assert d['clientes'][10]['nombre'] in cl.locator('.adm-native-pages > details').first.inner_text()
 return total
with sync_playwright() as pw:
 browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
 total=0
 for js in (False,True):
  for w,h in [(1672,940),(1024,768),(390,844)]:
   pg=browser.new_page(viewport={'width':w,'height':h},java_script_enabled=js);errors=[];pg.on('pageerror',lambda e:errors.append(str(e)));pg.set_default_timeout(10000);pg.set_content(html,wait_until='domcontentloaded',timeout=45000)
   print(f'HTML cargado {w}×{h} · {"JS" if js else "sin JS"}',flush=True)
   total+=test(pg,js);assert not errors,errors
   print(f'OK: {w}×{h} · {"JS" if js else "sin JS"}: 29/29 vistas con contenido de base de datos, navegación y paginación.',flush=True);pg.close()
 print(f'OK: {total} comprobaciones de vistas.',flush=True)
 # Check actual HTTP served HTML (including separate styles and scripts) in the browser.
 url='http://127.0.0.1:18768/'
 p=subprocess.Popen([sys.executable,str(ROOT/'servidor.py'),'--port','18768','--sin-navegador'],cwd=ROOT,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
 try:
  for _ in range(40):
   try:live=urllib.request.urlopen(url,timeout=10).read();break
   except OSError:time.sleep(.2)
  else:raise RuntimeError('servidor no disponible')
  assert b'Preparando datos del m' not in live
  assert len(json.load(urllib.request.urlopen(url+'api/catalogo')))==79
  assert sum(len(z['indicadores']) for z in json.load(urllib.request.urlopen(url+'api/resumen'))['departamentos'])==54
  print('HTTP real: GET /, catálogo y resumen correctos.',flush=True)
  pg=browser.new_page(viewport={'width':1366,'height':900});errs=[];pg.on('pageerror',lambda e:errs.append(str(e)))
  try:
   pg.goto(url,wait_until='domcontentloaded',timeout=10000)
  except Exception as e:
   if 'ERR_BLOCKED_BY_ADMINISTRATOR' not in str(e):raise
   print('LÍMITE: Chromium bloquea localhost directo. HTTP verificado separadamente.',flush=True)
  else:
   assert test(pg,True)==29;assert not errs,errs;print('OK: 29/29 vistas sobre servidor HTTP directo.',flush=True)
  pg.close()
 finally:p.terminate();p.wait(timeout=5)
 browser.close()
