from app.render import renderizar
from app.datos import ROOT
out=ROOT/'JiVitola_Suite_V17.html';out.write_text(renderizar(offline=True),encoding='utf-8');print('Vista sin conexión generada:',out)
