from pathlib import Path
from lxml import html
from playwright.sync_api import sync_playwright
import re,sys,subprocess,time,urllib.request,json
root=Path('/mnt/data/JiVitola_Suite_V11');old=Path('/mnt/data/JiVitola_Suite_V10');a=(old/'JiVitola_Suite_V10.html').read_text();b=(root/'JiVitola_Suite_V11.html').read_text();pa=html.fromstring(a);pb=html.fromstring(b)
prev={e.get('id'):e for e in pa.xpath('//*[@id and contains(concat(" ",normalize-space(@class)," ")," page ")]')};curr={e.get('id'):e for e in pb.xpath('//*[@id and contains(concat(" ",normalize-space(@class)," ")," page ")]')};ids=[i for i in prev if i.startswith(('adm-','par-','leg-','fin-','com-'))];assert len(ids)==161,len(ids)
for i in ids:
 assert html.tostring(prev[i])==html.tostring(curr[i]),i
assert len([i for i in curr if i.startswith(('adm-','par-','leg-','fin-','com-','atc-'))])==190
allids=set(pb.xpath('//*[@id]/@id'));links=pb.xpath('//a[starts-with(@href,"#")]/@href');missing=set(x[1:] for x in links if len(x)>1 and x[1:] not in allids);assert not missing,missing
print(f'OK 161 vistas heredadas idénticas; 190 rutas; {len(links)} enlaces internos sin destino inexistente',flush=True)
# Isolate only the approved new module and its entry pages for responsive route tests; exact original markup/styles.
head=re.search(r'<head>.*?</head>',b,re.S).group(0);newids=[f'atc-{i:02}' for i in range(1,30)];extract=lambda i:html.tostring(curr[i],encoding='unicode');reduced='<!doctype html><html lang="es">'+head+'<body>'+''.join(extract(i) for i in newids+['atencion','inicio'])+'</body></html>'
with sync_playwright() as pw:
 browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox']);n=0
 for js in [False,True]:
  for w,h in [(1440,960),(1024,768),(390,844)]:
   page=browser.new_page(viewport={'width':w,'height':h},java_script_enabled=js);errors=[];page.on('pageerror',lambda e:errors.append(str(e)));page.set_content(reduced,wait_until='domcontentloaded',timeout=60000)
   def click(s):assert page.evaluate('(s)=>{const a=document.querySelector(s);if(!a)return false;a.click();return true}',s),s
   click('#inicio a.dept-card[href="#atencion"]')
   starts={1,7,11,17,21,26};ends={6,10,16,20,25,29}
   for i in range(1,30):
    rid=f'atc-{i:02}';click(f'#atencion a.module[href="#{rid}"]' if i in starts else f'#atc-{i-1:02} .p-tabs a[href="#{rid}"]')
    state=page.evaluate('''id=>{const e=document.getElementById(id);return [getComputedStyle(e).display!=='none', e.querySelectorAll('.panel').length, e.innerText.length,document.documentElement.scrollWidth>innerWidth+2,location.hash]}''',rid);assert state[0] and state[1]>0 and state[2]>150 and not state[3] and state[4]=='#'+rid,(rid,w,js,state);n+=1
    if i==11:
     click(f'#{rid} .atc-extra summary');assert page.evaluate(f"document.querySelector('#{rid} .atc-extra').open");assert page.evaluate(f"document.querySelector('#{rid} .atc-extra tbody').children.length")==25;click(f'#{rid} .atc-extra summary')
    if w==390 and i==13 and not js:page.screenshot(path='/tmp/jiv11_mobile.png',full_page=True)
    if i in ends:click(f'#{rid} .p-back')
   click('#atencion a[href="#inicio"]');assert not errors,errors;print(f'OK nuevas 29: {w}x{h}, JS={js}',flush=True);page.close()
 browser.close();assert n==174;print('OK 174 pruebas de las nuevas vistas (módulo aislado, marcado y CSS originales)',flush=True)
proc=subprocess.Popen([sys.executable,str(root/'servidor.py'),'--port','18781','--sin-navegador'],cwd=root,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
try:
 for i in range(30):
  try:live=urllib.request.urlopen('http://127.0.0.1:18781/',timeout=10).read().decode();break
  except OSError:time.sleep(.2)
 else:raise RuntimeError('HTTP no disponible')
 assert 'atc-29' in live and 'AS11-0001' in live and 'com-36' in live and 'adm-clientes' in live;assert len(json.load(urllib.request.urlopen('http://127.0.0.1:18781/api/catalogo')))==79;assert urllib.request.urlopen('http://127.0.0.1:18781/css/atencion.css').status==200;print('OK servidor local, 79 funciones y CSS',flush=True)
finally:proc.terminate();proc.wait()
