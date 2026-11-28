from pathlib import Path
from lxml import html
from playwright.sync_api import sync_playwright
import re,json
root=Path(__file__).resolve().parents[1];b=(root/'JiVitola_Suite_V17.html').read_text();doc=html.fromstring(b)
head=re.search(r'<head>.*?</head>',b,re.S).group(0);pages={e.get('id'):e for e in doc.xpath('//*[@id and contains(concat(" ",normalize-space(@class)," ")," page ")]')};extract=lambda i:html.tostring(pages[i],encoding='unicode')
# preserve actual embedded scripts including admin JSON and menu logic
scripts=''.join(html.tostring(e,encoding='unicode') for e in doc.xpath('//script[not(ancestor::*[contains(concat(" ",normalize-space(@class)," ")," page ")])]'))
groups={'adm-':'administracion','par-':'colaboradores','leg-':'legal','fin-':'finanzas','com-':'comercial','atc-':'atencion','mkt-':'marketing','dir-':'direccion','rrh-':'rrhh','ofi-':'oficinas','it-':'informatica','sec-':'seguridad'}
passed=0
with sync_playwright() as p:
 browser=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
 for prefix,dept in groups.items():
  ids=[i for i in pages if i.startswith(prefix)];reduced='<!doctype html><html lang="es">'+head+'<body>'+''.join(extract(i) for i in ids+[dept,'inicio'])+scripts+'</body></html>'
  for js in (False,True):
   page=browser.new_page(java_script_enabled=js);errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
   page.set_content(reduced,wait_until='domcontentloaded',timeout=60000)
   for w,h in [(1440,960),(1024,768),(390,844)]:
    page.set_viewport_size({'width':w,'height':h});
    # Batch checks inside browser; dispatch hashchange via actual navigation, then wait for paint.
    results=page.evaluate('''async ({ids,w,prefix,js})=>{let results=[];for(let id of ids){location.hash=id;if(js)await new Promise(r=>setTimeout(r,0));let el=document.getElementById(id);let content=prefix==='adm-'?el.querySelector('.adm-content'):el;results.push([id,getComputedStyle(el).display!=='none',content.innerText.length,document.documentElement.scrollWidth<=w+2,location.hash==='#'+id,prefix!=='adm-'||!js||content.dataset.renderer==='js']);}return results;}''',{'ids':ids,'w':w,'prefix':prefix,'js':js})
    bad=[r for r in results if not(r[1] and r[2]>100 and r[3] and r[4] and r[5])];assert not bad,(dept,w,js,bad[:4]);passed+=len(results);print(f'OK {dept}: {len(results)} rutas, {w} px, JS={js}',flush=True)
   assert not errors,(dept,errors);page.close()
 browser.close()
assert passed==2322,passed
print('OK 2322 comprobaciones acumuladas: 387 vistas × 3 resoluciones × 2 modos JS. Módulos aislados con HTML, CSS y scripts originales; pruebas de presencia, contenido, hash y desbordamiento.',flush=True)
