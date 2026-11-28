from pathlib import Path
import sys,re,json,subprocess,time,urllib.request,hashlib
from lxml import html
from playwright.sync_api import sync_playwright
root=Path('/mnt/data/JiVitola_Suite_V17');old=root.with_name('JiVitola_Suite_V16');mock=root.with_name('JiVitola_Mockups_V17');text=(root/'JiVitola_Suite_V17.html').read_text();a=html.fromstring((old/'JiVitola_Suite_V16.html').read_bytes());b=html.fromstring(text);get=lambda d:{e.get('id'):e for e in d.xpath('//*[@id and contains(concat(" ",normalize-space(@class)," ")," page ")]')};pa,pb=get(a),get(b);prefix=('adm-','par-','leg-','fin-','com-','atc-','mkt-','dir-','rrh-','ofi-','it-');prev=[k for k in pa if k.startswith(prefix)];new=[k for k in pb if k.startswith('sec-')];assert len(prev)==342 and len(new)==45 and 'seguridad' in pb
for k in pa:
 if k!='inicio':assert html.tostring(pa[k])==html.tostring(pb[k]),k
# only the original card changes from div to anchor
p=pb['inicio'].xpath('.//a[@href="#seguridad" and contains(@class,"dept-card")]')[0];p.tag='div';del p.attrib['href'];assert html.tostring(pa['inicio'])==html.tostring(pb['inicio']);p.tag='a';p.set('href','#seguridad')
for f in (old/'public').rglob('*'):
 if f.is_file():assert f.read_bytes()==(root/'public'/f.relative_to(old/'public')).read_bytes(),f
for src,dst in [('seguridad.py','app/seguridad.py'),('seguridad.css','public/css/seguridad.css')]:assert (mock/'Fuente_visual'/src).read_bytes()==(root/dst).read_bytes()
ids=b.xpath('//*[@id]/@id');links=b.xpath('//a[starts-with(@href,"#")]/@href');assert len(ids)==len(set(ids));assert not (set(x[1:] for x in links if len(x)>1)-set(ids));print(f'OK 342 vistas anteriores, Home principal solo nuevo enlace, recursos intactos, fuente visual exacta; {len(links)} enlaces internos; 46 pantallas nuevas.',flush=True)
inv=json.loads((mock/'Inventario_visual.json').read_text());assert len(inv)==46
for j,item in enumerate(inv):assert pb['seguridad' if j==0 else f'sec-{j:02}'].xpath('.//h1')[0].text_content()==item['titulo']
head=re.search(r'<head>.*?</head>',text,re.S).group(0);scripts=''.join(html.tostring(e,encoding='unicode') for e in b.xpath('//script[not(ancestor::*[contains(concat(" ",normalize-space(@class)," ")," page ")])]'));reduced='<!doctype html><html lang="es">'+head+'<body>'+''.join(html.tostring(pb[k],encoding='unicode') for k in new+['seguridad','inicio'])+scripts+'</body></html>'
with sync_playwright() as pw:
 browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--disable-dev-shm-usage']);n=0
 for js in (False,True):
  page=browser.new_page(java_script_enabled=js);errors=[];page.on('pageerror',lambda e:errors.append(str(e)));page.set_content(reduced,wait_until='domcontentloaded',timeout=60000)
  for w,h in [(1440,960),(1024,768),(390,844)]:
   page.set_viewport_size({'width':w,'height':h});page.evaluate("location.hash='inicio'")
   def click(s):assert page.evaluate('(s)=>{let a=document.querySelector(s);if(!a)return false;a.click();return true}',s),s
   def check(rid):
    state=page.evaluate('''id=>{let s=document.getElementById(id);return [location.hash==='#'+id,getComputedStyle(s).display!=='none',s.querySelectorAll('.panel').length,s.innerText.length,document.documentElement.scrollWidth<=innerWidth+2]}''',rid);assert state[0] and state[1] and state[2]>0 and state[3]>150 and state[4],(rid,w,js,state)
   click('#inicio a.dept-card[href="#seguridad"]');check('seguridad');n+=1
   if not js:page.screenshot(path=f'/tmp/jiv17_home_{w}.png',full_page=True)
   for i in range(1,46):
    rid=f'sec-{i:02}';click(f'#seguridad a.sec-homecard[href="#{rid}"]' if i%5==1 else f'#sec-{i-1:02} .p-tabs a[href="#{rid}"]');check(rid);n+=1
    if i==1 and not js:page.screenshot(path=f'/tmp/jiv17_view_{w}.png',full_page=True)
    if i%5==0:click(f'#{rid} .p-back');check('seguridad')
   # exercise a genuine native disclosure if present
   page.evaluate("location.hash='sec-03'")
   actual=page.locator('#sec-03 .sec-extra summary').count()
   if actual:click('#sec-03 .sec-extra summary');assert page.locator('#sec-03 .sec-extra').first.evaluate('(e)=>e.open');click('#sec-03 .sec-extra summary')
   click('#seguridad .bottom a[href="#inicio"]') if False else page.evaluate("location.hash='seguridad'")
   click('#seguridad .bottom a[href="#inicio"]');assert page.evaluate("location.hash==='#inicio'")
   print(f'OK navegación Home + 45 vistas: {w}px JS={js}',flush=True)
  assert not errors,errors;page.close()
 browser.close();assert n==276
print('OK 276 comprobaciones de navegación de las 46 pantallas nuevas.',flush=True)
