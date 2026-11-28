from lxml import html, etree
import json,re

AREAS={'direccion':'Dirección general','administracion':'Administración','comercial':'Comercial y ventas','marketing':'Marketing y publicidad','atencion':'Atención al cliente','colaboradores':'Captación y gestión de colaboradores','legal':'Legal','finanzas':'Finanzas y facturación','rrhh':'Recursos humanos','oficinas':'Gestión y control de oficinas','informatica':'Informática y desarrollo','seguridad':'Seguridad y control interno'}
PREFIX=dict(zip(['dir','adm','com','mkt','atc','par','leg','fin','rrh','ofi','it','sec'],AREAS))
def area(id):return id if id in AREAS or id=='inicio' else PREFIX[id.split('-')[0]]
def cls(name):return 'contains(concat(" ",normalize-space(@class)," ")," '+name+' ")'
def encode(v):return json.dumps(v,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c').replace('\u2028','\\u2028').replace('\u2029','\\u2029')
def preparar_navegacion(markup):
    doc=html.document_fromstring(markup);body=doc.find('body');pages=body.xpath('./*['+cls('page')+']');assert len(pages)==400
    metadata={};store={};assets={};asset_ids={}
    for p in pages:
        id=p.get('id');a=area(id);p.set('data-area',a);p.set('data-release','V17');h=p.xpath('.//h1');title=' '.join(h[0].text_content().split()) if h else AREAS.get(a,'Inicio');metadata[id]=[a,title]
        for el in p.xpath('.//*['+cls('demo')+']'):
            if re.fullmatch(r'\s*DEMO\s*·\s*V\d+\s*',el.text or ''):el.text='DEMO · V17'
        for el in p.xpath('.//header['+cls('topbar')+']'):
            b=etree.SubElement(el,'span',{'class':'jiv-release'});b.text='DEMO · V17'
        for e in p.xpath('.//*['+cls('drawer-links')+']'):
            for dest in ['informatica','seguridad']:
                if not e.xpath('.//a[@href=$url]',url='#'+dest):
                    l=etree.SubElement(e,'a',href='#'+dest);l.text=AREAS[dest]
        for e in p.xpath('.//img[@src]'):
            src=e.get('src');key=asset_ids.get(src)
            if key is None:key=str(len(assets));assets[key]=src;asset_ids[src]=key
            e.set('data-jiv-img',key);e.attrib.pop('src');e.set('decoding','async')
        for e in p.xpath('.//*['+cls('bottom')+' or '+cls('bottom-nav')+']'):
            e.set('aria-hidden','true');e.set('inert','')
        store[id]=html.tostring(p,encoding='unicode',method='html');body.remove(p)
    # Put the active view before admin's script and mount it before that script runs.
    holder=etree.Element('main',id='jiv-view');holder.set('aria-label','Contenido de JiVitola');body.insert(0,holder)
    nav=html.fragment_fromstring('''<nav id="jiv-navigation" aria-label="Navegación principal de JiVitola"><a id="jiv-home" href="#inicio"><span aria-hidden="true">⌂</span>Inicio</a><details id="jiv-dept-menu"><summary><span aria-hidden="true">▦</span>Departamentos</summary><div class="jiv-menu" id="jiv-departments"></div></details><a id="jiv-area" href="#inicio"><span aria-hidden="true">↶</span><b id="jiv-area-label">Mi área</b></a><details id="jiv-view-menu"><summary><span aria-hidden="true">☰</span>Vistas</summary><div class="jiv-menu" id="jiv-views"></div></details></nav>''');body.insert(1,nav)
    no=html.fragment_fromstring('<noscript><p>JiVitola V17 requiere JavaScript para la navegación optimizada. Actívalo en el navegador para acceder a las 400 pantallas.</p></noscript>');body.insert(2,no)
    for i,(id,val) in enumerate([('jiv-routes',metadata),('jiv-assets',assets),('jiv-content',store),('jiv-areas',AREAS)],3):
        e=etree.Element('script',id=id,type='application/json');e.text=encode(val);body.insert(i,e)
    # Script must load after route data but before the admin data handler.
    menu=body.xpath('./script[@src="/js/menu.js"]|./script[not(@src) and not(@type) and contains(text(),"drawer-links a")]')
    assert len(menu)==1
    node=menu[0];body.remove(node);body.insert(7,node)
    return '<!doctype html>'+html.tostring(doc,encoding='unicode',method='html')
