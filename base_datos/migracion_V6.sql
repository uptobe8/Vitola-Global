PRAGMA foreign_keys=OFF;
BEGIN;
CREATE TABLE correos_nuevo(id TEXT PRIMARY KEY,cliente_id TEXT REFERENCES clientes(id),fecha TEXT NOT NULL,asunto TEXT NOT NULL,estado TEXT NOT NULL);
INSERT INTO correos_nuevo SELECT * FROM correos;
DROP TABLE correos;
ALTER TABLE correos_nuevo RENAME TO correos;
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S001','CLI-00001','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S002','CLI-00002','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S003','CLI-00003','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S004','CLI-00004','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S005','CLI-00005','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S006','CLI-00006','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S007','CLI-00007','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S008','CLI-00008','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S009','CLI-00009','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S010','CLI-00010','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S011','CLI-00011','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-S012','CLI-00012','2026-11-27','Respuesta de seguimiento de expediente','preparado');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-T001',NULL,'2026-11-27','Consulta sin referencia de expediente','pendiente');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-T002',NULL,'2026-11-27','Consulta sin referencia de expediente','pendiente');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-T003',NULL,'2026-11-27','Consulta sin referencia de expediente','pendiente');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-T004',NULL,'2026-11-27','Consulta sin referencia de expediente','pendiente');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-T005',NULL,'2026-11-27','Consulta sin referencia de expediente','pendiente');
INSERT INTO "correos" ("id","cliente_id","fecha","asunto","estado") VALUES ('COR-V6-T006',NULL,'2026-11-27','Consulta sin referencia de expediente','pendiente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S001','administracion@jivitola.example.invalid','persona00003@demo.example.invalid','es','COR-V6-S001-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S002','administracion@jivitola.example.invalid','persona00004@demo.example.invalid','it','COR-V6-S002-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S003','administracion@jivitola.example.invalid','persona00006@demo.example.invalid','es','COR-V6-S003-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S004','administracion@jivitola.example.invalid','persona00009@demo.example.invalid','es','COR-V6-S004-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S005','administracion@jivitola.example.invalid','persona00010@demo.example.invalid','pt','COR-V6-S005-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S006','administracion@jivitola.example.invalid','persona00011@demo.example.invalid','pt','COR-V6-S006-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S007','administracion@jivitola.example.invalid','persona00012@demo.example.invalid','it','COR-V6-S007-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S008','administracion@jivitola.example.invalid','persona00013@demo.example.invalid','es','COR-V6-S008-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S009','administracion@jivitola.example.invalid','persona00021@demo.example.invalid','es','COR-V6-S009-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S010','administracion@jivitola.example.invalid','persona00025@demo.example.invalid','es','COR-V6-S010-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S011','administracion@jivitola.example.invalid','persona00026@demo.example.invalid','it','COR-V6-S011-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-S012','administracion@jivitola.example.invalid','persona00027@demo.example.invalid','es','COR-V6-S012-H1','Borrador sintético de respuesta: se revisará la documentación pendiente. No enviado a ningún destinatario real.','saliente');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-T001','consulta1@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-V6-T001-H1','Mensaje ficticio sin cliente identificado. Requiere triaje humano antes de asociar un expediente.','entrante');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-T002','consulta2@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-V6-T002-H1','Mensaje ficticio sin cliente identificado. Requiere triaje humano antes de asociar un expediente.','entrante');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-T003','consulta3@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-V6-T003-H1','Mensaje ficticio sin cliente identificado. Requiere triaje humano antes de asociar un expediente.','entrante');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-T004','consulta4@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-V6-T004-H1','Mensaje ficticio sin cliente identificado. Requiere triaje humano antes de asociar un expediente.','entrante');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-T005','consulta5@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-V6-T005-H1','Mensaje ficticio sin cliente identificado. Requiere triaje humano antes de asociar un expediente.','entrante');
INSERT INTO "admin_correo_detalles" ("correo_id","remitente","destinatario","idioma","hilo","cuerpo","direccion") VALUES ('COR-V6-T006','consulta6@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-V6-T006-H1','Mensaje ficticio sin cliente identificado. Requiere triaje humano antes de asociar un expediente.','entrante');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00001-DOC-1-V2','EXP-00001-DOC-1',2,'USR-00002','2026-11-27',NULL,'TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00001-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00002-DOC-1-V2','EXP-00002-DOC-1',2,'USR-00002','2026-11-27','2027-06-30','TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00002-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00003-DOC-1-V2','EXP-00003-DOC-1',2,'USR-00002','2026-11-27',NULL,'TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00003-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00004-DOC-1-V2','EXP-00004-DOC-1',2,'USR-00002','2026-11-27','2027-06-30','TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00004-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00005-DOC-1-V2','EXP-00005-DOC-1',2,'USR-00002','2026-11-27','2027-06-30','TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00005-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00006-DOC-1-V2','EXP-00006-DOC-1',2,'USR-00002','2026-11-27','2027-06-30','TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00006-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00007-DOC-1-V2','EXP-00007-DOC-1',2,'USR-00002','2026-11-27',NULL,'TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00007-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00008-DOC-1-V2','EXP-00008-DOC-1',2,'USR-00002','2026-11-27',NULL,'TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00008-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00008-DOC-2-V2','EXP-00008-DOC-2',2,'USR-00002','2026-11-27',NULL,'TXT',286,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00008-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00008-DOC-3-V2','EXP-00008-DOC-3',2,'USR-00002','2026-11-27','2027-06-30','TXT',270,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00008-DOC-3
Tipo: Justificante
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00009-DOC-1-V2','EXP-00009-DOC-1',2,'USR-00002','2026-11-27',NULL,'TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00009-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "admin_documento_versiones" ("id","documento_id","version","autor_id","fecha","caducidad","formato","tamano_bytes","estado","contenido_demo") VALUES ('EXP-00010-DOC-1-V2','EXP-00010-DOC-1',2,'USR-00002','2026-11-27','2027-06-30','TXT',280,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00010-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.
Versión de demostración 2: revisión de metadatos.');
INSERT INTO "versiones" ("id","nombre","fecha","estado") VALUES ('VER-V6','V6','2026-11-27','demo');
UPDATE ajustes SET valor='V6' WHERE clave='version';
COMMIT;
PRAGMA foreign_keys=ON;
PRAGMA foreign_key_check;
