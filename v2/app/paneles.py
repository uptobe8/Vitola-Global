from html import escape

def e(x):return escape(str(x),quote=True)
ICON='<svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M3 3v18h18 M7 17v-5 M12 17V8 M17 17V4"/></svg>'
CHECK='<svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 12l5 5L20 6"/></svg>'
def rows(items):
    return '<div class="rows">'+''.join('<div class="data-row">'+ICON+'<span>'+e(x[0])+'</span><b>'+e(x[1])+'</b>'+('<small>'+e(x[2])+'</small>' if len(x)>2 else '')+'</div>' for x in items)+'</div>'
def checks(items):
    return '<div class="rows">'+''.join('<div class="check-row"><span class="tick'+(' empty' if not done else '')+'">'+CHECK+'</span>'+e(title)+'</div>' for title,done in items)+'</div>'
def bar(series):
    maximum=max([abs(float(v)) for _,v in series]+[1]);return '<div class="bars">'+''.join('<div class="barcol"><i style="height:'+f'{max(1,abs(float(v))/maximum*100):.2f}'+'%"></i><span>'+e(label)+'</span></div>' for label,v in series)+'</div>'
def donut(center,items):
    colors=['#c6ef19','#68b87a','#087139','#07522d','#a9bb95','#deebad']; total=sum(float(n) for _,n in items);pos=0;pieces=[];legend=[]
    for i,(label,value) in enumerate(items):
        val=float(value)/total*100 if total else 0;clr=colors[i%len(colors)];pieces.append(f'{clr} {pos:.4f}% {pos+val:.4f}%');pos+=val
        legend.append('<div><i style="background:'+clr+'"></i><span>'+e(label)+'</span><b>'+e(f'{val:.1f}'.replace('.',',')+' %')+'</b></div>')
    grad='conic-gradient('+','.join(pieces)+')' if total else '#d8dfd2';return '<div class="donut-wrap"><div class="donut" style="background:'+grad+'"><span>'+e(center)+'</span></div><div class="legend">'+''.join(legend)+'</div></div>'
def progress(items):
    return '<div class="progress-list">'+''.join('<div><span>'+e(label)+'</span><b>'+e(val)+'</b><div class="track"><i style="width:'+f'{max(0,min(100,float(pct))):.2f}'+'%"></i></div></div>' for label,val,pct in items)+'</div>'
def split(a,b):return '<div class="split">'+a+b+'</div>'
def chart(series,center,dist,title='Evolución mensual'):return split('<div><h4>'+e(title)+'</h4>'+bar(series)+'</div>','<div><h4>Distribución</h4>'+donut(center,dist)+'</div>')
def big(v,note,series):return '<strong class="big">'+e(v)+'</strong><em class="positive">'+e(note)+'</em>'+bar(series)
def viewall(label):return '<div class="viewall">'+e(label)+' →</div>'
def plain_header(label):return '<h3>'+ICON+e(label)+'</h3>'

def rellenar(c):
    # Values are calculated from the database on every server request.
    q=c['q'];v=c['v'];count=c['cuenta'];sumas=c['sumas'];monthly=c['mensual'];money=c['euro'];num=c['num'];dec=c['dec'];pc=c['pc'];pct=c['pct'];ratio=c['ratio'];month=c['mes'];day=c['fecha'];note=c['note'];period=c['periodo'];d=c['data']
    def put(sl,i,content):d[f'{sl}.panel.{i}']=content
    def stats(items):return rows([(name,num(val)) for name,val in items])
    def group(table,col,where='1=1',*args):return q(f'SELECT {col},count(*) FROM {table} WHERE {where} GROUP BY {col} ORDER BY {col}',*args)
    def monthly_series(table,col='fecha',where='1=1'):
        return [(c['months'].get(m[-2:],m),n) for m,n in q(f'SELECT substr({col},1,7),count(*) FROM {table} WHERE {where} GROUP BY 1 ORDER BY 1')]
    def formatdate(x):return str(x)[8:10]+'/'+str(x)[5:7]+'/'+str(x)[:4]+(' '+str(x)[11:16] if len(str(x))>10 else '')
    def recent(table,cols,where='1=1',order='fecha',limit=3,*args):return q(f'SELECT {cols} FROM {table} WHERE {where} ORDER BY {order} DESC LIMIT {limit}',*args)
    # Home
    put('inicio',1,big(money(c['ingresos']),pc(c['delta'])+' vs. mes anterior',c['revenue']))
    put('inicio',2,donut(money(c['ingresos']),c['dist']))
    goal=pct(c['q4'],c['objetivo']);put('inicio',3,'<div class="goal"><strong>'+e(pc(goal,0))+'</strong><span>Objetivo<br><b>'+e(money(c['objetivo']))+'</b></span></div><div class="track"><i style="width:'+str(min(100,max(0,goal)))+'%"></i></div>')
    put('inicio',4,rows([(a,formatdate(b)[11:]) for a,b in recent('actividad','descripcion,fecha_hora',limit=4,order='fecha_hora')]))
    tasks=q('SELECT titulo,estado FROM tareas WHERE fecha=? ORDER BY id',day);d['inicio.tareas_titulo']='Tareas de hoy ('+num(len(tasks))+')';put('inicio',5,checks([(a,b=='completada') for a,b in tasks[:4]])+viewall('Ver todas'))
    put('inicio',6,'<div class="month">‹ <b>'+e(period)+'</b> ›</div>'+rows([(b[11:16],a) for a,b in q("SELECT titulo,fecha_hora FROM citas WHERE departamento_id='direccion' AND substr(fecha_hora,1,10)=? ORDER BY fecha_hora",day)]))
    d['inicio.automatizaciones']=num(count('automatizaciones'))+' automatizaciones<br>previstas en el proyecto'
    # Dirección
    put('direccion',0,chart(c['revenue'],money(c['ingresos']),c['dist'],'Evolución de ingresos'))
    put('direccion',1,rows([(a,formatdate(b)) for a,b in q("SELECT titulo,fecha FROM informes WHERE departamento_id='direccion' ORDER BY id")]))
    put('direccion',3,rows([(n,num(vv),label) for n,vv,label in [('Administración',c['exped'],'Expedientes abiertos'),('Comercial y ventas',c['clientes'],'Altas del mes'),('Marketing y publicidad',c['camp'],'Campañas activas'),('Finanzas y facturación',c['pedidos'],'Pedidos del mes'),('Recursos humanos',c['puestos'],'Ofertas abiertas')]]))
    approvals=q("SELECT titulo,estado FROM aprobaciones WHERE estado='pendiente' ORDER BY id");put('direccion',4,rows([(a,'✓  ×') for a,b in approvals[:3]])+viewall('Ver todas las solicitudes'))
    put('direccion',5,checks([('Ingresos: '+money(c['ingresos']),True),('Rentabilidad: pendiente de moneda de costes',False),('Variación mensual: '+pc(c['delta']),True),('Conversión comercial: '+pc(c['conv']),True),(str(len(approvals))+' decisiones pendientes de aprobación',False)])+'<hr>'+plain_header('Agenda y tareas ejecutivas')+rows([(a,b[11:16]) for a,b in q("SELECT titulo,fecha_hora FROM citas WHERE departamento_id='direccion' ORDER BY fecha_hora LIMIT 2")]))
    # Administración
    put('administracion',0,chart(monthly_series('clientes','fecha_alta'),num(count('clientes')),[(a.title(),b) for a,b in group('clientes','estado')],'Altas de clientes'))
    put('administracion',1,rows([(a,formatdate(b)) for a,b in recent('expedientes','id,fecha_actualizacion',order='fecha_actualizacion')]))
    put('administracion',3,rows([(a,b[11:16]) for a,b in q("SELECT titulo,fecha_hora FROM citas WHERE departamento_id='administracion' ORDER BY fecha_hora")])+viewall('Ver agenda completa'))
    put('administracion',4,rows([(a,formatdate(b),s.title()) for a,b,s in recent('correos','asunto,fecha,estado')])+viewall('Ver bandeja de entrada'))
    put('administracion',5,stats([('Clientes activos',c['activos']),('Expedientes abiertos',c['exped']),('Citas programadas',c['citas']),('Correos pendientes',c['pendcorreo']),('Documentos procesados (mes)',c['docs'])]))
    # Comercial
    pipeline=c['pipeline'];maxv=max([x[1] for x in pipeline]+[1]);colors=['#b9ed00','#86cf15','#3f9f2c','#146b35','#074426'];funnel='<div class="funnel">'+''.join('<div style="width:'+f'{max(35,n/maxv*100):.1f}'+'%;background:'+colors[i]+'">'+e(num(n))+'</div>' for i,(t,n) in enumerate(pipeline))+'</div>'
    put('comercial',0,split(stats(pipeline),funnel));put('comercial',1,rows([('Llamadas realizadas',num(c['llamadas'])),('Contactos efectivos',num(c['atendidas'])),('Tasa de contacto',ratio(c['atendidas'],c['llamadas'])),('Citas registradas',num(count('citas')))]))
    cvconv=v("SELECT count(*) FROM conversaciones co JOIN leads l ON l.id=co.lead_id WHERE substr(co.fecha,1,7)=? AND l.estado='convertido'",month)
    put('comercial',2,rows([('Conversaciones totales',num(c['cv'])),('Leads atendidos',num(c['cv_resp'])),('Tasa de respuesta',ratio(c['cv_resp'],c['cv'])),('Conversión por WhatsApp',ratio(cvconv,c['cv']))]))
    put('comercial',3,rows([('Oportunidades activas',num(c['op'])),('Recuperaciones del mes',num(c['rec'])),('Oportunidades registradas (mes)',num(monthly('oportunidades')))]))
    put('comercial',4,checks([(a,b=='aprobada') for a,b in q("SELECT titulo,estado FROM recomendaciones WHERE departamento_id='comercial' ORDER BY id")]))
    put('comercial',5,rows([('Referidos recibidos',num(c['rf'])),('Referidos convertidos',num(c['rf_win'])),('Conversión de referidos',ratio(c['rf_win'],c['rf']))]))
    # Marketing: métricas de demostración sin inferir ROAS ni cohortes.
    put('marketing',0,rows([(n,money(b)+' / mes',state.title()+' · demo') for n,state,b in q('SELECT c.nombre,c.estado,p.importe_cent FROM campanas c JOIN marketing_presupuestos p ON p.campana_id=c.id ORDER BY c.id LIMIT 3')]))
    put('marketing',1,rows([('Conjuntos',num(count('marketing_conjuntos'))),('Variantes A/B/C',num(count('landings'))),('Nuevas sin tráfico',num(count('landings',"id like 'GRP-%'")))]))
    put('marketing',2,checks([(a,b=='aprobada') for a,b in q("SELECT titulo,estado FROM recomendaciones WHERE departamento_id='marketing' ORDER BY id")]))
    put('marketing',3,rows([('Experimentos históricos',num(count('experimentos'))),('Decisión','Sin validar'),('Nuevas variantes','Sin tráfico')]))
    put('marketing',4,rows([('Visitas registradas (mes)',num(c['visitas'])),('Leads registrados (mes)',num(c['total_leads'])),('Nuevos clientes (mes)',num(c['clientes'])),('Cohorte reconciliada','No disponible')]))
    put('marketing',5,donut(money(c['gasto_ads']),q('SELECT ca.canal,sum(md.gasto_cent) FROM marketing_diario md JOIN campanas ca ON ca.id=md.campana_id WHERE substr(md.fecha,1,7)=? GROUP BY ca.canal ORDER BY 2 DESC',month)))
    put('marketing',6,rows([('Campañas totales',num(c['camp_all'])),('Presupuestos mensuales',num(count('marketing_presupuestos'))),('Moneda','EUR · demo'),('Atribución remota','Sin conexión')]))
    # Atención
    put('atencion',0,chart(monthly_series('tickets'),num(count('tickets')),[(a.title(),b) for a,b in group('tickets','estado')],'Evolución de tickets'))
    put('atencion',1,rows([('Clientes activos',num(c['activos'])),('Tickets registrados (mes)',num(c['ticmes'])),('Satisfacción (CSAT)',pc(c['csat']))]))
    lang={'en':'Inglés','pt':'Portugués','fr':'Francés','it':'Italiano','es':'Español'};put('atencion',3,rows([('Español ↔ '+lang.get(a,a),num(b)+' traducciones') for a,b in group('traducciones','idioma_destino','substr(fecha,1,7)=?',month)]))
    expgroups=group('expedientes','estado');etotal=sum(b for _,b in expgroups);put('atencion',4,progress([(a.title(),num(b),pct(b,etotal)) for a,b in expgroups]))
    put('atencion',5,rows([('Respuesta en ≤30 min',pc(c['sla'])),('Resolución en primer contacto',pc(c['fcr'])),('Satisfacción del cliente (CSAT)',pc(c['csat']))]))
    # Colaboradores
    put('colaboradores',0,split(rows([('Total en la red',num(c['partner_total'])),('Colaboraciones activas',num(c['partners'])),('En validación',num(c['pvalid'])),('En negociación',num(c['pneg'])),('Cobertura internacional',num(c['pcountries'])+' países')]),donut(num(c['partner_total']),[(a.title(),b) for a,b in group('colaboradores','estado')])))
    # Legal
    put('legal',0,chart(monthly_series('estudios_legales'),num(count('estudios_legales')),[(a.title(),b) for a,b in group('estudios_legales','estado')],'Evolución de casos'))
    put('legal',1,rows([('Informes generados',num(c['legalinf'])+' este mes'),('Documentos validados',num(count('documentos',"estado='validado'"))+' en total'),('Estudios de elegibilidad',num(c['eligible'])+' en curso')]))
    put('legal',3,rows([('Revisión de documentación',num(count('expedientes',"estado='revision'"))+' expedientes'),('Estudios de elegibilidad',num(c['eligible'])+' en curso'),('Trámites de nacionalidad',num(count('estudios_legales',"tipo='nacionalidad' AND estado='en curso'"))+' en curso')]))
    put('legal',4,rows([(a,b[11:16]) for a,b in q("SELECT titulo,fecha_hora FROM citas WHERE departamento_id='legal' ORDER BY fecha_hora")]))
    # Finanzas
    put('finanzas',0,chart(c['factura_series'],money(c['fact']),c['factdist'],'Evolución de facturación'))
    put('finanzas',1,rows([(a,formatdate(b)[11:]) for a,b in recent('actividad','descripcion,fecha_hora',"departamento_id='finanzas'",'fecha_hora',4)])+viewall('Ver toda la actividad'))
    put('finanzas',3,rows([('Margen operativo','Pendiente de conciliación'),('Importe facturado',money(c['fact'])),('Cobros menos devoluciones (EUR)',money(c['ingresos'])),('Ratio de devoluciones',ratio(c['devol'],c['cobros'])),('Reclamaciones abiertas',num(count('disputas',"estado='abierta'")))]))
    # Personas y oficinas
    put('rrhh',1,rows([('Ofertas abiertas',num(c['puestos'])),('En proceso de selección',num(count('puestos',"estado='seleccion'"))),('Por vencer en 3 días',num(count('puestos',"estado='abierto' AND fecha_cierre>=? AND fecha_cierre<='2026-11-30'",day)))]))
    put('oficinas',0,split('<svg class="office-map" viewBox="0 0 180 130" aria-label="Red ilustrativa de oficinas"><path d="M10 65H170 M90 10V120 M20 20L160 110 M20 110L160 20" stroke="#a9c5a2" stroke-width="1.5" fill="none"/>'+''.join(f'<circle cx="{30+(i%4)*40}" cy="{35+(i//4)*55}" r="6" fill="{ "#5ab72a" if estado=="operativa" else "#e4ba36" }" stroke="white" stroke-width="2"><title>{e(ciudad)}</title></circle>' for i,(ciudad,estado) in enumerate(q('SELECT ciudad,estado FROM oficinas ORDER BY id')[:8]))+'</svg>',stats([('Oficinas registradas',c['ofis']),('Operativas',count('oficinas',"estado='operativa'")),('Con incidencias',count('oficinas',"estado='incidencia'")),('En revisión',count('oficinas',"estado='revision'"))])))
    ap=q("SELECT a.actividad,count(*) FROM asistencias a JOIN trabajadores t ON t.id=a.trabajador_id WHERE t.puesto='Comercial' AND a.fecha=? GROUP BY a.actividad",day);apdict=dict(ap);active=c['comerciales']-apdict.get('sin actividad',0);put('oficinas',1,progress([('Comerciales activos',num(active)+' ('+ratio(active,c['comerciales'])+')',pct(active,c['comerciales']))]+[(a.title(),num(n)+' ('+ratio(n,c['comerciales'])+')',pct(n,c['comerciales'])) for a,n in ap]))
    put('oficinas',3,donut(pc(c['asisp']),[('Presentes',c['presentes']),('Retrasos',c['retrasos']),('Ausencias',c['aus'])]))
    put('oficinas',4,progress([(a,pc(b,0),b) for a,b in q('SELECT curso,avg(progreso) FROM formaciones GROUP BY curso ORDER BY curso')]))
    put('oficinas',5,rows([('Rentabilidad','Pendiente de moneda de costes')]))
    return d
