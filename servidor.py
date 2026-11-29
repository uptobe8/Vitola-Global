from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlsplit
import json,mimetypes,os,webbrowser,threading,argparse
from app.datos import ROOT,conectar
from app.render import resumen
from app.modular import build
class Servidor(BaseHTTPRequestHandler):
    def do_GET(self):
        path=urlsplit(self.path).path
        try:
            if path in ('/','/index.html'):
                return self.send(200,'text/html; charset=utf-8',(ROOT/'web/index.html').read_bytes())
            if path=='/api/resumen':
                with conectar() as c:return self.send(200,'application/json; charset=utf-8',json.dumps(resumen(c),ensure_ascii=False).encode())
            if path=='/api/catalogo':
                with conectar() as c:
                    datos=[{'id':a,'departamento':b,'funcion':d} for a,b,d in c.execute('SELECT f.id,d.nombre,f.nombre FROM funciones f JOIN departamentos d ON d.id=f.departamento_id ORDER BY d.orden,f.orden').fetchall()]
                return self.send(200,'application/json; charset=utf-8',json.dumps(datos,ensure_ascii=False).encode())
            if path.startswith(('/assets/','/css/','/js/','/vistas/','/datos/','/fragmentos/')) or path in ('/api/resumen.json','/api/catalogo.json','/version.json'):
                public=(ROOT/'web').resolve();f=(public/path.lstrip('/')).resolve()
                if public in f.parents and f.is_file():return self.send(200,mimetypes.guess_type(f)[0] or 'application/octet-stream',f.read_bytes())
            return self.send(404,'text/plain; charset=utf-8',b'Recurso no disponible')
        except Exception as err:
            print(type(err).__name__,str(err));return self.send(500,'text/plain; charset=utf-8','No se ha podido leer la base de datos de demostración.'.encode())
    def send(self,status,mime,data):
        self.send_response(status);self.send_header('Content-Type',mime);self.send_header('Content-Length',str(len(data)));self.send_header('Cache-Control','no-store');self.send_header('X-Content-Type-Options','nosniff');self.send_header('Content-Security-Policy',"default-src 'none'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; script-src 'self' 'sha256-uhG0c28YOewyBRPB1/DlsOXdLcNbhJjaVC2y+G1/0B8='; frame-src 'self'; base-uri 'none'; form-action 'none'; connect-src 'self'");self.end_headers();self.wfile.write(data)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--port',type=int,default=8765);p.add_argument('--sin-navegador',action='store_true');args=p.parse_args();
    if not (ROOT/'web/index.html').exists():build()
    server=ThreadingHTTPServer(('127.0.0.1',args.port),Servidor);url=f'http://127.0.0.1:{args.port}/';print('JiVitola V19 · DEMO local · '+url,flush=True)
    if not args.sin_navegador:threading.Timer(.6,lambda:webbrowser.open(url)).start()
    try:server.serve_forever()
    except KeyboardInterrupt:pass
    finally:server.server_close()
