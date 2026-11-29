from pathlib import Path
import re,mimetypes,base64,json
from .datos import conectar,calcular,ROOT
from .paneles import rellenar,e
from .administracion import pantallas,datos_admin
from .colaboradores import pantallas_colaboradores
from .legal import pantallas_legal
from .finanzas import pantallas_finanzas
from .comercial import pantallas_comercial
from .atencion import pantallas_atencion
from .marketing import pantallas_marketing
from .direccion import pantallas_direccion
from .rrhh import pantallas_rrhh
from .oficinas import pantallas_oficinas
from .informatica import pantallas_informatica,home_informatica
from .seguridad import pantallas_seguridad,home_seguridad
SLUGS=['direccion','administracion','comercial','marketing','atencion','colaboradores','legal','finanzas','rrhh','oficinas','inicio']
def renderizar(conn=None,offline=False):
    if conn is None:
        with conectar() as c:return renderizar(c,offline)
    context=calcular(conn); data=rellenar(context)
    def replace(m):
        key=m[1]
        if key not in data:raise KeyError('No hay dato: '+key)
        val=data[key]
        return str(val) if '.panel.' in key or key=='inicio.automatizaciones' else e(val)
    pages=''.join(re.sub(r'\{\{([^{}]+)\}\}',replace,(ROOT/'templates'/f'{s}.html').read_text()) for s in SLUGS)
    pages=home_seguridad(conn)+pantallas_seguridad(conn)+home_informatica(conn)+pantallas_informatica(conn)+pantallas_oficinas(conn)+pantallas_rrhh(conn)+pantallas_direccion(conn)+pantallas_marketing(conn)+pantallas_atencion(conn)+pantallas_comercial(conn)+pantallas_finanzas(conn)+pantallas_legal(conn)+pantallas_colaboradores(conn)+pantallas(conn)+pages
    out=(ROOT/'templates/layout.html').read_text().replace('{{PAGES}}',pages)
    if offline:
        out=out.replace('<link rel="stylesheet" href="/css/seguridad.css">','<style>'+(ROOT/'public/css/seguridad.css').read_text()+'</style>')
        out=out.replace('<link rel="stylesheet" href="/css/informatica.css">','<style>'+(ROOT/'public/css/informatica.css').read_text()+'</style>')
        out=out.replace('<link rel="stylesheet" href="/css/oficinas.css">','<style>'+(ROOT/'public/css/oficinas.css').read_text()+'</style>')
        out=out.replace('<link rel="stylesheet" href="/css/rrhh.css">','<style>'+(ROOT/'public/css/rrhh.css').read_text()+'</style>')
        out=out.replace('<link rel="stylesheet" href="/css/direccion.css">','<style>'+(ROOT/'public/css/direccion.css').read_text()+'</style>')
        out=out.replace('<link rel="stylesheet" href="/css/marketing.css">','<style>'+(ROOT/'public/css/marketing.css').read_text()+'</style>')
        out=out.replace('<link rel="stylesheet" href="/css/atencion.css">','<style>'+(ROOT/'public/css/atencion.css').read_text()+'</style>')
        out=out.replace('<link rel="stylesheet" href="/css/comercial.css">','<style>'+(ROOT/'public/css/comercial.css').read_text()+'</style>')
        css=(ROOT/'public/css/suite.css').read_text();out=out.replace('<link rel="stylesheet" href="/css/finanzas.css">','<style>'+(ROOT/'public/css/finanzas.css').read_text()+'</style>');out=out.replace('<link rel="stylesheet" href="/css/legal.css">','<style>'+(ROOT/'public/css/legal.css').read_text()+'</style>');out=out.replace('<link rel="stylesheet" href="/css/colaboradores.css">','<style>'+(ROOT/'public/css/colaboradores.css').read_text()+'</style>');js=(ROOT/'public/js/menu.js').read_text()
        out=out.replace('<link rel="stylesheet" href="/css/administracion.css">','<style>'+(ROOT/'public/css/administracion.css').read_text()+'</style>').replace('<script src="/js/administracion.js"></script>','<script>'+(ROOT/'public/js/administracion.js').read_text()+'</script>')
        out=out.replace('<link rel="stylesheet" href="/css/suite.css">','<style>'+css+'</style>').replace('<script src="/js/menu.js"></script>','<script>'+js+'</script>')
        def image(m):
            p=ROOT/'public/assets'/m[1];mime=mimetypes.guess_type(p)[0];return 'data:'+mime+';base64,'+base64.b64encode(p.read_bytes()).decode()
        out=re.sub(r'/assets/([a-f0-9]+\.(?:webp|png|jpeg))',image,out)
        out=out.replace('JiVitola Suite V17</title>','JiVitola Suite V17 · vista sin conexión</title>')
    return out

def resumen(conn):
    ctx=calcular(conn);d=rellenar(ctx);cuenta=ctx['cuenta']
    for sl,values in [('informatica',[('Funciones',6),('Automatizaciones',cuenta('automatizaciones')),('Tareas de desarrollo',cuenta('it_tareas_demo')),('Publicaciones reales',0)]),('seguridad',[('Funciones',9),('Usuarios demo',cuenta('usuarios')),('Detectores',cuenta('sec_detectores_demo')),('Protección real','No activa')])]:
        for i,(label,val) in enumerate(values):
            d[f'{sl}.kpi.{i}.value']=val;d[f'{sl}.kpi.{i}.note']='Demostración';d[f'{sl}.kpi.{i}.label']=label
    def indicators(sl):
        return [{'id':k,'valor':d[k],'nota':d[k.replace('.value','.note')], 'nombre':d.get(k.replace('.value','.label'),k)} for k in d if k.startswith(sl+'.kpi.') and k.endswith('.value')]
    return {'modo':'Datos ficticios de demostración','version':'V19','fecha':ctx['fecha'],'home':{'id':'inicio','indicadores':indicators('inicio')},'departamentos':[{'id':s,'indicadores':indicators(s)} for s, in conn.execute('SELECT id FROM departamentos ORDER BY orden')]}
