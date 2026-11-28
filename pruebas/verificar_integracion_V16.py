from pathlib import Path
import sys,re,json,subprocess,time,urllib.request,hashlib
from lxml import html
from playwright.sync_api import sync_playwright
root=Path('/mnt/data/JiVitola_Suite_V16');old=root.with_name('JiVitola_Suite_V15');mock=root.with_name('JiVitola_Mockups_V16');text=(root/'JiVitola_Suite_V16.html').read_text();a=html.fromstring((old/'JiVitola_Suite_V15.html').read_bytes());b=html.fromstring(text);get=lambda d:{e.get('id'):e for e in d.xpath('//*[@id and contains(concat(" ",normalize-space(@class)," ")," page ")]')};pa,pb=get(a),get(b);prefix=('adm-','par-','leg-','fin-','com-','atc-','mkt-','dir-','rrh-','ofi-');prev=[k for k in pa if k.startswith(prefix)];new=[k for k in pb if k.startswith('it-')];assert len(prev)==312 and len(new)==30 and 'informatica' in pb
for k in pa:
 if k!='inicio':assert html.tostring(pa[k])==html.tostring(pb[k]),k
# only the original card changes from div to anchor
p=pb['inicio'].xpath('.//a[@href="#informatica" and contains(@class,"dept-card")]')[0];p.tag='div';del p.attrib['href'];assert html.tostring(pa['inicio'])==html.tostring(pb['inicio']);p.tag='a';p.set('href','#informatica')
for f in (old/'public').rglob('*'):
 if f.is_file():assert f.read_bytes()==(root/'public'/f.relative_to(old/'public')).read_bytes(),f
for src,dst in [('informatica.py','app/informatica.py'),('informatica.css','public/css/informatica.css')]:assert (mock/'Fuente_visual'/src).read_bytes()==(root/dst).read_bytes()
ids=b.xpath('//*[@id]/@id');links=b.xpath('//a[starts-with(@href,"#")]/@href');assert len(ids)==len(set(ids));assert not (set(x[1:] for x in links if len(x)>1)-set(ids));print(f'OK 312 vistas anteriores, Home principal solo nuevo enlace, recursos intactos, fuente visual exacta; {len(links)} enlaces internos; 31 pantallas nuevas.',flush=True)
inv=json.loads((mock/'Inventario_visual.json').read_text());assert len(inv)==31
for j,item in enumerate(inv):assert pb['informatica' if j==0 else f'it-{j:02}'].xpath('.//h1')[0].text_content()==item['titulo']
head=re.search(r'<head>.*?</head>',text,re.S).group(0);scripts=''.join(html.tostring(e,encoding='unicode') for e in b.xpath('//script[not(ancestor::*[contains(concat(" ",normalize-space(@class)," ")," page ")])]'));reduced='<!doctype html><html lang="es">'+head+'<body>'+''.join(html.tostring(pb[k],encoding='unicode') for k in new+['informatica','inicio'])+scripts+'</body></html>'
with sync_playwright() as pw:
 browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--disable-dev-shm-usage']);n=0
 for js in (False,True):
  page=browser.new_page(java_script_enabled=js);errors=[];page.on('pageerror',lambda e:errors.append(str(e)));page.set_content(reduced,wait_until='domcontentloaded',timeout=60000)
  for w,h in [(1440,960),(1024,768),(390,844)]:
   page.set_viewport_size({'width':w,'height':h});page.evaluate("location.hash='inicio'")
   def click(s):assert page.evaluate('(s)=>{let a=document.querySelector(s);if(!a)return false;a.click();return true}',s),s
   def check(rid):
    state=page.evaluate('''id=>{let s=document.getElementById(id);return [location.hash==='#'+id,getComputedStyle(s).display!=='none',s.querySelectorAll('.panel').length,s.innerText.length,document.documentElement.scrollWidth<=innerWidth+2]}''',rid);assert state[0] and state[1] and state[2]>0 and state[3]>150 and state[4],(rid,w,js,state)
   click('#inicio a.dept-card[href="#informatica"]');check('informatica');n+=1
   if not js:page.screenshot(path=f'/tmp/jiv16_home_{w}.png',full_page=True)
   for i in range(1,31):
    rid=f'it-{i:02}';click(f'#informatica a.it-homecard[href="#{rid}"]' if i%5==1 else f'#it-{i-1:02} .p-tabs a[href="#{rid}"]');check(rid);n+=1
    if i==1 and not js:page.screenshot(path=f'/tmp/jiv16_view_{w}.png',full_page=True)
    if i%5==0:click(f'#{rid} .p-back');check('informatica')
   # exercise a genuine native disclosure if present
   page.evaluate("location.hash='it-03'")
   actual=page.locator('#it-03 .it-extra summary').count()
   if actual:click('#it-03 .it-extra summary');assert page.locator('#it-03 .it-extra').first.evaluate('(e)=>e.open');click('#it-03 .it-extra summary')
   click('#informatica .bottom a[href="#inicio"]') if False else page.evaluate("location.hash='informatica'")
   click('#informatica .bottom a[href="#inicio"]');assert page.evaluate("location.hash==='#inicio'")
   print(f'OK navegación Home + 30 vistas: {w}px JS={js}',flush=True)
  assert not errors,errors;page.close()
 browser.close();assert n==186
print('OK 186 comprobaciones de navegación de las 31 pantallas nuevas.',flush=True)
proc=subprocess.Popen([sys.executable,str(root/'servidor.py'),'--port','18786','--sin-navegador'],cwd=root,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
try:
 url='http://127.0.0.1:18786/'
 for _ in range(40):
  try:live=urllib.request.urlopen(url,timeout=20).read().decode();break
  except OSError:time.sleep(.2)
 else:raise RuntimeError('Servidor no disponible')
 assert 'it-30' in live and 'ofi-30' in live and 'adm-clientes' in live;assert len(json.load(urllib.request.urlopen(url+'api/catalogo')))==79;assert urllib.request.urlopen(url+'css/informatica.css').status==200
 with sync_playwright() as pw:
  browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--disable-dev-shm-usage']);page=browser.new_page(viewport={'width':1440,'height':960});errs=[];page.on('pageerror',lambda e:errs.append(str(e)));page.set_content(text,wait_until='domcontentloaded',timeout=60000)
  def click(s):assert page.evaluate('(s)=>{let a=document.querySelector(s);if(!a)return false;a.click();return true}',s),s
  click('#inicio a.dept-card[href="#informatica"]');assert page.evaluate("location.hash==='#informatica'")
  for i in [1,6,11,16,21,26]:
   rid=f'it-{i:02}';click(f'#informatica a.it-homecard[href="#{rid}"]');assert page.evaluate('''id=>location.hash==='#'+id && getComputedStyle(document.getElementById(id)).display!=='none' && document.getElementById(id).innerText.length>150''',rid);click(f'#{rid} .p-back')
  assert not errs,errs;page.close();browser.close()
 print('OK servidor local, 79 funciones, CSS y seis módulos desde la Home del HTML completo.',flush=True)
finally:proc.terminate();proc.wait()
