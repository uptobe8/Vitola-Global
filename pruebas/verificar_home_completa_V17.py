from pathlib import Path
from playwright.sync_api import sync_playwright
import subprocess,sys,time,urllib.request,json
root=Path(__file__).resolve().parents[1]
proc=subprocess.Popen([sys.executable,str(root/'servidor.py'),'--port','18787','--sin-navegador'],cwd=root,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
try:
 url='http://127.0.0.1:18787/'
 for _ in range(40):
  try:
   with urllib.request.urlopen(url,timeout=20) as response:live=response.read().decode()
   break
  except OSError:time.sleep(.2)
 else:raise RuntimeError('Servidor no disponible')
 assert all(x in live for x in ['sec-45','it-30','ofi-30','adm-clientes']);del live
 assert len(json.load(urllib.request.urlopen(url+'api/catalogo')))==79;assert urllib.request.urlopen(url+'css/seguridad.css').status==200
 print('OK servidor local, 79 funciones y CSS de Seguridad.',flush=True)
finally:proc.terminate();proc.wait()
with sync_playwright() as pw:
 browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--disable-dev-shm-usage']);page=browser.new_page(viewport={'width':1440,'height':960});errs=[];page.on('pageerror',lambda e:errs.append(str(e)));page.set_content((root/'JiVitola_Suite_V17.html').read_text(),wait_until='domcontentloaded',timeout=90000)
 def click(s):assert page.evaluate('(s)=>{let a=document.querySelector(s);if(!a)return false;a.click();return true}',s),s
 def check(rid):assert page.evaluate('''id=>location.hash==='#'+id && getComputedStyle(document.getElementById(id)).display!=='none' && document.getElementById(id).innerText.length>150''',rid),rid
 for dept in ['direccion','administracion','comercial','marketing','atencion','colaboradores','legal','finanzas','rrhh','oficinas','informatica','seguridad']:
  page.evaluate("location.hash='inicio'");click(f'#inicio a.dept-card[href="#{dept}"]');check(dept)
 for i in range(1,46,5):
  rid=f'sec-{i:02}';click(f'#seguridad a.sec-homecard[href="#{rid}"]');check(rid);click(f'#{rid} .p-back');check('seguridad')
 assert not errs,errs;page.close();browser.close()
print('OK 12 accesos departamentales y 9 módulos de Seguridad desde el HTML completo.',flush=True)
