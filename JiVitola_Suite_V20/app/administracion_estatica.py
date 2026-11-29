from html import escape
from collections import Counter
from datetime import date, timedelta

def e(x):return escape(str(x) if x is not None else '—',quote=True)
def n(x):return f'{x:,}'.replace(',','.')
def money(x,cur='EUR'):return f'{x/100:,.2f}'.replace(',','_').replace('.',',').replace('_','.')+' '+cur
def dt(x):return str(x) if x else '—'
def card(title,body):return f'<section class="adm-card"><h2>{e(title)}</h2>{body}</section>'
def grid(*cards):return '<div class="adm-grid">'+''.join(cards)+'</div>'
def note(s):return '<div class="adm-note">'+e(s)+'</div>'
def kpis(*items):return '<div class="adm-kpis">'+''.join(f'<article class="adm-kpi"><div><strong>{e(v)}</strong><small>{e(k)}</small></div></article>' for k,v in items)+'</div>'
def kv(items):return '<dl class="adm-kv">'+''.join(f'<dt>{e(k)}</dt><dd>{e(v)}</dd>' for k,v in items)+'</dl>'
def by(rows,k,v):return [x for x in rows if x.get(k)==v]
def count(rows,k,v):return len(by(rows,k,v))
def bars(rows,k):
    a=Counter(str(x.get(k) or 'Sin dato') for x in rows);m=max(a.values(),default=1)
    return '<div class="adm-bars">'+''.join(f'<div class="adm-bar"><span>{e(k)}</span><div class="adm-track"><i style="width:{100*v/m:.3f}%"></i></div><b>{n(v)}</b></div>' for k,v in a.items())+'</div>'
def link(route,label):return f'<a class="adm-btn primary" href="#adm-{e(route)}">{e(label)} →</a>'
def disabled(label):return f'<button class="adm-btn" disabled>{e(label)}</button>'
def details(x,fields):return '<details class="adm-native-record"><summary>Ver datos de este registro</summary>'+kv([(label,x.get(key)) for label,key in fields])+'</details>'
def recordtable(title,rows,columns,detail_fields=None,all_pages=True):
    # Native HTML, ten rows per page. Every record is available without scripts.
    def body(batch):
        return '<div class="adm-tablewrap"><table class="adm-table"><thead><tr>'+''.join(f'<th scope="col">{e(label)}</th>' for label,key,*_ in columns)+'</tr></thead><tbody>'+''.join('<tr>'+''.join(f'<td data-label="{e(label)}">'+(e(fmt[0](x.get(key),x)) if fmt else e(x.get(key)))+(details(x,detail_fields) if i==0 and detail_fields else '')+'</td>' for i,(label,key,*fmt) in enumerate(columns))+'</tr>' for x in batch)+'</tbody></table></div>'
    total=len(rows);out=f'<section class="adm-tablebox" data-static-total="{total}"><h2>{e(title)}</h2>'
    if not total:return out+note('No existen registros para esta selección.')+'</section>'
    out+=body(rows[:10])+f'<div class="adm-pager">Mostrando 1–{min(10,total)} de {n(total)}</div>'
    if all_pages and total>10:
        out+='<details class="adm-native-pages"><summary>Consultar las demás páginas ('+n(total-10)+' registros)</summary>'
        for i in range(10,total,10):out+=f'<details><summary>Página {i//10+1} · {n(i+1)}–{n(min(i+10,total))}</summary>'+body(rows[i:i+10])+'</details>'
        out+='</details>'
    return out+'</section>'

LEAD=[('Lead','nombre'),('Referencia','id'),('País','pais'),('Producto','producto'),('Origen','origen'),('Responsable','responsable'),('Estado','estado'),('Alta','fecha')]
CLIENT=[('Cliente','nombre'),('Ciudad','ciudad'),('Importe pagado','pagado',lambda v,x:money(v)),('N.º productos','productos'),('Último contacto','ultimo'),('Fecha de alta','fecha_alta'),('Estado','estado')]
EXP=[('Expediente','id'),('Cliente','cliente'),('Producto','producto'),('Partner','partner'),('Responsable','responsable'),('Comercial','estado_comercial'),('Pago','estado_economico'),('Documental','estado_documental'),('Prestación','estado_prestacion'),('Actualización','fecha_actualizacion')]
DOC=[('Archivo','nombre'),('Referencia','id'),('Expediente','expediente_id'),('Propietario','propietario'),('Versión','version'),('Autor','autor'),('Formato','formato'),('Tamaño','tamano_bytes'),('Vigencia','caducidad'),('Estado','estado_version')]
TASK=[('Tarea','titulo'),('Lead','lead_id'),('Responsable','responsable'),('Vencimiento','fecha'),('Estado','estado')]
MAIL=[('Asunto','asunto'),('Cliente','cliente'),('Fecha','fecha'),('Idioma','idioma'),('Estado','estado')]
CITA=[('Cita','titulo'),('Fecha y hora','fecha_hora'),('Cliente','cliente'),('Responsable','responsable'),('Duración (min)','duracion_min'),('Estado','estado')]
PED=[('Pedido','id'),('Producto','producto'),('Precio de oferta','precio_cent',lambda v,x:money(v,x['moneda'])),('Pago','estado_economico'),('Documentos','estado_documental'),('Prestación','estado_prestacion'),('Entrega','estado_entrega')]
VER=[('Referencia','id'),('Versión','version'),('Fecha','fecha'),('Formato','formato'),('Tamaño','tamano_bytes'),('Estado','estado')]
def preparar(d):
    last={}
    for r in d['llamadas']+d['conversaciones']:
        key=r['lead_id'];last[key]=max(last.get(key,''),r['fecha'])
    for c in d['clientes']:c['ultimo']=last.get(c['lead_id'])
    for l in d['leads']:l['ultimo']=last.get(l['id'])
    return d

def render_estaticas(d):
    preparar(d);L=d['leads'];C=d['clientes'];X=d['expedientes'];F=d['documentos'];A=d['citas'];M=d['correos'];S=d['seguimiento'];P=d['pedidos'];V=d['versiones_documentos'];H=d['hitos'];T=d['tickets']
    r={};rt=recordtable
    l=L[0];c=C[0];x=X[0];f=next((z for z in F if z['estado_version']=='aceptado'),F[0]);a=A[0];m=M[0]
    # Representative records with meaningful related data for direct access; selected records are handled by JS in a full browser.
    x_inc=next((z for z in X if by(T,'expediente_id',z['id'])),x)
    dver=next((z for z in F if len(by(V,'documento_id',z['id']))>1),f)
    def summary(z,fields,title):return card(title,kv([(label,z.get(key)) for label,key in fields]))
    def history(lead):
        return [{'fecha':z['fecha'],'canal':z['canal'],'estado':z.get('estado','respondida' if z.get('respondido') else 'sin respuesta'),'detalle':z.get('transcripcion') or 'Registro de comunicación de muestra'} for z in by(d['llamadas'],'lead_id',lead)+by(d['conversaciones'],'lead_id',lead)]+[{'fecha':z['fecha'],'canal':'Nota interna','estado':'registrada','detalle':z['texto']} for z in by(d['notas'],'lead_id',lead)]
    HIST=[('Fecha','fecha'),('Canal','canal'),('Estado','estado'),('Detalle','detalle')]
    r['crm']=kpis(('Leads totales',n(len(L))),('Nuevos',n(count(L,'estado','nuevo'))),('Convertidos',n(count(L,'estado','convertido'))),('Seguimientos pendientes',n(count(S,'estado','pendiente'))))+grid(card('Estado de los leads',bars(L,'estado')+link('leads','Ver leads')),card('Próximas acciones',rt('Seguimientos',S[:5],TASK)+link('seguimiento','Ver seguimiento')))+grid(card('Clientes registrados',n(len(C))+' clientes '+link('clientes','Abrir clientes')),card('Revisión de identidad',note(n(len(d['duplicados']))+' coincidencias pendientes de revisión humana.')+link('duplicados','Revisar coincidencias')))
    r['leads']=kpis(('Leads totales',n(len(L))),('Nuevos',n(count(L,'estado','nuevo'))),('En contacto',n(count(L,'estado','contacto'))),('Convertidos',n(count(L,'estado','convertido'))))+rt('Leads',L,LEAD,[('Referencia','id'),('Idioma','idioma'),('Correo de muestra','email'),('Último contacto','ultimo')])
    r['lead']=grid(summary(l,LEAD+[('Idioma','idioma'),('Correo de muestra','email'),('Último contacto','ultimo')],'Ficha del lead · '+l['nombre']),card('Estado y seguimiento',rt('Tareas de este lead',by(S,'lead_id',l['id']),TASK)+link('leads','Volver a leads')))+rt('Cronología',history(l['id']),HIST)
    r['seguimiento']=kpis(('Tareas de seguimiento',n(len(S))),('Pendientes',n(count(S,'estado','pendiente'))))+rt('Seguimiento de leads',S,TASK)
    r['duplicados']=note('Coincidencias para revisión humana; no se realiza fusión automática.')+rt('Coincidencias para revisar',d['duplicados'],[('Referencia','id'),('Persona A','nombre_a'),('País A','pais_a'),('Persona B','nombre_b'),('País B','pais_b'),('Motivo','motivo'),('Estado','estado')])
    r['clientes']=kpis(('Clientes totales',n(len(C))),('Activos',n(count(C,'estado','activo'))),('Importe pagado confirmado',money(sum(z['pagado'] for z in C))),('Productos por cliente',round(sum(z['productos'] for z in C)/max(1,len(C)),1)))+rt('Clientes · 10 por página',C,CLIENT,[('Referencia','id'),('País','pais'),('Responsable','responsable')])
    r['cliente']=kpis(('Cobros confirmados',money(c['pagado'])),('Pedidos',n(count(P,'cliente_id',c['id']))),('Expedientes',n(count(X,'cliente_id',c['id']))),('Citas',n(count(A,'cliente_id',c['id']))))+grid(summary(c,[('Nombre y apellidos','nombre'),('Referencia','id'),('País','pais'),('Ciudad','ciudad'),('Idioma','idioma'),('Correo de muestra','email'),('Responsable','responsable'),('Alta','fecha_alta')],'Ficha integral del cliente'),card('Productos y expedientes',rt('Expedientes asociados',by(X,'cliente_id',c['id']),EXP)+link('expedientes','Ver expedientes')))+rt('Pagos confirmados',by(d['pagos'],'cliente_id',c['id']),[('Factura','factura_id'),('Importe','importe_cent',lambda v,z:money(v,z['moneda'])),('Estado','estado'),('Fecha','fecha')])+rt('Documentación asociada',by(F,'cliente_id',c['id']),DOC)+rt('Citas',by(A,'cliente_id',c['id']),CITA)+rt('Historial',history(c['lead_id']),HIST)+note('Créditos y saldos no incluidos en la muestra. El asistente y las llamadas siguen desactivados.')
    r['pedidos']=rt('Productos contratados y pedidos',P,PED,[('Cliente','cliente_id'),('Oferta','oferta_id'),('Colaborador','colaborador_id'),('Fecha','fecha')])
    r['historial']=rt('Historial de correos y comunicaciones',M,MAIL,[('Referencia','id'),('Hilo','hilo'),('Remitente','remitente'),('Destinatario','destinatario'),('Mensaje','cuerpo')])+rt('Llamadas registradas',d['llamadas'],[('Referencia','id'),('Lead','lead_id'),('Fecha','fecha'),('Canal','canal'),('Estado','estado'),('Duración (s)','duracion_seg')])+rt('Conversaciones registradas',d['conversaciones'],[('Referencia','id'),('Lead','lead_id'),('Fecha','fecha'),('Canal','canal'),('Respondido','respondido')])
    r['informes']=kpis(('Clientes',n(len(C))),('Activos',n(count(C,'estado','activo'))),('Países',n(len(set(z['pais'] for z in C)))))+grid(card('Clientes por país',bars(C,'pais')),card('Estado de clientes',bars(C,'estado')))+note('Informe calculado sobre los registros de demostración.')
    r['expedientes']=kpis(('Expedientes',n(len(X))),('En gestión',n(count(X,'estado','en gestion'))),('Pendiente cliente',n(count(X,'estado','pendiente cliente'))),('Cerrados',n(count(X,'estado','cerrado'))))+rt('Expedientes',X,EXP,[('Pedido','pedido_id'),('Cliente ID','cliente_id'),('Fecha de alta','alta'),('Entrega','estado_entrega')])
    r['expediente']=kpis(('Comercial',x['estado_comercial']),('Pago',x['estado_economico']),('Documental',x['estado_documental']),('Prestación',x['estado_prestacion']))+grid(summary(x,[('Expediente','id'),('Pedido','pedido_id'),('Cliente','cliente'),('Producto','producto'),('Partner','partner'),('Responsable','responsable'),('Alta','alta'),('Entrega','estado_entrega')],'Datos del expediente'),card('Documentos y requisitos',rt('Documentos asociados',by(F,'expediente_id',x['id']),DOC)))+rt('Hitos',by(H,'pedido_id',x['pedido_id']),[('Hito','nombre'),('Estado','estado'),('Fecha','fecha')])+rt('Incidencias',by(T,'expediente_id',x['id']),[('Asunto','asunto'),('Estado','estado'),('Fecha','fecha')])+link('expedientes','Volver a expedientes')
    r['hitos']=rt('Hitos registrados',H,[('Referencia','id'),('Pedido','pedido_id'),('Hito','nombre'),('Estado','estado'),('Fecha','fecha')])
    r['requisitos']=rt('Requisitos del catálogo',d['requisitos'],[('Referencia','id'),('Producto','producto_id'),('Requisito','nombre'),('Obligatorio','obligatorio')])+rt('Documentación pendiente',by(F,'estado_version','pendiente'),DOC)
    r['incidencias']=rt('Incidencias de expedientes',T,[('Ticket','id'),('Expediente','expediente_id'),('Asunto','asunto'),('Estado','estado'),('Fecha','fecha')])+card('Estado de entrega · '+x_inc['id'],kv([(k,x_inc[v]) for k,v in [('Prestación','estado_prestacion'),('Pago','estado_economico'),('Documental','estado_documental'),('Entrega','estado_entrega')]]))
    r['documentos']=kpis(('Documentos',n(len(F))),('Aceptados',n(count(F,'estado_version','aceptado'))),('Pendientes',n(count(F,'estado_version','pendiente'))))+rt('Repositorio documental',F,DOC,[('Fecha','fecha_version'),('Cliente','cliente_id')])
    r['documento']=grid(card('Vista previa · '+f['nombre'],'<pre class="adm-doc">'+e(f['contenido_demo'])+'</pre>' if f.get('contenido_demo') and f['estado_version']=='aceptado' else note('No existe contenido aceptado disponible.')),summary(f,[(k,v) for k,v,*_ in DOC]+[('Fecha','fecha_version')],'Metadatos y trazabilidad'))+link('documentos','Volver a documentos')
    r['carga']=grid(card('Subida de documentos',note('Carga real desactivada hasta habilitar almacenamiento privado, permisos y análisis antivirus.')+disabled('Cargar y analizar')),card('Validación documental',bars(F,'estado_version')))+rt('Cola de documentos pendientes de validación',by(F,'estado_version','pendiente'),DOC)
    r['versiones']=summary(dver,[('Documento','id'),('Tipo','nombre'),('Propietario','propietario')],'Documento con historial')+rt('Historial de versiones',by(V,'documento_id',dver['id']),VER)+rt('Todas las versiones registradas',V,[('Documento','documento_id')]+VER)
    dated=[z for z in F if z['caducidad']];r['vigencia']=kpis(('Con caducidad registrada',n(len(dated))),('Vencidos',n(sum(z['caducidad']<d['fecha'] for z in dated))),('Sin fecha de vigencia',n(len(F)-len(dated))))+rt('Vigencia documental',dated,DOC)
    start=date.fromisoformat(d['fecha']);start-=timedelta(days=start.weekday());days=[(start+timedelta(days=i)).isoformat() for i in range(7)]
    cal='<div class="adm-calendar">'+''.join('<div class="adm-day"><b>'+e(day)+'</b>'+''.join('<div class="adm-event">'+e(z['fecha_hora'][11:16]+' · '+z['titulo'])+'<small>'+e(z['responsable'])+'</small></div>' for z in A if z['fecha_hora'][:10]==day)+'</div>' for day in days)+'</div>'
    r['agenda']=kpis(('Citas registradas',n(len(A))),('Administración',n(count(A,'departamento_id','administracion'))),('Programadas',n(count(A,'estado','programada'))))+card('Calendario semanal · hora del operador',cal)+rt('Agenda y citas',A,CITA,[('Referencia','id'),('Zona operador','zona_operador'),('Zona destinatario','zona_destinatario'),('Recurso','recurso')])
    r['cita']=grid(summary(a,CITA+[('Referencia','id'),('Zona operador','zona_operador'),('Zona destinatario','zona_destinatario'),('Recurso','recurso')],'Detalle de la cita'),card('Gestión de la cita',note('Edición, reserva y cancelación desactivadas.')+disabled('Cambiar cita')+' '+disabled('Cancelar')+link('agenda','Volver a agenda')))
    r['disponibilidad']=rt('Recursos ocupados',A,CITA+[('Recurso','recurso'),('Zona operador','zona_operador')])+note('La reserva de citas continúa desactivada; consulta de registros de ocupación.')
    r['recordatorios']=rt('Citas pendientes de seguimiento',by(A,'estado','programada'),CITA)+note('No se han enviado recordatorios ni conectado Google Calendar.')
    r['correo']=kpis(('Correos registrados',n(len(M))),('Pendientes',n(count(M,'estado','pendiente'))),('Leídos (muestra)',n(count(M,'estado','leido'))))+rt('Bandeja de entrada',by(M,'direccion','entrante'),MAIL,[('Referencia','id'),('Hilo','hilo'),('Remitente','remitente'),('Destinatario','destinatario'),('Mensaje','cuerpo')])+card('Redacción',link('redactar','Nuevo borrador')+note('Correo local de demostración; Gmail no conectado.'))
    r['hilo']=grid(summary(m,MAIL+[('Remitente','remitente'),('Destinatario','destinatario'),('Hilo','hilo')],'Conversación de muestra'),card('Mensaje','<div class="adm-doc">'+e(m['cuerpo'])+'</div>'+link('redactar','Preparar respuesta')))
    r['redactar']=grid(card('Nuevo mensaje / borrador','<div class="adm-form"><label>Destinatario<input type="email" placeholder="correo de demostración"></label><label>Asunto<input></label><label>Mensaje<textarea></textarea></label>'+disabled('Enviar correo')+'</div>'),card('Estado de integración',note('El borrador no se guarda ni se envía. Gmail pendiente.')))+rt('Borradores de demostración',by(M,'direccion','saliente'),MAIL)
    r['salida']=rt('Bandeja de salida',by(M,'direccion','saliente'),MAIL,[('Referencia','id'),('Destinatario','destinatario'),('Mensaje','cuerpo')])+note('No se han ejecutado envíos de correo desde esta versión.')
    r['triaje']=rt('Correos sin asignar',[z for z in M if not z['cliente_id']],MAIL,[('Referencia','id'),('Remitente','remitente'),('Mensaje','cuerpo')])+note('Revisión humana pendiente; no se asignan expedientes sin evidencia.')
    return {k:note('Consulta HTML directa · datos de la base de demostración. En navegador con JavaScript se activan búsqueda, filtros y fichas enlazadas.')+v for k,v in r.items()}
