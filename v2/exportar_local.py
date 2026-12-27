from pathlib import Path
import base64,json,re,mimetypes
ROOT=Path(__file__).resolve().parent

def exportar(web=None,dest=None):
    web=Path(web or ROOT/'web');dest=Path(dest or ROOT/'ABRIR_LOCAL.html')
    assets={f.name:'data:'+mimetypes.guess_type(f.name)[0]+';base64,'+base64.b64encode(f.read_bytes()).decode('ascii') for f in (web/'assets').iterdir() if f.is_file()}
    pattern=re.compile(r'(?:\.\./|/)?assets/([a-zA-Z0-9_.-]+)')
    def embed_assets(s):return pattern.sub(lambda m:assets.get(m[1],m[0]),s)
    def safe_script(s):return re.sub(r'</script',r'<\\/script',s,flags=re.I)
    main=(web/'index.html').read_text(encoding='utf-8')
    main=embed_assets(main)
    main=re.sub(r'<link rel="stylesheet" href="(css/[^"\n]+)">',lambda m:'<style>'+embed_assets((web/m[1]).read_text(encoding='utf-8'))+'</style>',main)
    lazy={str(f.relative_to(web)).replace('\\','/'):embed_assets(f.read_text(encoding='utf-8')) for f in sorted(web.rglob('*.js')) if f.relative_to(web).parts[0] in ('vistas','fragmentos') or f.relative_to(web).parts[:2]==('datos','admin') or f.relative_to(web).as_posix() in ('js/administracion.js',)}
    assert sum(k.startswith('vistas/') for k in lazy)==400 and sum(k.startswith('fragmentos/') for k in lazy)==1309
    resource=json.dumps(lazy,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c').replace('\u2028','\\u2028').replace('\u2029','\\u2029')
    boot='<script type="application/json" id="jiv-local-resources">'+resource+'</script><script>window.JiVitolaLocalRun=(()=>{const el=document.getElementById("jiv-local-resources"),data=JSON.parse(el.textContent);el.remove();return path=>{if(!Object.prototype.hasOwnProperty.call(data,path))throw Error("Recurso local no disponible: "+path);const s=document.createElement("script");s.textContent=data[path];document.head.append(s);s.remove()}})();</script>'
    menu=(web/'js/menu.js').read_text(encoding='utf-8')
    menu,n=re.subn(r'function script\(src\)\{[^\n]*\}', 'function script(src){return Promise.resolve().then(()=>window.JiVitolaLocalRun(src))}',menu,count=1);assert n==1
    intro=(web/'js/intro.js').read_text(encoding='utf-8')
    catalog=(web/'datos/catalogo.js').read_text(encoding='utf-8')
    for path,content in [('js/intro.js?v=20','<script>'+safe_script(intro)+'</script>'+boot),('datos/catalogo.js?v=20','<script>'+safe_script(catalog)+'</script>'),('js/menu.js?v=20','<script>'+safe_script(menu)+'</script>')]:
        old='<script src="'+path+'"></script>';assert main.count(old)==1;main=main.replace(old,content)
    assert not re.search(r'<(?:script|link)\b[^>]*(?:src|href)="(?:js|css|datos)/',main)
    dest.write_text(main,encoding='utf-8');print(f'Entrada local generada: {dest.name}, {dest.stat().st_size:,} bytes; {len(lazy)} recursos diferidos.')
    return dest
if __name__=='__main__':exportar()
