import json,re
from html import escape
from .datos import ROOT
from .administracion_estatica import render_estaticas
GRUPOS=[('CRM propio',[('crm','Panel general del CRM'),('leads','Listado de leads'),('lead','Ficha individual del lead'),('seguimiento','Gestión de tareas y seguimiento'),('duplicados','Revisión de contactos duplicados')]),('Gestión de clientes',[('clientes','Listado general de clientes'),('cliente','Ficha integral del cliente'),('pedidos','Productos contratados y pedidos'),('historial','Historial de comunicaciones'),('informes','Informes de clientes')]),('Gestión de expedientes',[('expedientes','Listado de expedientes'),('expediente','Ficha integral del expediente'),('hitos','Seguimiento de estados e hitos'),('requisitos','Formularios y requisitos pendientes'),('incidencias','Incidencias y entregas')]),('Gestión documental',[('documentos','Repositorio documental'),('documento','Ficha y previsualización'),('carga','Subida y validación documental'),('versiones','Historial de versiones'),('vigencia','Control de caducidades')]),('Agenda y citas',[('agenda','Calendario general'),('cita','Detalle y modificación de cita'),('disponibilidad','Disponibilidad y conflictos'),('recordatorios','Seguimiento y recordatorios')]),('Correo electrónico',[('correo','Bandeja de entrada'),('hilo','Conversación e historial'),('redactar','Redacción y respuesta'),('salida','Bandeja de salida'),('triaje','Triaje de correos sin asignar')])]
RUTAS=[r for _,rs in GRUPOS for r,_ in rs]
QUERIES={
'leads':'''SELECT l.*,p.nombre,p.pais_id,pa.nombre AS pais,p.idioma,p.email,ap.ciudad,ap.zona,pr.nombre AS producto,ca.nombre AS origen,u.nombre AS responsable FROM leads l JOIN personas p ON p.id=l.persona_id JOIN paises pa ON pa.id=p.pais_id JOIN admin_personas ap ON ap.persona_id=p.id JOIN productos pr ON pr.id=l.producto_id LEFT JOIN landings la ON la.id=l.landing_id LEFT JOIN campanas ca ON ca.id=la.campana_id LEFT JOIN usuarios u ON u.id=l.responsable_id ORDER BY l.fecha DESC,l.id''',
'clientes':'''SELECT cl.*,p.nombre,p.email,p.idioma,pa.nombre AS pais,ap.ciudad,ap.zona,u.nombre AS responsable,(SELECT count(DISTINCT pe.producto_id) FROM pedidos pe WHERE pe.cliente_id=cl.id) AS productos,(SELECT coalesce(sum(pg.importe_cent),0) FROM pedidos pe JOIN facturas f ON f.pedido_id=pe.id JOIN pagos pg ON pg.factura_id=f.id WHERE pe.cliente_id=cl.id AND pg.estado='confirmado') AS pagado FROM clientes cl JOIN personas p ON p.id=cl.persona_id JOIN paises pa ON pa.id=p.pais_id JOIN admin_personas ap ON ap.persona_id=p.id JOIN leads l ON l.id=cl.lead_id JOIN usuarios u ON u.id=l.responsable_id ORDER BY cl.fecha_alta DESC,cl.id''',
'expedientes':'''SELECT e.*,pe.cliente_id,pe.producto_id,pe.fecha AS alta,pe.estado_prestacion,pe.estado_documental,pe.estado_economico,pe.estado_entrega,o.estado AS estado_comercial,o.precio_cent,o.moneda,pr.nombre AS producto,pr.version,pa.nombre AS cliente,co.nombre AS partner,u.nombre AS responsable FROM expedientes e JOIN pedidos pe ON pe.id=e.pedido_id JOIN ofertas o ON o.id=pe.oferta_id JOIN productos pr ON pr.id=pe.producto_id JOIN clientes cl ON cl.id=pe.cliente_id JOIN personas pa ON pa.id=cl.persona_id LEFT JOIN colaboradores co ON co.id=pe.colaborador_id JOIN usuarios u ON u.id=e.responsable_id ORDER BY e.fecha_actualizacion DESC,e.id''',
'documentos':'''SELECT d.*,v.version,v.fecha AS fecha_version,v.caducidad,v.formato,v.tamano_bytes,v.estado AS estado_version,v.contenido_demo,u.nombre AS autor,pe.cliente_id,p.nombre AS propietario FROM documentos d JOIN admin_documento_versiones v ON v.documento_id=d.id AND v.version=(SELECT max(v2.version) FROM admin_documento_versiones v2 WHERE v2.documento_id=d.id) JOIN usuarios u ON u.id=v.autor_id JOIN expedientes e ON e.id=d.expediente_id JOIN pedidos pe ON pe.id=e.pedido_id JOIN clientes cl ON cl.id=pe.cliente_id JOIN personas p ON p.id=cl.persona_id ORDER BY d.fecha DESC,d.id''',
'citas':'''SELECT c.*,d.responsable_id,d.duracion_min,d.zona_operador,d.zona_destinatario,d.recurso,u.nombre AS responsable,p.nombre AS cliente FROM citas c JOIN admin_cita_detalles d ON d.cita_id=c.id JOIN usuarios u ON u.id=d.responsable_id LEFT JOIN clientes cl ON cl.id=c.cliente_id LEFT JOIN personas p ON p.id=cl.persona_id ORDER BY c.fecha_hora''',
'correos':'''SELECT co.*,d.remitente,d.destinatario,d.idioma,d.hilo,d.cuerpo,d.direccion,p.nombre AS cliente FROM correos co JOIN admin_correo_detalles d ON d.correo_id=co.id LEFT JOIN clientes cl ON cl.id=co.cliente_id LEFT JOIN personas p ON p.id=cl.persona_id ORDER BY co.fecha DESC,co.id''',
'seguimiento':'''SELECT s.*,p.nombre,u.nombre AS responsable FROM admin_seguimiento s JOIN leads l ON l.id=s.lead_id JOIN personas p ON p.id=l.persona_id JOIN usuarios u ON u.id=s.responsable_id ORDER BY s.fecha,s.id''',
'duplicados':'''SELECT r.*,a.nombre AS nombre_a,b.nombre AS nombre_b,pa.nombre AS pais_a,pb.nombre AS pais_b FROM admin_revision_identidad r JOIN personas a ON a.id=r.persona_a JOIN personas b ON b.id=r.persona_b JOIN paises pa ON pa.id=a.pais_id JOIN paises pb ON pb.id=b.pais_id ORDER BY r.id''',
'notas':'SELECT n.*,u.nombre AS autor FROM admin_notas n JOIN usuarios u ON u.id=n.autor_id',
'pagos':'''SELECT pg.*,f.pedido_id,pe.cliente_id FROM pagos pg JOIN facturas f ON f.id=pg.factura_id JOIN pedidos pe ON pe.id=f.pedido_id''',
'pedidos':'''SELECT pe.*,pr.nombre AS producto,o.precio_cent,o.moneda FROM pedidos pe JOIN productos pr ON pr.id=pe.producto_id JOIN ofertas o ON o.id=pe.oferta_id''',
'hitos':'SELECT * FROM hitos', 'requisitos':'SELECT * FROM requisitos_producto','tickets':'SELECT * FROM tickets','llamadas':'SELECT * FROM llamadas','conversaciones':'SELECT * FROM conversaciones','mensajes':'SELECT * FROM mensajes','consentimientos':'SELECT * FROM consentimientos','versiones_documentos':'SELECT id,documento_id,version,fecha,caducidad,formato,tamano_bytes,estado FROM admin_documento_versiones','reembolsos':'SELECT * FROM reembolsos','facturas':'SELECT * FROM facturas','tareas':'SELECT * FROM tareas','actividad':'SELECT * FROM actividad'}
def datos_admin(c):
    data={}
    for key,sql in QUERIES.items():
        cur=c.execute(sql); cols=[d[0] for d in cur.description];data[key]=[dict(zip(cols,r)) for r in cur.fetchall()]
    data['grupos']=GRUPOS;data['fecha']=c.execute("SELECT valor FROM ajustes WHERE clave='fecha_demo'").fetchone()[0];return data

def pantallas(c):
    layout=(ROOT/'templates/administracion/estructura.html').read_text()
    datos=datos_admin(c)
    estaticas=render_estaticas(datos)
    assert set(estaticas)==set(RUTAS)
    result=[]
    for group,routes in GRUPOS:
        for route,title in routes:
            tabs=''.join(f'<a class="adm-tab'+(' current' if key==route else '')+f'" href="#adm-{key}">{escape(label)}</a>' for key,label in routes)
            result.append(layout.replace('[[ROUTE]]',route).replace('[[TITLE]]',escape(title)).replace('[[GROUP]]',escape(group)).replace('[[TABS]]',tabs).replace('[[CONTENIDO]]',estaticas[route]))
    # JSON is inert. Escape markup delimiters even for database strings.
    data=json.dumps(datos,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c').replace('>','\\u003e').replace('&','\\u0026')
    return ''.join(result)+'<script type="application/json" id="adm-data">'+data+'</script>'
