from pathlib import Path
from lxml import html, etree
import json,re,shutil,hashlib,collections
from .datos import ROOT,conectar
from .render import renderizar,resumen
AREAS={'direccion':'Dirección general','administracion':'Administración','comercial':'Comercial y ventas','marketing':'Marketing y publicidad','atencion':'Atención al cliente','colaboradores':'Captación y gestión de colaboradores','legal':'Legal','finanzas':'Finanzas y facturación','rrhh':'Recursos humanos','oficinas':'Gestión y control de oficinas','informatica':'Informática y desarrollo','seguridad':'Seguridad y control interno'}
PREFIX=dict(zip(['dir','adm','com','mkt','atc','par','leg','fin','rrh','ofi','it','sec'],AREAS))
def area(id):return id if id in AREAS or id=='inicio' else PREFIX[id.split('-')[0]]
def cls(n):return 'contains(concat(" ",normalize-space(@class)," ")," '+n+' ")'
def js(v):return json.dumps(v,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c').replace('\u2028','\\u2028').replace('\u2029','\\u2029')
def build(dest=None):
 dest=Path(dest or ROOT/'web');dest.mkdir(exist_ok=True);(dest/'vistas').mkdir(exist_ok=True);(dest/'datos').mkdir(exist_ok=True);(dest/'api').mkdir(exist_ok=True)
 for sub in ['datos/admin','fragmentos']:
  d=dest/sub;shutil.rmtree(d,ignore_errors=True);d.mkdir(parents=True)
 (dest/'datos/administracion.js').unlink(missing_ok=True)
 with conectar() as c:
  markup=renderizar(c); summary=resumen(c);catalog=[dict(id=a,departamento=b,funcion=d) for a,b,d in c.execute('SELECT f.id,d.nombre,f.nombre FROM funciones f JOIN departamentos d ON d.id=f.departamento_id ORDER BY d.orden,f.orden')]
 doc=html.document_fromstring(markup,parser=html.HTMLParser(huge_tree=True));body=doc.find('body');pages=body.xpath('./*['+cls('page')+']');assert len(pages)==400
 for directory in ['assets','css','js']:shutil.copytree(ROOT/'public'/directory,dest/directory,dirs_exist_ok=True)
 (dest/'js/intro-content.js').unlink(missing_ok=True)
 intro_original=(ROOT/'public/intro/vitola.html').read_text()
 intro_markup=intro_original[intro_original.index('<main id="intro"'):intro_original.index('</main>')+7].replace('<main id="intro"','<div id="intro"',1).replace('</main>','</div>')
 manifest={};stats={'tables':0,'fields':0,'search':0,'admin_tables_removed':0};all_links=[];home=''
 adm=json.loads(body.xpath('./script[@id="adm-data"]/text()')[0])
 admin_source=(ROOT/'public/js/administracion.js').read_text();admin_routes={}
 for line in admin_source.split('const routes={',1)[1].split('\n};',1)[0].splitlines():
  m=re.match(r'(\w+):',line)
  if not m:continue
  keys=set(re.findall(r'\bD\.(\w+)',line))
  if 'leadHistory(' in line:keys.update(['llamadas','conversaciones','mensajes','notas'])
  if 'docsFor' in line:keys.add('documentos')
  if keys & {'leads','clientes'}:keys.add('ultimos')
  admin_routes['adm-'+m[1]]=sorted(keys)
 ultimos={}
 for event in adm['llamadas']+adm['conversaciones']:
  k=event['lead_id'];f=event['fecha']
  if not ultimos.get(k) or f>ultimos[k]:ultimos[k]=f
 assert len(admin_routes)==29 and all(k in adm or k=='ultimos' for ks in admin_routes.values() for k in ks)
 # CRM uses only state counts and list lengths, plus the original task and duplicate totals.
 # Project only the fields actually read by that renderer, leaving full data available on its own routes.
 crm={'leads':[{'estado':x['estado']} for x in adm['leads']], 'clientes':[None]*len(adm['clientes']), 'duplicados':[None]*len(adm['duplicados']), 'seguimiento':adm['seguimiento'][:5]}
 # preserve pending-task count, which uses all seguimiento rows
 crm['seguimiento']=adm['seguimiento']
 admin_routes['adm-crm']=['crm']
 for key,value in {**adm,'crm':crm,'ultimos':ultimos}.items():
  (dest/'datos/admin'/f'{key}.js').write_text('window.JiVitolaAdminPart('+js(key)+','+js(value)+');')
 fragment_sizes={};fragment_refs=0
 for p in pages:
  id=p.get('id');a=area(id);h=p.xpath('.//h1');title=' '.join(h[0].text_content().split()) if h else AREAS.get(a,'Inicio');manifest[id]=[a,title];p.set('data-release','V20')
  for e in p.xpath('.//*['+cls('demo')+']'):
   if re.fullmatch(r'\s*DEMO\s*·\s*V\d+\s*',e.text or ''):e.text='DEMO · V20'
  for e in p.xpath('.//header['+cls('topbar')+']'):
   b=etree.SubElement(e,'span',{'class':'jiv-release'});b.text='DEMO · V20'
  for e in p.xpath('.//*['+cls('drawer-links')+']'):
   for destid in AREAS:
    if not e.xpath('.//a[@href=$url]',url='#'+destid):l=etree.SubElement(e,'a',href='#'+destid);l.text=AREAS[destid]
  for e in p.xpath('.//*['+cls('searchbox')+' or '+cls('search')+']'):
   if 'Buscar en' not in e.text_content():continue
   e.clear(keep_tail=True);e.set('class','jiv-search');e.append(html.fragment_fromstring('<button type="button" class="jiv-search-trigger" aria-label="Buscar en toda la suite">⌕ Buscar en toda la suite…</button>'));stats['search']+=1
  for e in p.xpath('.//*['+cls('bottom')+' or '+cls('bottom-nav')+']'):e.set('hidden','');e.set('aria-hidden','true')
  for e in p.xpath('.//table'):
   if not e.xpath('./caption'):
    panel=e.xpath('ancestor::*[.//h2][1]');label=panel[0].xpath('.//h2/text()')[0] if panel and panel[0].xpath('.//h2/text()') else title
    cap=etree.Element('caption',{'class':'jiv-sr-only'});cap.text=label;e.insert(0,cap)
   stats['tables']+=1
  for i,e in enumerate(p.xpath('.//input|.//textarea|.//select')):
   if not e.get('aria-label') and not e.get('aria-labelledby') and not e.xpath('ancestor::label'):
    e.set('aria-label',e.get('placeholder') or ('Destinatario' if e.get('type')=='email' else 'Cuerpo del mensaje' if e.tag=='textarea' else 'Asunto' if id=='adm-redactar' else title+' · campo '+str(i+1)));stats['fields']+=1
  # Keep Administration's interactive renderer as the single representation. Its data file is loaded only on demand.
  if id.startswith('adm-'):
   target=p.xpath('.//*['+cls('adm-content')+']')[0];stats['admin_tables_removed']+=len(target.xpath('.//table'));target.clear(keep_tail=True);target.set('class','adm-content');target.set('aria-live','polite');target.text='Cargando datos de Administración…'
  all_links.extend((id,x) for x in p.xpath('.//a[starts-with(@href,"#")]/@href'))
  # Closed disclosure batches are separate, deduplicated resources. Keep original summaries and all rows.
  for detail in p.xpath('.//details[not(@open)]'):
   if not any(x.endswith('-extra') for x in (detail.get('class') or '').split()):continue
   nodes=[x for x in detail if x.tag!='summary'];payload=''.join(html.tostring(x,encoding='unicode',method='html') for x in nodes)
   if not payload or len(payload.encode())<1500:continue
   payload=re.sub(r'(?<=["\'(])\/assets/','assets/',payload)
   key=hashlib.sha256(payload.encode()).hexdigest()[:24];fragment_refs+=1
   if key not in fragment_sizes:
    f=dest/'fragmentos'/f'{key}.js';f.write_text('window.JiVitolaFragment('+js(key)+','+js(payload)+');');fragment_sizes[key]=f.stat().st_size
   for x in nodes:detail.remove(x)
   detail.set('data-jiv-fragment',key)
  raw=html.tostring(p,encoding='unicode',method='html');raw=re.sub(r'(?<=["\'(])\/assets/','assets/',raw)
  if id=='inicio':home=raw
  (dest/'vistas'/f'{id}.js').write_text('window.JiVitolaRoute('+js(id)+','+js(raw)+');')
 assert len(manifest)==400;assert all(v[1:] in manifest or v=='#departamentos' for _,v in all_links);assert stats['search']==400,stats
 # Initial shell loads only the Home, shared styles and compact route manifest.
 nav='''<nav id="jiv-navigation" aria-label="Navegación principal"><a id="jiv-home" href="#inicio">⌂<span>Inicio</span></a><details id="jiv-dept-menu"><summary>▦<span>Departamentos</span></summary><div class="jiv-menu" id="jiv-departments"></div></details><a id="jiv-area" href="#inicio">↶<span>Mi área</span></a><details id="jiv-view-menu"><summary>☰<span>Vistas</span></summary><div class="jiv-menu" id="jiv-views"></div></details></nav><dialog id="jiv-search-dialog" aria-labelledby="jiv-search-title"><div class="jiv-search-head"><h2 id="jiv-search-title">Buscar en la suite</h2><button type="button" id="jiv-search-close" aria-label="Cerrar buscador">×</button></div><label for="jiv-query">Buscar pantallas, módulos o departamentos</label><input type="search" id="jiv-query" placeholder="Ej. aprobaciones, clientes, seguridad" autocomplete="off"><p id="jiv-search-count" aria-live="polite"></p><div id="jiv-results"></div></dialog>'''
 css=''.join(f'<link rel="stylesheet" href="css/{n}">' for n in ['suite.css','administracion.css','colaboradores.css','legal.css','finanzas.css','comercial.css','atencion.css','marketing.css','direccion.css','rrhh.css','oficinas.css','informatica.css','seguridad.css','navegacion.css','intro.css'])
 index='<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><title>JiVitola Suite V20</title>'+css+'</head><body><div id="jiv-intro-overlay" role="dialog" aria-modal="true" aria-label="Bienvenida Vitola Global" hidden>'+intro_markup+'</div><main id="jiv-view">'+home+'</main>'+nav+'<noscript>Active JavaScript para abrir las pantallas modulares y utilizar el buscador.</noscript><script src="js/intro.js?v=20"></script><script src="datos/catalogo.js?v=20"></script><script src="js/menu.js?v=20"></script></body></html>'
 (dest/'index.html').write_text(index);(dest/'datos/catalogo.js').write_text('window.JiVitolaCatalogo='+js({'routes':manifest,'areas':AREAS,'admin':admin_routes})+';');(dest/'api/resumen.json').write_text(json.dumps(summary,ensure_ascii=False));(dest/'api/catalogo.json').write_text(json.dumps(catalog,ensure_ascii=False));(dest/'version.json').write_text(json.dumps({'version':'V20','pantallas':400,'modo':'demo'}));stats.update(routes=400,links=len(all_links),initial_bytes=len(index.encode()),admin_bytes=sum(f.stat().st_size for f in (dest/'datos/admin').glob('*.js')),admin_crm_bytes=(dest/'datos/admin/crm.js').stat().st_size,fragment_files=len(fragment_sizes),fragment_refs=fragment_refs,max_view_bytes=max(f.stat().st_size for f in (dest/'vistas').glob('*.js')));print(stats,flush=True);return stats
