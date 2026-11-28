from pathlib import Path
from playwright.sync_api import sync_playwright
import subprocess,sys,time,urllib.request,json
root=Path(__file__).resolve().parents[1];port=18765
p=subprocess.Popen([sys.executable,str(root/'servidor.py'),'--port',str(port),'--sin-navegador'],cwd=root,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
try:
 url=f'http://127.0.0.1:{port}'
 for i in range(50):
  try:
   urllib.request.urlopen(url+'/',timeout=2);break
  except OSError:time.sleep(.2)
 else:raise RuntimeError('Servidor no disponible')
 assert len(json.load(urllib.request.urlopen(url+'/api/catalogo')))==79
 assert len(json.load(urllib.request.urlopen(url+'/api/resumen'))['departamentos'])==11
 with sync_playwright() as pw:
  browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
  for w,h in [(1672,940),(1024,768),(390,844)]:
   pg=browser.new_page(viewport={'width':w,'height':h});pg.set_default_timeout(4000);errs=[];failed=[];pg.on('pageerror',lambda er:errs.append(str(er)));pg.on('requestfailed',lambda r:failed.append(r.url));pg.set_content((root/'JiVitola_Suite_V6.html').read_text(),wait_until='load');assert pg.locator('#inicio').is_visible();assert pg.locator('#inicio .dept-card[href]').count()==10
   assert pg.evaluate('document.documentElement.scrollWidth <= window.innerWidth+2'),w
   for slug in ['direccion','administracion','comercial','marketing','atencion','colaboradores','legal','finanzas','rrhh','oficinas']:
    pg.locator('#inicio a.dept-card[href="#'+slug+'"]').click();assert pg.locator('#'+slug).is_visible(),slug;assert pg.evaluate('document.documentElement.scrollWidth <= window.innerWidth+2'),(w,slug)
    pg.locator('#'+slug+' a[href="#inicio"]').filter(visible=True).first.click();assert pg.locator('#inicio').is_visible(),slug
   assert not errs and not failed,(errs,failed)
   if w==1672:pg.screenshot(path='/tmp/jiv4_home.png',full_page=True)
   print(f'OK: {w} × {h}, 10 entradas y 10 retornos, sin errores ni desbordamiento horizontal.')
   pg.close()
  browser.close()
 print('OK: API catálogo y resumen (GET).')
finally:p.terminate();p.wait(timeout=5)
