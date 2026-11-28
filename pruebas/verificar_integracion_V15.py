from pathlib import Path
from lxml import html
from playwright.sync_api import sync_playwright
import sys, re, subprocess, time, urllib.request, json, collections, hashlib
root=Path(__file__).resolve().parents[1]; old=Path(sys.argv[1]) if len(sys.argv)>1 else root.parent/'JiVitola_Suite_V14'
a=html.fromstring((old/'JiVitola_Suite_V14.html').read_bytes()); b=html.fromstring((root/'JiVitola_Suite_V15.html').read_bytes());
get=lambda d:{e.get('id'):e for e in d.xpath('//*[@id and contains(concat(" ",normalize-space(@class)," ")," page ")]')}
pa,pb=get(a),get(b);prefix=('adm-','par-','leg-','fin-','com-','atc-','mkt-','dir-','rrh-');previous=[k for k in pa if k.startswith(prefix)];new=[k for k in pb if k.startswith('ofi-')];assert len(previous)==282 and len(new)==30
for k in previous:assert html.tostring(pa[k])==html.tostring(pb[k]),k
for k in pa:
 if k!='oficinas':assert html.tostring(pa[k])==html.tostring(pb[k]),k
for p in (old/'public').rglob('*'):
 if p.is_file():assert p.read_bytes()==(root/'public'/p.relative_to(old/'public')).read_bytes(),p
ids=b.xpath('//*[@id]/@id');links=b.xpath('//a[starts-with(@href,"#")]/@href');assert len(ids)==len(set(ids));assert not (set(x[1:] for x in links if len(x)>1)-set(ids));print(f'OK 282 vistas anteriores y todas las homes anteriores salvo enlaces Oficinas idénticas; recursos CSS/JS/imágenes originales intactos; {len(links)} enlaces sin destino roto; 30 rutas nuevas.',flush=True)
text=(root/'JiVitola_Suite_V15.html').read_text();head=re.search(r'<head>.*?</head>',text,re.S).group(0);scripts=''.join(html.tostring(e,encoding='unicode') for e in b.xpath('//script[not(ancestor::*[contains(concat(" ",normalize-space(@class)," ")," page ")])]'));reduced='<!doctype html><html lang="es">'+head+'<body>'+''.join(html.tostring(pb[k],encoding='unicode') for k in new+['oficinas','inicio'])+scripts+'</body></html>'
with sync_playwright() as pw:
 browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox']);n=0
 for js in (False,True):
  page=browser.new_page(java_script_enabled=js);errors=[];page.on('pageerror',lambda e:errors.append(str(e)));page.set_content(reduced,wait_until='domcontentloaded',timeout=60000)
  for w,h in [(1440,960),(1024,768),(390,844)]:
   page.set_viewport_size({'width':w,'height':h});page.evaluate("location.hash='inicio'")
   def click(s):assert page.evaluate('(s)=>{let a=document.querySelector(s);if(!a)return false;a.click();return true}',s),s
   click('#inicio a.dept-card[href="#oficinas"]');assert page.evaluate("location.hash==='#oficinas'")
   starts={1,7,12,17,22,26};ends={6,11,16,21,25,30}
   for i in range(1,31):
    rid=f'ofi-{i:02}';click(f'#oficinas a.module[href="#{rid}"]' if i in starts else f'#ofi-{i-1:02} .p-tabs a[href="#{rid}"]');state=page.evaluate('''id=>{let s=document.getElementById(id);return [location.hash==='#'+id,getComputedStyle(s).display!=='none',s.querySelectorAll('.panel').length,s.innerText.length,document.documentElement.scrollWidth<=innerWidth+2]}''',rid);assert state[0] and state[1] and state[2]>0 and state[3]>150 and state[4],(rid,w,js,state);n+=1
    if i==4:
     click(f'#{rid} .ofi-extra summary');assert page.evaluate(f"document.querySelector('#{rid} .ofi-extra').open");assert page.evaluate(f"document.querySelector('#{rid} .ofi-extra tbody').children.length")==25;click(f'#{rid} .ofi-extra summary')
    if i==1 and not js:page.screenshot(path=f'/tmp/jiv15_integrada_{w}.png',full_page=True)
    if i in ends:click(f'#{rid} .p-back')
   click('#oficinas a[href="#inicio"]');assert page.evaluate("location.hash==='#inicio'");print(f'OK navegación Oficinas: 30 vistas; {w}px; JS={js}',flush=True)
  assert not errors,errors;page.close()
 browser.close();assert n==180
print('OK 180 pruebas de navegación nuevas con enlaces reales y desplegables; módulos aislados.',flush=True)
proc=subprocess.Popen([sys.executable,str(root/'servidor.py'),'--port','18785','--sin-navegador'],cwd=root,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
try:
 url='http://127.0.0.1:18785/'
 for _ in range(40):
  try:live=urllib.request.urlopen(url,timeout=20).read().decode();break
  except OSError:time.sleep(.2)
 else:raise RuntimeError('Servidor no disponible')
 assert 'ofi-30' in live and 'dir-28' in live and 'adm-clientes' in live;assert len(json.load(urllib.request.urlopen(url+'api/catalogo')))==79;assert urllib.request.urlopen(url+'css/oficinas.css').status==200
 # HTTP comprobado mediante urllib; navegador sobre exportación HTML completa, sin navegación local bloqueada por entorno.
 with sync_playwright() as pw:
  browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox']);page=browser.new_page(viewport={'width':1440,'height':960});errs=[];page.on('pageerror',lambda e:errs.append(str(e)));page.set_content(text,wait_until='domcontentloaded',timeout=60000)
  def click(s):assert page.evaluate('(s)=>{let a=document.querySelector(s);if(!a)return false;a.click();return true}',s),s
  click('#inicio a.dept-card[href="#oficinas"]');assert page.evaluate("location.hash==='#oficinas'")
  for i in [1,7,12,17,22,26]:
   rid=f'ofi-{i:02}';click(f'#oficinas a.module[href="#{rid}"]');assert page.evaluate('''id=>location.hash==='#'+id && getComputedStyle(document.getElementById(id)).display!=='none' && document.getElementById(id).innerText.length>150''',rid);click(f'#{rid} .p-back')
  assert not errs,errs;page.close();browser.close()
 print('OK servidor local, catálogo 79 funciones, CSS Oficinas y las seis entradas Oficinas desde la Home del HTML completo en Chromium PC.',flush=True)
finally:proc.terminate();proc.wait()
