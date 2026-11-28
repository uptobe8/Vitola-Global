from pathlib import Path
from playwright.sync_api import sync_playwright
from lxml import html
import json,sqlite3,sys
root=Path(__file__).resolve().parents[1];file=root/'JiVitola_Suite_V17.html';doc=html.parse(str(file),parser=html.HTMLParser(huge_tree=True));routes=json.loads(doc.xpath('//script[@id="jiv-routes"]/text()')[0]);content=json.loads(doc.xpath('//script[@id="jiv-content"]/text()')[0]);areas=json.loads(doc.xpath('//script[@id="jiv-areas"]/text()')[0]);assert len(routes)==len(content)==400;assert len(areas)==12;links=0
for id,raw in content.items():
 p=html.fromstring(raw);assert p.get('id')==id and p.get('data-release')=='V17';assert p.xpath('.//*[contains(concat(" ",normalize-space(@class)," ")," demo ") and normalize-space(.)="DEMO · V17"]|.//*[contains(concat(" ",normalize-space(@class)," ")," jiv-release ") and normalize-space(.)="DEMO · V17"]'),id
 for dest in p.xpath('.//a[starts-with(@href,"#")]/@href'):
  assert dest[1:] in routes or dest=='#departamentos',(id,dest);links+=1
print(f'OK 400 rutas, 12 departamentos, 400 etiquetas V17, {links} enlaces originales con destino',flush=True)
with sync_playwright() as pw:
 browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--disable-dev-shm-usage']);total=0
 for w,h in [(390,844),(1024,768),(1440,900)]:
  page=browser.new_page(viewport={'width':w,'height':h},is_mobile=w==390,has_touch=w<=1024);errors=[];page.on('pageerror',lambda e:errors.append(str(e)));page.set_content(file.read_text(),wait_until='domcontentloaded',timeout=90000);assert page.locator('#jiv-view>.page').count()==1;assert page.locator('#jiv-view>.page').get_attribute('id')=='inicio';print('Loaded',w,flush=True)
  # Every route: click a genuine anchor, wait for actual hashchange, check rendered DOM and persistent navigation.
  ids=list(routes)
  for i in range(0,len(ids),40):
   results=page.evaluate('''async ({ids,routes})=>{const out=[];for(const id of ids){if(location.hash!=='#'+id){const a=document.createElement('a');a.href='#'+id;document.body.append(a);const changed=new Promise(resolve=>window.addEventListener('hashchange',resolve,{once:true}));a.click();a.remove();await changed;}const p=document.querySelector('#jiv-view>.page'),n=document.querySelector('#jiv-navigation'),r=n.getBoundingClientRect(),a=document.querySelector('#jiv-area'),title=p.querySelector('h1');out.push([id,p.id===id,!!title&&title.textContent.trim().length>0,p.innerText.includes('DEMO · V17'),r.bottom<=innerHeight+1&&r.top>=0&&r.height>=44,getComputedStyle(n).visibility==='visible',document.documentElement.scrollWidth<=innerWidth+2,a.getAttribute('href')==='#'+routes[id][0],document.querySelectorAll('#jiv-view>.page').length===1,document.querySelectorAll('#jiv-views a').length>0]);}return out;}''',{'ids':ids[i:i+40],'routes':routes});bad=[r for r in results if not all(r[1:])];assert not bad,(w,bad[:10]);total+=len(results)
  # Reproduce customer's route with real physical clicks/taps via visible controls, no programmatic hash assignments.
  page.locator('#jiv-home').click();page.locator('#jiv-view>#inicio').wait_for();page.locator('#jiv-dept-menu summary').click();page.locator('#jiv-departments a[href="#direccion"]').click();page.locator('#jiv-view>#direccion').wait_for();page.locator('#direccion a.module[href="#dir-24"]').click();page.locator('#jiv-view>#dir-24').wait_for();assert page.locator('#dir-24 .demo').inner_text()=='DEMO · V17';page.locator('#jiv-view-menu summary').click();page.locator('#jiv-views a[href="#dir-25"]').click();page.locator('#jiv-view>#dir-25').wait_for();page.locator('#jiv-area').click();page.locator('#jiv-view>#direccion').wait_for();page.go_back(wait_until='domcontentloaded');page.locator('#jiv-view>#dir-25').wait_for();page.go_forward(wait_until='domcontentloaded');page.locator('#jiv-view>#direccion').wait_for();
  page.locator('#direccion a.module[href="#dir-24"]').click();page.locator('#jiv-view>#dir-24').wait_for();page.screenshot(path=str(root.parent/f'v17_fix_{w}.png'));page.evaluate('window.scrollTo(0,document.body.scrollHeight)');assert page.locator('#jiv-home').is_visible();page.locator('#jiv-home').click();page.locator('#jiv-view>#inicio').wait_for();
  # Test all twelve department cards from the home and visible return control.
  for id in areas:
   page.locator(f'#inicio a.dept-card[href="#{id}"]').click();page.locator(f'#jiv-view>#{id}').wait_for();page.locator('#jiv-home').click();page.locator('#jiv-view>#inicio').wait_for()
  # Administration dynamic renderer still works with lazy mounting.
  page.locator('#jiv-dept-menu summary').click();page.locator('#jiv-departments a[href="#administracion"]').click();page.locator('#jiv-view>#administracion').wait_for();page.locator('#administracion a.module[href="#adm-crm"]').click();page.locator('#adm-crm .adm-content[data-renderer="js"]').wait_for();page.locator('#jiv-home').click();page.locator('#jiv-view>#inicio').wait_for();assert not errors,errors
  print(f'OK {w}x{h}: 400 rutas, menú persistente, recorrido Dirección, atrás/adelante, 12 accesos Home, CRM dinámico, sin errores JS',flush=True);page.close()
 browser.close();assert total==1200;print('OK 1200/1200 pruebas completas sobre HTML íntegro',flush=True)
