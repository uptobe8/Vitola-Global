from pathlib import Path
import sqlite3,os
from contextlib import contextmanager,closing
ROOT=Path(__file__).resolve().parents[1]
@contextmanager
def conectar():
    url=os.getenv('JIVITOLA_DATABASE_URL')
    if url:
        import psycopg
        with psycopg.connect(url) as conn:
            conn.execute('SET TRANSACTION READ ONLY')
            yield conn
    else:
        db=Path(os.getenv('JIVITOLA_DB',str(ROOT/'base_datos/JiVitola.sqlite3'))).resolve()
        with closing(sqlite3.connect(db.as_uri()+'?mode=ro',uri=True)) as conn:
            conn.execute('PRAGMA foreign_keys=ON');yield conn

MESES=('Enero','Febrero','Marzo','Abril','Mayo','Junio','Julio','Agosto','Septiembre','Octubre','Noviembre','Diciembre')
def mes_anterior(mes):
    y,m=map(int,mes.split('-'));return f'{y-1 if m==1 else y:04}-{12 if m==1 else m-1:02}'

def calcular(conn):
    def q(sql,*args):
        if os.getenv('JIVITOLA_DATABASE_URL'):sql=sql.replace('?','%s')
        return conn.execute(sql,args).fetchall()
    def v(sql,*args):return q(sql,*args)[0][0] or 0
    fecha=v("SELECT valor FROM ajustes WHERE clave='fecha_demo'"); mes=fecha[:7]; periodo=MESES[int(mes[5:])-1]+' '+mes[:4]
    def cuenta(t,where='1=1',*args):return v(f'SELECT count(*) FROM {t} WHERE {where}',*args)
    def sumas(t,col,where='1=1',*args):return v(f'SELECT coalesce(sum({col}),0) FROM {t} WHERE {where}',*args)
    def mensual(t,col='fecha',extra='1=1'):return cuenta(t,f'substr({col},1,7)=? AND {extra}',mes)
    def mes_suma(t,col,extra='1=1'):return sumas(t,col,f'substr(fecha,1,7)=? AND {extra}',mes)
    def pct(a,b):return a*100/b if b else 0
    def num(a):return f'{a:,.0f}'.replace(',','.')
    def dec(a,n=1):return f'{a:,.{n}f}'.replace(',','_').replace('.',',').replace('_','.')
    def euro(a):return dec(a/100,2)+' €'
    def pc(a,n=1):return dec(a,n)+' %'
    def ratio(a,b):return pc(pct(a,b))
    total_leads=mensual('leads'); clientes=mensual('clientes','fecha_alta'); activos=cuenta('clientes',"estado='activo'"); pedidos=mensual('pedidos'); fact=mes_suma('facturas','total_cent'); cobros=mes_suma('pagos','importe_cent',"estado='confirmado'"); devol=mes_suma('reembolsos','importe_cent',"estado='confirmado'"); liq=mes_suma('liquidaciones','importe_cent',"estado='pagada'"); gastos=mes_suma('gastos','importe_cent'); ingresos=cobros-devol; saldo=ingresos-liq; rent=pct(saldo-gastos,ingresos);conv=pct(clientes,total_leads)
    prev=mes_anterior(mes)
    prev_ing=sumas('pagos','importe_cent',"substr(fecha,1,7)=? AND estado='confirmado'",prev)-sumas('reembolsos','importe_cent',"substr(fecha,1,7)=? AND estado='confirmado'",prev)
    delta=pct(ingresos-prev_ing,prev_ing); preclientes=cuenta('clientes','substr(fecha_alta,1,7)=?',prev)
    note='Muestra · '+periodo
    series=q("SELECT substr(fecha,1,7),sum(importe_cent) FROM pagos WHERE estado='confirmado' GROUP BY substr(fecha,1,7) ORDER BY 1")
    months={f'{i:02}':name[:3] for i,name in enumerate(MESES,1)}
    revenue=[];margins=[]
    for mo,a in series:
        ref=sumas('reembolsos','importe_cent',"substr(fecha,1,7)=? AND estado='confirmado'",mo);p=sumas('liquidaciones','importe_cent',"substr(fecha,1,7)=? AND estado='pagada'",mo);g=sumas('gastos','importe_cent','substr(fecha,1,7)=?',mo);revenue.append((months.get(mo[-2:],mo),a-ref));margins.append((months.get(mo[-2:],mo),pct(a-ref-p-g,a-ref)))
    dist=q("SELECT pr.nombre,sum(pa.importe_cent)-coalesce(sum((SELECT sum(r.importe_cent) FROM reembolsos r WHERE r.pago_id=pa.id AND r.estado='confirmado')),0) FROM pagos pa JOIN facturas f ON f.id=pa.factura_id JOIN pedidos pe ON pe.id=f.pedido_id JOIN productos pr ON pr.id=pe.producto_id WHERE substr(pa.fecha,1,7)=? AND pa.estado='confirmado' GROUP BY pr.nombre ORDER BY 2 DESC",mes)
    factdist=q("SELECT pr.nombre,sum(f.total_cent) FROM facturas f JOIN pedidos pe ON pe.id=f.pedido_id JOIN productos pr ON pr.id=pe.producto_id WHERE substr(f.fecha,1,7)=? GROUP BY pr.nombre ORDER BY 2 DESC",mes)
    factura_series=[(months.get(mo[-2:],mo),a) for mo,a in q("SELECT substr(fecha,1,7),sum(total_cent) FROM facturas GROUP BY 1 ORDER BY 1")]
    qtr=(int(mes[5:])-1)//3+1;inicio_trimestre=f'{mes[:4]}-{(qtr-1)*3+1:02}';obj=q('SELECT meta_cent FROM objetivos WHERE id=?',f'OBJ-{mes[:4]}Q{qtr}');objetivo=obj[0][0] if obj else 0;q4=sumas('pagos','importe_cent',"substr(fecha,1,7)>=? AND fecha<=? AND estado='confirmado'",inicio_trimestre,fecha)-sumas('reembolsos','importe_cent',"substr(fecha,1,7)>=? AND fecha<=? AND estado='confirmado'",inicio_trimestre,fecha)
    exped=cuenta('expedientes',"estado<>'cerrado'"); docs=mensual('documentos','fecha',"estado='validado'");citas=cuenta('citas',"departamento_id='administracion' AND substr(fecha_hora,1,10)=?",fecha);pendcorreo=cuenta('correos',"estado='pendiente'")
    llamadas=mensual('llamadas');atendidas=mensual('llamadas','fecha',"estado='atendida'");cv=mensual('conversaciones');cv_resp=mensual('conversaciones','fecha','respondido=1');rec=mensual('oportunidades','fecha','recuperado=1');op=cuenta('oportunidades',"estado='activa'");rf=mensual('referidos');rf_win=mensual('referidos','fecha',"estado='convertido'");leads_dia=cuenta('leads','fecha=?',fecha)
    pipeline=[(t,cuenta('leads','substr(fecha,1,7)=? AND estado=?',mes,k)) for k,t in [('nuevo','Leads nuevos'),('contacto','En contacto'),('negociacion','En negociación'),('propuesta','Propuesta enviada'),('convertido','Convertidos')]]
    gasto_ads=mes_suma('marketing_diario','gasto_cent');visitas=mes_suma('marketing_diario','visitas');cpl=gasto_ads/total_leads if total_leads else 0;roas=ingresos/gasto_ads if gasto_ads else 0;camp=cuenta('campanas',"estado='activa'");camp_all=cuenta('campanas');webconv=pct(clientes,visitas)
    tic=cuenta('tickets',"estado<>'resuelto'");res_hoy=cuenta('tickets','resuelto_fecha=?',fecha);resp=v('SELECT avg(respuesta_min) FROM tickets WHERE substr(fecha,1,7)=?',mes);csat=v('SELECT avg(satisfaccion) FROM tickets WHERE satisfaccion IS NOT NULL AND substr(fecha,1,7)=?',mes)*20;ticmes=mensual('tickets');sla=pct(mensual('tickets','fecha','respuesta_min<=30'),ticmes);fcr=pct(mensual('tickets','fecha','primer_contacto=1'),ticmes)
    partners=cuenta('colaboradores',"estado='activo'");partners_new=mensual('colaboradores','fecha_alta');pending=cuenta('acreditaciones',"estado='pendiente'");bids=cuenta('pujas',"estado='abierta'");ranking=v("SELECT avg(puntuacion) FROM colaboradores WHERE estado='activo'")/10;partner_total=cuenta('colaboradores');pneg=cuenta('colaboradores',"estado='negociacion'");pvalid=cuenta('colaboradores',"estado='validacion'");pcountries=v('SELECT count(DISTINCT pais_id) FROM colaboradores')
    legalopen=cuenta('estudios_legales',"estado='en curso'");legalinf=mensual('informes_legales');eligible=cuenta('estudios_legales',"tipo='elegibilidad' AND estado='en curso'");risks=cuenta('estudios_legales',"riesgo='alto' AND estado='en curso'")
    cand=cuenta('candidatos',"estado='activo'");puestos=cuenta('puestos',"estado='abierto'");entrev=cuenta('entrevistas',"estado='programada'");evals=cuenta('evaluaciones',"estado='completada'");equipos=v('SELECT count(DISTINCT oficina_id) FROM trabajadores');ofis=cuenta('oficinas');comerciales=cuenta('trabajadores',"puesto='Comercial'");presentes=cuenta('asistencias',"fecha=? AND estado='presente'",fecha);asis=cuenta('asistencias','fecha=?',fecha);retrasos=cuenta('asistencias',"fecha=? AND estado='retraso'",fecha);aus=cuenta('asistencias',"fecha=? AND estado='ausente'",fecha);fraudes=cuenta('alertas',"departamento_id='oficinas' AND estado='abierta'");asisp=pct(presentes,asis)
    data={};
    def k(sl,values):
        for i,x in enumerate(values):
            value,n=x if isinstance(x,tuple) else (x,note);data[f'{sl}.kpi.{i}.value']=value;data[f'{sl}.kpi.{i}.note']=n
    home=[(euro(ingresos),('↑ ' if delta>=0 else '↓ ')+pc(delta)+' vs. mes anterior'),(num(clientes),pc(pct(clientes-preclientes,preclientes))+' vs. mes anterior'),pc(conv),pc(rent)]
    k('inicio',home);k('direccion',[home[0],home[3],home[2],home[1],(pc(delta),'Variación mensual')]);k('administracion',[num(activos),num(exped),num(citas),num(pendcorreo),num(docs)]);k('comercial',[num(leads_dia),num(llamadas),pc(conv),num(rec),num(op)]);k('marketing',[num(camp),euro(cpl),pc(webconv,2),euro(gasto_ads),dec(roas,2)+' x']);k('atencion',[num(tic),num(res_hoy),dec(resp,0)+' min',num(exped),num(atendidas)]);k('colaboradores',[num(partners),num(partners_new),num(pending),num(bids),dec(ranking)+' / 10']);k('legal',[num(legalopen),num(legalinf),num(cuenta('documentos',"estado='validado'")),num(eligible),num(risks)]);k('finanzas',[euro(fact),euro(cobros),euro(devol),euro(liq),euro(saldo)]);k('rrhh',[num(cand),num(puestos),num(entrev),num(evals),num(equipos)]);k('oficinas',[num(ofis),num(comerciales),pc(asisp),num(fraudes),pc(rent)])
    # Label corrections: metrics without historical records are never represented as measured changes.
    
    for sl,idx in [('inicio',3),('direccion',1),('oficinas',4),('finanzas',3),('finanzas',4)]:
        data[f'{sl}.kpi.{idx}.value']='Pendiente';data[f'{sl}.kpi.{idx}.note']='Moneda de costes no confirmada'
    data['direccion.kpi.4.label']='Variación mensual';data['atencion.kpi.4.label']='Llamadas atendidas';data['oficinas.kpi.4.label']='Margen global de muestra';data['oficinas.kpi.0.label']='Oficinas registradas';data['oficinas.kpi.1.label']='Comerciales registrados';data['rrhh.kpi.4.label']='Oficinas con equipos';data['colaboradores.kpi.1.label']='Altas del mes';data['legal.kpi.1.label']='Informes del mes';data['marketing.kpi.4.label']='ROAS de muestra'
    k('marketing',[ (num(camp),'Estado local · demo'),(euro(sumas('marketing_presupuestos','importe_cent')), 'EUR mensual · '+periodo.lower()),(num(cuenta('landings')), '24 conjuntos · A/B/C'),(euro(gasto_ads),'EUR asignado · demo'),(num(cuenta('marketing_conjuntos')),'Grupos homogéneos · demo') ])
    return locals()
