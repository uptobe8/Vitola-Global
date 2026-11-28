CREATE TABLE admin_personas(persona_id TEXT PRIMARY KEY REFERENCES personas(id),ciudad TEXT NOT NULL,zona TEXT NOT NULL);
CREATE TABLE admin_notas(id TEXT PRIMARY KEY,lead_id TEXT NOT NULL REFERENCES leads(id),autor_id TEXT NOT NULL REFERENCES usuarios(id),fecha TEXT NOT NULL,texto TEXT NOT NULL);
CREATE TABLE admin_documento_versiones(id TEXT PRIMARY KEY,documento_id TEXT NOT NULL REFERENCES documentos(id),version INTEGER NOT NULL,autor_id TEXT NOT NULL REFERENCES usuarios(id),fecha TEXT NOT NULL,caducidad TEXT,formato TEXT NOT NULL,tamano_bytes INTEGER NOT NULL,estado TEXT NOT NULL,contenido_demo TEXT,UNIQUE(documento_id,version));
CREATE TABLE admin_cita_detalles(cita_id TEXT PRIMARY KEY REFERENCES citas(id),responsable_id TEXT NOT NULL REFERENCES usuarios(id),duracion_min INTEGER NOT NULL CHECK(duracion_min>0),zona_operador TEXT NOT NULL,zona_destinatario TEXT NOT NULL,recurso TEXT NOT NULL);
CREATE TABLE admin_correo_detalles(correo_id TEXT PRIMARY KEY REFERENCES correos(id),remitente TEXT NOT NULL,destinatario TEXT NOT NULL,idioma TEXT NOT NULL,hilo TEXT NOT NULL,cuerpo TEXT NOT NULL,direccion TEXT NOT NULL);
CREATE TABLE admin_revision_identidad(id TEXT PRIMARY KEY,persona_a TEXT NOT NULL REFERENCES personas(id),persona_b TEXT NOT NULL REFERENCES personas(id),motivo TEXT NOT NULL,estado TEXT NOT NULL,CHECK(persona_a<>persona_b));
CREATE TABLE admin_seguimiento(id TEXT PRIMARY KEY,lead_id TEXT NOT NULL REFERENCES leads(id),responsable_id TEXT NOT NULL REFERENCES usuarios(id),fecha TEXT NOT NULL,titulo TEXT NOT NULL,estado TEXT NOT NULL);

INSERT INTO admin_personas VALUES('PER-00001','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00002','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00003','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00004','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00005','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00006','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00007','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00008','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00009','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00010','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00011','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00012','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00013','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00014','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00015','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00016','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00017','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00018','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00019','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00020','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00021','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00022','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00023','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00024','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00025','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00026','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00027','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00028','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00029','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00030','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00031','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00032','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00033','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00034','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00035','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00036','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00037','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00038','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00039','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00040','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00041','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00042','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00043','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00044','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00045','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00046','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00047','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00048','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00049','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00050','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00051','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00052','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00053','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00054','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00055','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00056','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00057','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00058','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00059','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00060','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00061','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00062','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00063','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00064','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00065','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00066','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00067','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00068','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00069','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00070','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00071','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00072','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00073','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00074','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00075','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00076','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00077','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00078','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00079','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00080','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00081','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00082','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00083','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00084','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00085','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00086','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00087','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00088','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00089','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00090','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00091','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00092','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00093','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00094','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00095','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00096','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00097','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00098','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00099','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00100','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00101','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00102','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00103','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00104','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00105','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00106','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00107','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00108','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00109','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00110','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00111','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00112','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00113','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00114','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00115','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00116','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00117','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00118','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00119','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00120','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00121','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00122','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00123','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00124','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00125','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00126','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00127','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00128','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00129','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00130','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00131','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00132','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00133','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00134','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00135','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00136','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00137','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00138','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00139','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00140','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00141','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00142','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00143','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00144','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00145','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00146','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00147','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00148','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00149','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00150','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00151','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00152','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00153','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00154','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00155','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00156','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00157','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00158','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00159','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00160','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00161','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00162','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00163','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00164','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00165','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00166','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00167','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00168','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00169','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00170','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00171','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00172','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00173','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00174','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00175','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00176','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00177','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00178','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00179','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00180','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00181','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00182','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00183','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00184','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00185','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00186','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00187','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00188','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00189','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00190','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00191','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00192','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00193','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00194','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00195','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00196','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00197','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00198','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00199','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00200','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00201','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00202','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00203','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00204','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00205','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00206','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00207','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00208','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00209','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00210','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00211','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00212','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00213','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00214','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00215','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00216','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00217','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00218','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00219','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00220','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00221','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00222','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00223','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00224','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00225','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00226','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00227','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00228','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00229','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00230','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00231','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00232','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00233','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00234','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00235','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00236','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00237','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00238','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00239','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00240','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00241','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00242','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00243','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00244','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00245','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00246','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00247','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00248','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00249','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00250','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00251','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00252','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00253','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00254','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00255','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00256','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00257','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00258','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00259','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00260','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00261','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00262','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00263','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00264','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00265','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00266','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00267','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00268','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00269','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00270','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00271','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00272','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00273','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00274','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00275','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00276','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00277','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00278','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00279','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00280','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00281','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00282','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00283','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00284','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00285','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00286','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00287','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00288','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00289','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00290','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00291','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00292','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00293','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00294','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00295','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00296','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00297','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00298','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00299','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00300','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00301','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00302','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00303','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00304','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00305','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00306','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00307','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00308','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00309','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00310','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00311','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00312','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00313','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00314','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00315','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00316','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00317','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00318','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00319','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00320','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00321','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00322','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00323','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00324','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00325','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00326','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00327','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00328','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00329','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00330','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00331','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00332','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00333','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00334','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00335','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00336','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00337','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00338','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00339','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00340','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00341','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00342','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00343','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00344','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00345','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00346','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00347','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00348','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00349','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00350','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00351','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00352','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00353','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00354','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00355','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00356','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00357','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00358','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00359','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00360','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00361','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00362','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00363','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00364','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00365','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00366','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00367','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00368','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00369','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00370','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00371','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00372','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00373','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00374','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00375','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00376','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00377','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00378','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00379','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00380','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00381','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00382','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00383','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00384','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00385','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00386','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00387','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00388','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00389','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00390','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00391','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00392','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00393','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00394','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00395','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00396','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00397','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00398','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00399','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00400','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00401','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00402','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00403','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00404','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00405','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00406','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00407','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00408','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00409','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00410','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00411','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00412','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00413','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00414','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00415','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00416','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00417','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00418','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00419','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00420','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00421','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00422','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00423','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00424','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00425','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00426','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00427','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00428','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00429','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00430','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00431','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00432','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00433','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00434','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00435','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00436','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00437','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00438','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00439','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00440','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00441','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00442','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00443','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00444','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00445','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00446','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00447','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00448','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00449','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00450','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00451','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00452','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00453','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00454','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00455','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00456','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00457','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00458','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00459','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00460','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00461','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00462','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00463','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00464','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00465','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00466','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00467','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00468','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00469','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00470','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00471','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00472','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00473','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00474','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00475','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00476','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00477','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00478','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00479','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00480','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00481','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00482','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00483','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00484','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00485','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00486','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00487','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00488','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00489','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00490','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00491','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00492','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00493','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00494','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00495','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00496','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00497','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00498','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00499','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00500','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00501','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00502','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00503','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00504','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00505','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00506','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00507','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00508','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00509','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00510','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00511','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00512','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00513','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00514','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00515','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00516','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00517','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00518','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00519','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00520','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00521','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00522','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00523','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00524','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00525','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00526','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00527','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00528','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00529','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00530','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00531','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00532','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00533','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00534','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00535','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00536','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00537','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00538','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00539','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00540','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00541','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00542','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00543','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00544','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00545','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00546','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00547','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00548','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00549','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00550','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00551','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00552','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00553','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00554','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00555','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00556','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00557','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00558','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00559','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00560','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00561','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00562','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00563','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00564','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00565','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00566','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00567','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00568','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00569','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00570','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00571','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00572','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00573','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00574','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00575','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00576','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00577','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00578','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00579','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00580','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00581','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00582','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00583','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00584','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00585','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00586','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00587','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00588','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00589','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00590','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00591','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00592','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00593','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00594','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00595','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00596','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00597','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00598','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00599','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00600','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00601','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00602','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00603','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00604','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00605','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00606','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00607','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00608','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00609','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00610','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00611','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00612','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00613','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00614','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00615','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00616','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00617','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00618','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00619','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00620','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00621','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00622','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00623','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00624','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00625','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00626','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00627','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00628','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00629','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00630','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00631','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00632','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00633','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00634','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00635','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00636','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00637','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00638','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00639','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00640','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00641','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00642','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00643','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00644','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00645','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00646','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00647','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00648','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00649','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00650','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00651','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00652','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00653','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00654','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00655','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00656','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00657','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00658','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00659','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00660','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00661','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00662','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00663','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00664','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00665','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00666','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00667','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00668','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00669','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00670','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00671','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00672','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00673','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00674','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00675','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00676','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00677','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00678','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00679','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00680','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00681','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00682','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00683','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00684','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00685','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00686','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00687','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00688','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00689','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00690','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00691','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00692','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00693','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00694','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00695','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00696','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00697','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00698','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00699','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00700','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00701','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00702','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00703','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00704','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00705','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00706','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00707','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00708','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00709','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00710','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00711','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00712','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00713','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00714','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00715','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00716','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00717','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00718','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00719','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00720','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00721','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00722','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00723','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00724','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00725','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00726','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00727','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00728','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00729','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00730','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00731','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00732','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00733','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00734','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00735','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00736','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00737','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00738','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00739','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00740','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00741','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00742','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00743','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00744','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00745','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00746','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00747','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00748','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00749','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00750','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00751','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00752','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00753','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00754','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00755','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00756','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00757','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00758','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00759','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00760','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00761','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00762','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00763','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00764','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00765','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00766','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00767','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00768','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00769','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00770','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00771','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00772','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00773','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00774','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00775','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00776','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00777','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00778','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00779','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00780','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00781','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00782','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00783','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00784','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00785','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00786','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00787','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00788','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00789','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00790','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00791','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00792','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00793','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00794','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00795','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00796','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00797','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00798','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00799','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00800','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00801','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00802','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00803','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00804','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00805','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00806','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00807','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00808','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00809','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00810','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00811','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00812','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00813','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00814','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00815','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00816','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00817','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00818','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00819','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00820','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00821','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00822','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00823','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00824','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00825','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00826','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00827','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00828','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00829','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00830','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00831','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00832','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00833','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00834','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00835','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00836','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00837','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00838','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00839','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00840','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00841','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00842','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00843','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00844','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00845','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00846','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00847','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00848','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00849','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00850','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00851','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00852','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00853','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00854','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00855','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00856','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00857','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00858','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00859','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00860','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00861','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00862','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00863','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00864','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00865','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00866','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00867','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00868','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00869','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00870','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00871','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00872','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00873','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00874','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00875','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00876','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00877','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00878','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00879','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00880','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00881','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00882','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00883','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00884','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00885','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00886','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00887','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00888','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00889','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00890','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00891','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00892','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00893','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00894','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00895','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00896','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00897','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00898','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00899','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00900','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00901','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00902','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00903','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00904','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00905','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00906','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00907','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00908','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00909','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00910','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00911','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00912','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00913','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00914','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00915','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00916','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00917','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00918','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00919','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00920','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00921','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00922','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00923','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00924','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00925','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00926','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00927','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00928','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00929','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00930','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00931','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00932','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00933','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00934','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00935','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00936','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00937','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00938','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00939','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00940','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00941','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00942','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00943','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00944','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00945','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00946','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00947','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00948','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00949','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00950','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00951','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00952','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00953','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00954','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00955','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00956','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00957','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00958','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00959','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00960','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00961','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00962','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00963','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00964','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00965','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00966','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00967','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00968','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00969','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00970','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00971','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00972','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00973','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00974','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00975','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00976','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00977','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00978','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-00979','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00980','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00981','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00982','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00983','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-00984','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00985','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00986','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00987','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-00988','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00989','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00990','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00991','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00992','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00993','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00994','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-00995','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00996','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-00997','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-00998','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-00999','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01000','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01001','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01002','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01003','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01004','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01005','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01006','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01007','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01008','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01009','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01010','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01011','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01012','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01013','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01014','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01015','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01016','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01017','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01018','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01019','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01020','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01021','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01022','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01023','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01024','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01025','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01026','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01027','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01028','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01029','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01030','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01031','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01032','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01033','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01034','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01035','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01036','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01037','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01038','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01039','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01040','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01041','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01042','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01043','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01044','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01045','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01046','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01047','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01048','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01049','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01050','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01051','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01052','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01053','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01054','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01055','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01056','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01057','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01058','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01059','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01060','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01061','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01062','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01063','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01064','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01065','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01066','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01067','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01068','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01069','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01070','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01071','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01072','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01073','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01074','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01075','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01076','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01077','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01078','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01079','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01080','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01081','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01082','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01083','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01084','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01085','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01086','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01087','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01088','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01089','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01090','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01091','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01092','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01093','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01094','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01095','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01096','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01097','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01098','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01099','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01100','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01101','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01102','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01103','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01104','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01105','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01106','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01107','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01108','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01109','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01110','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01111','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01112','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01113','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01114','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01115','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01116','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01117','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01118','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01119','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01120','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01121','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01122','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01123','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01124','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01125','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01126','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01127','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01128','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01129','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01130','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01131','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01132','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01133','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01134','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01135','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01136','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01137','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01138','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01139','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01140','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01141','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01142','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01143','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01144','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01145','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01146','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01147','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01148','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01149','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01150','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01151','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01152','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01153','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01154','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01155','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01156','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01157','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01158','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01159','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01160','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01161','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01162','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01163','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01164','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01165','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01166','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01167','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01168','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01169','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01170','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01171','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01172','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01173','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01174','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01175','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01176','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01177','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01178','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01179','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01180','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01181','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01182','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01183','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01184','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01185','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01186','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01187','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01188','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01189','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01190','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01191','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01192','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01193','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01194','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01195','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01196','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01197','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01198','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01199','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01200','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01201','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01202','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01203','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01204','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01205','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01206','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01207','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01208','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01209','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01210','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01211','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01212','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01213','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01214','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01215','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01216','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01217','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01218','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01219','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01220','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01221','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01222','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01223','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01224','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01225','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01226','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01227','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01228','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01229','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01230','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01231','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01232','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01233','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01234','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01235','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01236','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01237','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01238','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01239','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01240','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01241','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01242','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01243','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01244','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01245','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01246','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01247','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01248','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01249','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01250','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01251','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01252','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01253','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01254','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01255','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01256','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01257','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01258','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01259','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01260','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01261','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01262','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01263','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01264','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01265','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01266','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01267','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01268','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01269','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01270','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01271','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01272','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01273','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01274','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01275','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01276','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01277','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01278','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01279','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01280','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01281','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01282','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01283','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01284','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01285','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01286','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01287','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01288','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01289','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01290','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01291','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01292','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01293','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01294','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01295','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01296','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01297','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01298','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01299','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01300','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01301','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01302','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01303','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01304','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01305','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01306','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01307','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01308','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01309','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01310','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01311','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01312','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01313','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01314','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01315','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01316','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01317','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01318','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01319','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01320','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01321','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01322','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01323','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01324','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01325','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01326','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01327','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01328','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01329','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01330','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01331','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01332','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01333','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01334','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01335','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01336','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01337','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01338','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01339','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01340','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01341','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01342','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01343','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01344','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01345','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01346','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01347','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01348','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01349','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01350','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01351','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01352','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01353','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01354','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01355','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01356','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01357','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01358','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01359','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01360','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01361','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01362','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01363','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01364','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01365','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01366','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01367','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01368','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01369','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01370','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01371','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01372','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01373','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01374','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01375','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01376','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01377','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01378','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01379','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01380','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01381','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01382','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01383','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01384','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01385','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01386','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01387','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01388','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01389','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01390','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01391','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01392','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01393','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01394','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01395','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01396','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01397','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01398','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01399','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01400','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01401','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01402','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01403','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01404','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01405','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01406','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01407','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01408','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01409','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01410','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01411','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01412','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01413','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01414','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01415','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01416','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01417','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01418','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01419','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01420','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01421','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01422','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01423','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01424','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01425','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01426','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01427','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01428','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01429','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01430','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01431','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01432','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01433','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01434','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01435','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01436','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01437','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01438','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01439','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01440','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01441','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01442','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01443','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01444','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01445','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01446','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01447','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01448','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01449','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01450','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01451','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01452','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01453','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01454','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01455','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01456','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01457','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01458','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01459','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01460','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01461','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01462','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01463','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01464','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01465','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01466','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01467','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01468','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01469','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01470','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01471','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01472','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01473','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01474','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01475','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01476','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01477','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01478','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01479','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01480','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01481','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01482','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01483','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01484','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01485','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01486','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01487','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01488','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01489','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01490','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01491','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01492','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01493','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01494','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01495','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01496','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01497','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01498','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01499','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01500','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01501','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01502','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01503','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01504','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01505','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01506','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01507','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01508','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01509','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01510','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01511','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01512','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01513','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01514','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01515','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01516','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01517','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01518','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01519','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01520','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01521','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01522','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01523','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01524','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01525','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01526','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01527','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01528','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01529','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01530','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01531','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01532','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01533','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01534','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01535','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01536','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01537','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01538','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01539','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01540','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01541','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01542','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01543','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01544','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01545','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01546','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01547','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01548','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01549','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01550','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01551','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01552','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01553','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01554','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01555','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01556','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01557','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01558','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01559','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01560','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01561','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01562','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01563','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01564','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01565','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01566','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01567','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01568','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01569','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01570','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01571','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01572','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01573','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01574','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01575','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01576','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01577','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01578','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01579','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01580','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01581','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01582','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01583','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01584','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01585','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01586','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01587','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01588','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01589','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01590','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01591','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01592','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01593','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01594','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01595','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01596','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01597','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01598','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01599','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01600','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01601','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01602','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01603','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01604','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01605','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01606','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01607','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01608','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01609','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01610','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01611','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01612','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01613','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01614','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01615','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01616','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01617','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01618','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01619','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01620','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01621','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01622','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01623','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01624','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01625','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01626','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01627','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01628','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01629','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01630','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01631','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01632','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01633','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01634','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01635','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01636','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01637','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01638','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01639','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01640','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01641','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01642','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01643','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01644','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01645','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01646','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01647','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01648','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01649','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01650','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01651','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01652','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01653','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01654','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01655','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01656','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01657','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01658','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01659','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01660','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01661','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01662','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01663','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01664','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01665','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01666','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01667','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01668','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01669','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01670','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01671','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01672','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01673','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01674','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01675','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01676','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01677','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01678','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01679','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01680','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01681','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01682','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01683','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01684','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01685','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01686','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01687','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01688','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01689','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01690','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01691','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01692','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01693','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01694','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01695','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01696','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01697','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01698','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01699','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01700','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01701','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01702','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01703','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01704','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01705','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01706','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01707','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01708','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01709','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01710','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01711','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01712','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01713','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01714','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01715','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01716','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01717','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01718','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01719','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01720','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01721','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01722','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01723','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01724','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01725','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01726','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01727','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01728','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01729','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01730','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01731','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01732','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01733','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01734','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01735','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01736','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01737','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01738','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01739','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01740','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01741','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01742','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01743','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01744','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01745','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01746','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01747','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01748','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01749','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01750','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01751','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01752','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01753','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01754','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01755','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01756','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01757','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01758','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01759','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01760','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01761','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01762','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01763','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01764','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01765','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01766','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01767','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01768','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01769','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01770','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01771','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01772','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01773','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01774','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01775','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01776','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01777','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01778','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01779','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01780','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01781','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01782','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01783','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01784','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01785','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01786','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01787','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01788','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01789','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01790','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01791','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01792','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01793','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01794','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01795','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01796','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01797','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01798','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01799','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01800','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01801','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01802','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01803','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01804','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01805','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01806','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01807','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01808','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01809','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01810','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01811','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01812','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01813','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01814','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01815','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01816','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01817','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01818','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01819','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01820','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01821','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01822','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01823','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01824','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01825','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01826','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01827','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01828','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01829','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01830','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01831','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01832','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01833','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01834','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01835','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01836','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01837','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01838','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01839','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01840','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01841','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01842','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01843','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01844','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01845','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01846','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01847','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01848','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01849','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01850','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01851','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01852','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01853','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01854','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01855','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01856','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01857','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01858','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01859','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01860','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01861','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01862','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01863','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01864','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01865','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01866','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01867','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01868','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01869','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01870','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01871','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01872','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01873','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01874','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01875','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01876','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01877','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01878','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01879','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01880','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01881','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01882','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01883','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01884','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01885','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01886','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01887','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01888','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01889','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01890','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01891','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01892','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01893','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01894','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01895','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01896','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01897','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01898','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01899','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01900','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01901','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01902','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01903','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01904','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01905','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01906','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01907','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01908','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01909','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01910','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01911','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01912','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01913','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01914','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01915','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01916','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01917','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01918','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01919','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01920','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01921','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01922','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01923','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01924','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01925','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01926','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01927','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01928','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01929','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01930','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01931','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01932','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01933','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01934','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01935','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01936','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01937','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01938','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01939','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01940','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01941','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01942','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01943','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01944','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01945','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01946','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01947','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01948','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01949','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01950','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01951','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01952','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01953','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01954','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01955','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01956','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01957','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01958','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01959','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01960','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01961','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01962','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01963','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01964','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01965','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01966','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01967','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01968','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01969','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01970','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01971','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01972','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01973','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01974','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01975','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01976','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01977','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01978','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01979','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01980','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01981','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01982','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01983','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01984','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-01985','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01986','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01987','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-01988','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01989','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01990','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01991','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-01992','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01993','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-01994','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-01995','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01996','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-01997','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01998','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-01999','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02000','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02001','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02002','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02003','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02004','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02005','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02006','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02007','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02008','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02009','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02010','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02011','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02012','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02013','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02014','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02015','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02016','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02017','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02018','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02019','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02020','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02021','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02022','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02023','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02024','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02025','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02026','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02027','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02028','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02029','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02030','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02031','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02032','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02033','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02034','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02035','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02036','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02037','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02038','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02039','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02040','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02041','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02042','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02043','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02044','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02045','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02046','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02047','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02048','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02049','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02050','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02051','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02052','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02053','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02054','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02055','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02056','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02057','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02058','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02059','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02060','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02061','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02062','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02063','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02064','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02065','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02066','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02067','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02068','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02069','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02070','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02071','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02072','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02073','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02074','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02075','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02076','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02077','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02078','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02079','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02080','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02081','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02082','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02083','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02084','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02085','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02086','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02087','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02088','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02089','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02090','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02091','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02092','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02093','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02094','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02095','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02096','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02097','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02098','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02099','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02100','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02101','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02102','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02103','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02104','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02105','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02106','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02107','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02108','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02109','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02110','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02111','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02112','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02113','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02114','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02115','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02116','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02117','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02118','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02119','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02120','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02121','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02122','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02123','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02124','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02125','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02126','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02127','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02128','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02129','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02130','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02131','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02132','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02133','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02134','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02135','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02136','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02137','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02138','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02139','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02140','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02141','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02142','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02143','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02144','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02145','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02146','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02147','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02148','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02149','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02150','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02151','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02152','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02153','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02154','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02155','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02156','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02157','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02158','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02159','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02160','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02161','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02162','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02163','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02164','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02165','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02166','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02167','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02168','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02169','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02170','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02171','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02172','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02173','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02174','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02175','Lisboa','Europe/Lisbon');
INSERT INTO admin_personas VALUES('PER-02176','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02177','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02178','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02179','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02180','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02181','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02182','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02183','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02184','Roma','Europe/Rome');
INSERT INTO admin_personas VALUES('PER-02185','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02186','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02187','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02188','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02189','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02190','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02191','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02192','Ciudad de México','America/Mexico_City');
INSERT INTO admin_personas VALUES('PER-02193','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02194','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02195','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02196','Madrid','Europe/Madrid');
INSERT INTO admin_personas VALUES('PER-02197','Buenos Aires','America/Argentina/Buenos_Aires');
INSERT INTO admin_personas VALUES('PER-02198','Bogotá','America/Bogota');
INSERT INTO admin_personas VALUES('PER-02199','São Paulo','America/Sao_Paulo');
INSERT INTO admin_personas VALUES('PER-02200','São Paulo','America/Sao_Paulo');
INSERT INTO admin_notas VALUES('NOT-00001','LEA-00001','USR-00024','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00002','LEA-00002','USR-00052','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00003','LEA-00003','USR-00059','2026-06-25','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00004','LEA-00004','USR-00026','2026-06-17','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00005','LEA-00005','USR-00059','2026-06-10','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00006','LEA-00006','USR-00059','2026-06-04','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00007','LEA-00007','USR-00022','2026-06-28','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00008','LEA-00008','USR-00028','2026-06-02','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00009','LEA-00009','USR-00048','2026-06-08','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00010','LEA-00010','USR-00028','2026-06-07','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00011','LEA-00011','USR-00056','2026-06-19','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00012','LEA-00012','USR-00015','2026-06-21','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00013','LEA-00013','USR-00038','2026-06-08','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00014','LEA-00014','USR-00035','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00015','LEA-00015','USR-00018','2026-06-05','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00016','LEA-00016','USR-00052','2026-06-27','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00017','LEA-00017','USR-00029','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00018','LEA-00018','USR-00035','2026-06-04','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00019','LEA-00019','USR-00029','2026-06-01','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00020','LEA-00020','USR-00023','2026-06-21','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00021','LEA-00021','USR-00051','2026-06-24','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00022','LEA-00022','USR-00014','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00023','LEA-00023','USR-00041','2026-06-15','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00024','LEA-00024','USR-00025','2026-06-27','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00025','LEA-00025','USR-00047','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00026','LEA-00026','USR-00022','2026-06-24','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00027','LEA-00027','USR-00022','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00028','LEA-00028','USR-00030','2026-06-07','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00029','LEA-00029','USR-00029','2026-06-18','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00030','LEA-00030','USR-00046','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00031','LEA-00031','USR-00053','2026-06-23','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00032','LEA-00032','USR-00036','2026-06-06','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00033','LEA-00033','USR-00041','2026-06-02','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00034','LEA-00034','USR-00023','2026-06-20','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00035','LEA-00035','USR-00047','2026-06-05','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00036','LEA-00036','USR-00018','2026-06-23','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00037','LEA-00037','USR-00033','2026-06-16','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00038','LEA-00038','USR-00019','2026-06-04','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00039','LEA-00039','USR-00049','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00040','LEA-00040','USR-00017','2026-06-20','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00041','LEA-00041','USR-00041','2026-06-06','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00042','LEA-00042','USR-00060','2026-06-24','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00043','LEA-00043','USR-00013','2026-06-14','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00044','LEA-00044','USR-00016','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00045','LEA-00045','USR-00051','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00046','LEA-00046','USR-00060','2026-06-25','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00047','LEA-00047','USR-00046','2026-06-19','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00048','LEA-00048','USR-00027','2026-06-12','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00049','LEA-00049','USR-00031','2026-06-16','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00050','LEA-00050','USR-00035','2026-06-02','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00051','LEA-00051','USR-00058','2026-06-26','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00052','LEA-00052','USR-00053','2026-06-08','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00053','LEA-00053','USR-00044','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00054','LEA-00054','USR-00050','2026-06-10','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00055','LEA-00055','USR-00036','2026-06-21','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00056','LEA-00056','USR-00057','2026-06-08','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00057','LEA-00057','USR-00051','2026-06-15','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00058','LEA-00058','USR-00015','2026-06-08','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00059','LEA-00059','USR-00034','2026-06-04','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00060','LEA-00060','USR-00036','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00061','LEA-00061','USR-00026','2026-06-02','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00062','LEA-00062','USR-00019','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00063','LEA-00063','USR-00052','2026-06-30','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00064','LEA-00064','USR-00030','2026-06-16','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00065','LEA-00065','USR-00052','2026-06-01','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00066','LEA-00066','USR-00058','2026-06-11','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00067','LEA-00067','USR-00043','2026-06-06','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00068','LEA-00068','USR-00039','2026-06-27','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00069','LEA-00069','USR-00025','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00070','LEA-00070','USR-00042','2026-06-23','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00071','LEA-00071','USR-00052','2026-06-30','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00072','LEA-00072','USR-00059','2026-06-14','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00073','LEA-00073','USR-00027','2026-06-02','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00074','LEA-00074','USR-00023','2026-06-25','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00075','LEA-00075','USR-00028','2026-06-15','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00076','LEA-00076','USR-00016','2026-06-23','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00077','LEA-00077','USR-00017','2026-06-29','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00078','LEA-00078','USR-00059','2026-06-18','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00079','LEA-00079','USR-00031','2026-06-21','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00080','LEA-00080','USR-00040','2026-06-21','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00081','LEA-00081','USR-00025','2026-06-07','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00082','LEA-00082','USR-00053','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00083','LEA-00083','USR-00043','2026-06-12','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00084','LEA-00084','USR-00056','2026-06-06','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00085','LEA-00085','USR-00034','2026-06-15','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00086','LEA-00086','USR-00048','2026-06-08','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00087','LEA-00087','USR-00034','2026-06-14','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00088','LEA-00088','USR-00042','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00089','LEA-00089','USR-00058','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00090','LEA-00090','USR-00016','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00091','LEA-00091','USR-00040','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00092','LEA-00092','USR-00048','2026-06-16','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00093','LEA-00093','USR-00015','2026-06-12','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00094','LEA-00094','USR-00017','2026-06-25','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00095','LEA-00095','USR-00045','2026-06-06','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00096','LEA-00096','USR-00049','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00097','LEA-00097','USR-00056','2026-06-12','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00098','LEA-00098','USR-00039','2026-06-29','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00099','LEA-00099','USR-00055','2026-06-28','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00100','LEA-00100','USR-00057','2026-06-15','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00101','LEA-00101','USR-00034','2026-06-14','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00102','LEA-00102','USR-00024','2026-06-30','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00103','LEA-00103','USR-00058','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00104','LEA-00104','USR-00044','2026-06-28','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00105','LEA-00105','USR-00038','2026-06-20','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00106','LEA-00106','USR-00051','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00107','LEA-00107','USR-00044','2026-06-30','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00108','LEA-00108','USR-00058','2026-06-30','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00109','LEA-00109','USR-00053','2026-06-23','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00110','LEA-00110','USR-00020','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00111','LEA-00111','USR-00043','2026-06-23','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00112','LEA-00112','USR-00023','2026-06-01','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00113','LEA-00113','USR-00023','2026-06-26','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00114','LEA-00114','USR-00033','2026-06-29','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00115','LEA-00115','USR-00048','2026-06-04','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00116','LEA-00116','USR-00030','2026-06-13','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00117','LEA-00117','USR-00021','2026-06-02','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00118','LEA-00118','USR-00033','2026-06-13','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00119','LEA-00119','USR-00017','2026-06-11','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00120','LEA-00120','USR-00018','2026-06-26','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00121','LEA-00121','USR-00034','2026-06-13','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00122','LEA-00122','USR-00034','2026-06-07','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00123','LEA-00123','USR-00015','2026-06-07','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00124','LEA-00124','USR-00041','2026-06-25','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00125','LEA-00125','USR-00053','2026-06-02','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00126','LEA-00126','USR-00031','2026-06-26','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00127','LEA-00127','USR-00043','2026-06-11','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00128','LEA-00128','USR-00038','2026-06-04','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00129','LEA-00129','USR-00014','2026-06-27','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00130','LEA-00130','USR-00031','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00131','LEA-00131','USR-00026','2026-06-07','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00132','LEA-00132','USR-00015','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00133','LEA-00133','USR-00049','2026-06-04','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00134','LEA-00134','USR-00016','2026-06-24','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00135','LEA-00135','USR-00054','2026-06-19','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00136','LEA-00136','USR-00024','2026-06-23','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00137','LEA-00137','USR-00041','2026-06-14','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00138','LEA-00138','USR-00022','2026-06-04','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00139','LEA-00139','USR-00057','2026-06-19','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00140','LEA-00140','USR-00053','2026-06-23','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00141','LEA-00141','USR-00018','2026-06-18','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00142','LEA-00142','USR-00023','2026-06-24','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00143','LEA-00143','USR-00059','2026-06-03','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00144','LEA-00144','USR-00052','2026-06-24','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00145','LEA-00145','USR-00028','2026-06-16','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00146','LEA-00146','USR-00046','2026-06-11','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00147','LEA-00147','USR-00031','2026-06-14','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00148','LEA-00148','USR-00022','2026-06-15','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00149','LEA-00149','USR-00027','2026-06-21','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00150','LEA-00150','USR-00057','2026-06-12','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00151','LEA-00151','USR-00028','2026-06-01','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00152','LEA-00152','USR-00019','2026-06-21','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00153','LEA-00153','USR-00044','2026-06-07','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00154','LEA-00154','USR-00048','2026-06-24','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00155','LEA-00155','USR-00017','2026-06-26','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00156','LEA-00156','USR-00047','2026-06-19','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00157','LEA-00157','USR-00025','2026-06-13','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00158','LEA-00158','USR-00046','2026-06-25','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00159','LEA-00159','USR-00056','2026-06-05','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00160','LEA-00160','USR-00036','2026-06-20','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00161','LEA-00161','USR-00053','2026-06-15','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00162','LEA-00162','USR-00041','2026-06-30','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00163','LEA-00163','USR-00031','2026-06-07','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00164','LEA-00164','USR-00029','2026-06-12','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00165','LEA-00165','USR-00035','2026-06-19','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00166','LEA-00166','USR-00055','2026-06-09','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00167','LEA-00167','USR-00025','2026-06-08','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00168','LEA-00168','USR-00036','2026-06-01','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00169','LEA-00169','USR-00038','2026-06-26','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00170','LEA-00170','USR-00050','2026-06-08','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00171','LEA-00171','USR-00060','2026-06-28','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00172','LEA-00172','USR-00039','2026-06-14','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00173','LEA-00173','USR-00043','2026-06-28','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00174','LEA-00174','USR-00019','2026-06-26','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00175','LEA-00175','USR-00042','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00176','LEA-00176','USR-00032','2026-06-22','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00177','LEA-00177','USR-00041','2026-06-12','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00178','LEA-00178','USR-00021','2026-06-14','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00179','LEA-00179','USR-00055','2026-06-26','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_notas VALUES('NOT-00180','LEA-00180','USR-00045','2026-06-30','Nota de demostración: revisar información del servicio y confirmar próximos pasos.');
INSERT INTO admin_seguimiento VALUES('SEG-00001','LEA-00002','USR-00052','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00002','LEA-00008','USR-00028','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00003','LEA-00018','USR-00035','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00004','LEA-00023','USR-00041','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00005','LEA-00030','USR-00046','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00006','LEA-00031','USR-00053','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00007','LEA-00034','USR-00023','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00008','LEA-00035','USR-00047','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00009','LEA-00036','USR-00018','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00010','LEA-00042','USR-00060','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00011','LEA-00053','USR-00044','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00012','LEA-00061','USR-00026','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00013','LEA-00070','USR-00042','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00014','LEA-00073','USR-00027','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00015','LEA-00076','USR-00016','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00016','LEA-00082','USR-00053','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00017','LEA-00085','USR-00034','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00018','LEA-00086','USR-00048','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00019','LEA-00087','USR-00034','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00020','LEA-00088','USR-00042','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00021','LEA-00095','USR-00045','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00022','LEA-00096','USR-00049','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00023','LEA-00106','USR-00051','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00024','LEA-00108','USR-00058','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00025','LEA-00114','USR-00033','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00026','LEA-00115','USR-00048','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00027','LEA-00127','USR-00043','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00028','LEA-00130','USR-00031','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00029','LEA-00131','USR-00026','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00030','LEA-00132','USR-00015','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00031','LEA-00141','USR-00018','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00032','LEA-00144','USR-00052','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00033','LEA-00145','USR-00028','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00034','LEA-00149','USR-00027','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00035','LEA-00150','USR-00057','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00036','LEA-00151','USR-00028','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00037','LEA-00152','USR-00019','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00038','LEA-00153','USR-00044','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00039','LEA-00154','USR-00048','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00040','LEA-00158','USR-00046','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00041','LEA-00162','USR-00041','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00042','LEA-00167','USR-00025','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00043','LEA-00174','USR-00019','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00044','LEA-00175','USR-00042','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00045','LEA-00182','USR-00030','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00046','LEA-00185','USR-00060','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00047','LEA-00187','USR-00047','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00048','LEA-00190','USR-00016','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00049','LEA-00192','USR-00015','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00050','LEA-00193','USR-00016','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00051','LEA-00195','USR-00013','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00052','LEA-00203','USR-00048','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00053','LEA-00204','USR-00041','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00054','LEA-00207','USR-00023','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00055','LEA-00212','USR-00055','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00056','LEA-00213','USR-00014','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00057','LEA-00214','USR-00014','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00058','LEA-00235','USR-00060','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00059','LEA-00236','USR-00042','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00060','LEA-00237','USR-00052','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00061','LEA-00243','USR-00034','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00062','LEA-00245','USR-00044','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00063','LEA-00246','USR-00040','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00064','LEA-00248','USR-00024','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00065','LEA-00250','USR-00015','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00066','LEA-00253','USR-00013','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00067','LEA-00254','USR-00028','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00068','LEA-00256','USR-00041','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00069','LEA-00262','USR-00055','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00070','LEA-00263','USR-00022','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00071','LEA-00266','USR-00048','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00072','LEA-00273','USR-00035','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00073','LEA-00280','USR-00054','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00074','LEA-00282','USR-00041','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00075','LEA-00287','USR-00029','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00076','LEA-00293','USR-00051','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00077','LEA-00294','USR-00048','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00078','LEA-00299','USR-00039','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00079','LEA-00305','USR-00055','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00080','LEA-00309','USR-00054','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00081','LEA-00319','USR-00056','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00082','LEA-00321','USR-00033','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00083','LEA-00323','USR-00019','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00084','LEA-00328','USR-00049','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00085','LEA-00329','USR-00035','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00086','LEA-00330','USR-00022','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00087','LEA-00334','USR-00024','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00088','LEA-00336','USR-00048','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00089','LEA-00338','USR-00018','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00090','LEA-00357','USR-00037','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00091','LEA-00360','USR-00045','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00092','LEA-00362','USR-00013','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00093','LEA-00363','USR-00030','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00094','LEA-00364','USR-00013','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00095','LEA-00373','USR-00048','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00096','LEA-00375','USR-00038','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00097','LEA-00376','USR-00032','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00098','LEA-00381','USR-00056','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00099','LEA-00383','USR-00033','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00100','LEA-00386','USR-00037','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00101','LEA-00387','USR-00056','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00102','LEA-00394','USR-00039','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00103','LEA-00400','USR-00060','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00104','LEA-00404','USR-00055','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00105','LEA-00405','USR-00029','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00106','LEA-00410','USR-00016','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00107','LEA-00416','USR-00052','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00108','LEA-00424','USR-00019','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00109','LEA-00433','USR-00024','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00110','LEA-00435','USR-00051','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00111','LEA-00441','USR-00049','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00112','LEA-00443','USR-00049','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00113','LEA-00444','USR-00059','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00114','LEA-00445','USR-00045','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00115','LEA-00451','USR-00030','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00116','LEA-00452','USR-00037','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00117','LEA-00453','USR-00040','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00118','LEA-00454','USR-00021','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00119','LEA-00456','USR-00051','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_seguimiento VALUES('SEG-00120','LEA-00457','USR-00018','2026-11-30','Revisar solicitud y disponibilidad','pendiente');
INSERT INTO admin_documento_versiones VALUES('EXP-00001-DOC-1-V1','EXP-00001-DOC-1',1,'USR-00002','2026-06-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00001-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00001-DOC-2-V1','EXP-00001-DOC-2',1,'USR-00002','2026-06-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00002-DOC-1-V1','EXP-00002-DOC-1',1,'USR-00002','2026-06-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00002-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00002-DOC-2-V1','EXP-00002-DOC-2',1,'USR-00002','2026-06-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00003-DOC-1-V1','EXP-00003-DOC-1',1,'USR-00002','2026-06-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00003-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00003-DOC-2-V1','EXP-00003-DOC-2',1,'USR-00002','2026-06-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00003-DOC-3-V1','EXP-00003-DOC-3',1,'USR-00002','2026-06-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00003-DOC-4-V1','EXP-00003-DOC-4',1,'USR-00002','2026-06-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00004-DOC-1-V1','EXP-00004-DOC-1',1,'USR-00002','2026-06-08','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00004-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00004-DOC-2-V1','EXP-00004-DOC-2',1,'USR-00002','2026-06-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00004-DOC-3-V1','EXP-00004-DOC-3',1,'USR-00002','2026-06-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00005-DOC-1-V1','EXP-00005-DOC-1',1,'USR-00002','2026-06-07','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00005-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00005-DOC-2-V1','EXP-00005-DOC-2',1,'USR-00002','2026-06-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00005-DOC-3-V1','EXP-00005-DOC-3',1,'USR-00002','2026-06-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00006-DOC-1-V1','EXP-00006-DOC-1',1,'USR-00002','2026-06-19','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00006-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00006-DOC-2-V1','EXP-00006-DOC-2',1,'USR-00002','2026-06-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00007-DOC-1-V1','EXP-00007-DOC-1',1,'USR-00002','2026-06-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00007-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00007-DOC-2-V1','EXP-00007-DOC-2',1,'USR-00002','2026-06-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00008-DOC-1-V1','EXP-00008-DOC-1',1,'USR-00002','2026-06-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00008-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00008-DOC-2-V1','EXP-00008-DOC-2',1,'USR-00002','2026-06-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00008-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00008-DOC-3-V1','EXP-00008-DOC-3',1,'USR-00002','2026-06-08','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00008-DOC-3
Tipo: Justificante
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00009-DOC-1-V1','EXP-00009-DOC-1',1,'USR-00002','2026-06-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00009-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00009-DOC-2-V1','EXP-00009-DOC-2',1,'USR-00002','2026-06-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00010-DOC-1-V1','EXP-00010-DOC-1',1,'USR-00002','2026-06-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00010-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00010-DOC-2-V1','EXP-00010-DOC-2',1,'USR-00002','2026-06-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00010-DOC-3-V1','EXP-00010-DOC-3',1,'USR-00002','2026-06-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00010-DOC-4-V1','EXP-00010-DOC-4',1,'USR-00002','2026-06-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00011-DOC-1-V1','EXP-00011-DOC-1',1,'USR-00002','2026-06-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00011-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00011-DOC-2-V1','EXP-00011-DOC-2',1,'USR-00002','2026-06-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00012-DOC-1-V1','EXP-00012-DOC-1',1,'USR-00002','2026-06-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00012-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00012-DOC-2-V1','EXP-00012-DOC-2',1,'USR-00002','2026-06-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00012-DOC-3-V1','EXP-00012-DOC-3',1,'USR-00002','2026-06-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00013-DOC-1-V1','EXP-00013-DOC-1',1,'USR-00002','2026-06-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00013-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00013-DOC-2-V1','EXP-00013-DOC-2',1,'USR-00002','2026-06-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00014-DOC-1-V1','EXP-00014-DOC-1',1,'USR-00002','2026-06-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00014-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00014-DOC-2-V1','EXP-00014-DOC-2',1,'USR-00002','2026-06-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00014-DOC-3-V1','EXP-00014-DOC-3',1,'USR-00002','2026-06-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00015-DOC-1-V1','EXP-00015-DOC-1',1,'USR-00002','2026-06-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00015-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00015-DOC-2-V1','EXP-00015-DOC-2',1,'USR-00002','2026-06-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00016-DOC-1-V1','EXP-00016-DOC-1',1,'USR-00002','2026-06-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00016-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00016-DOC-2-V1','EXP-00016-DOC-2',1,'USR-00002','2026-06-25',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00016-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00016-DOC-3-V1','EXP-00016-DOC-3',1,'USR-00002','2026-06-25','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00016-DOC-3
Tipo: Justificante
Fecha: 2026-06-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00017-DOC-1-V1','EXP-00017-DOC-1',1,'USR-00002','2026-06-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00017-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00017-DOC-2-V1','EXP-00017-DOC-2',1,'USR-00002','2026-06-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00017-DOC-3-V1','EXP-00017-DOC-3',1,'USR-00002','2026-06-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00018-DOC-1-V1','EXP-00018-DOC-1',1,'USR-00002','2026-06-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00018-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00018-DOC-2-V1','EXP-00018-DOC-2',1,'USR-00002','2026-06-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00018-DOC-3-V1','EXP-00018-DOC-3',1,'USR-00002','2026-06-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00019-DOC-1-V1','EXP-00019-DOC-1',1,'USR-00002','2026-06-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00019-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00019-DOC-2-V1','EXP-00019-DOC-2',1,'USR-00002','2026-06-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00020-DOC-1-V1','EXP-00020-DOC-1',1,'USR-00002','2026-06-08','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00020-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00020-DOC-2-V1','EXP-00020-DOC-2',1,'USR-00002','2026-06-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00020-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00020-DOC-3-V1','EXP-00020-DOC-3',1,'USR-00002','2026-06-08',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00020-DOC-3
Tipo: Justificante
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00020-DOC-4-V1','EXP-00020-DOC-4',1,'USR-00002','2026-06-08','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00020-DOC-4
Tipo: Formulario
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00021-DOC-1-V1','EXP-00021-DOC-1',1,'USR-00002','2026-06-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00021-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00021-DOC-2-V1','EXP-00021-DOC-2',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00022-DOC-1-V1','EXP-00022-DOC-1',1,'USR-00002','2026-06-08','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00022-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00022-DOC-2-V1','EXP-00022-DOC-2',1,'USR-00002','2026-06-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00022-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00022-DOC-3-V1','EXP-00022-DOC-3',1,'USR-00002','2026-06-08',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00022-DOC-3
Tipo: Justificante
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00023-DOC-1-V1','EXP-00023-DOC-1',1,'USR-00002','2026-06-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00023-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00023-DOC-2-V1','EXP-00023-DOC-2',1,'USR-00002','2026-06-04',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00023-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00024-DOC-1-V1','EXP-00024-DOC-1',1,'USR-00002','2026-06-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00024-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00024-DOC-2-V1','EXP-00024-DOC-2',1,'USR-00002','2026-06-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00024-DOC-3-V1','EXP-00024-DOC-3',1,'USR-00002','2026-06-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00025-DOC-1-V1','EXP-00025-DOC-1',1,'USR-00002','2026-06-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00025-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00025-DOC-2-V1','EXP-00025-DOC-2',1,'USR-00002','2026-06-22','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00025-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00025-DOC-3-V1','EXP-00025-DOC-3',1,'USR-00002','2026-06-22',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00025-DOC-3
Tipo: Justificante
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00026-DOC-1-V1','EXP-00026-DOC-1',1,'USR-00002','2026-06-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00026-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00026-DOC-2-V1','EXP-00026-DOC-2',1,'USR-00002','2026-06-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00027-DOC-1-V1','EXP-00027-DOC-1',1,'USR-00002','2026-06-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00027-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00027-DOC-2-V1','EXP-00027-DOC-2',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00027-DOC-3-V1','EXP-00027-DOC-3',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00027-DOC-4-V1','EXP-00027-DOC-4',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00028-DOC-1-V1','EXP-00028-DOC-1',1,'USR-00002','2026-06-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00028-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00028-DOC-2-V1','EXP-00028-DOC-2',1,'USR-00002','2026-06-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00028-DOC-3-V1','EXP-00028-DOC-3',1,'USR-00002','2026-06-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00029-DOC-1-V1','EXP-00029-DOC-1',1,'USR-00002','2026-06-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00029-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00029-DOC-2-V1','EXP-00029-DOC-2',1,'USR-00002','2026-06-21','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00029-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00029-DOC-3-V1','EXP-00029-DOC-3',1,'USR-00002','2026-06-21',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00029-DOC-3
Tipo: Justificante
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00030-DOC-1-V1','EXP-00030-DOC-1',1,'USR-00002','2026-06-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00030-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00030-DOC-2-V1','EXP-00030-DOC-2',1,'USR-00002','2026-06-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00030-DOC-3-V1','EXP-00030-DOC-3',1,'USR-00002','2026-06-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00031-DOC-1-V1','EXP-00031-DOC-1',1,'USR-00002','2026-06-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00031-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00031-DOC-2-V1','EXP-00031-DOC-2',1,'USR-00002','2026-06-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00031-DOC-3-V1','EXP-00031-DOC-3',1,'USR-00002','2026-06-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00031-DOC-4-V1','EXP-00031-DOC-4',1,'USR-00002','2026-06-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00032-DOC-1-V1','EXP-00032-DOC-1',1,'USR-00002','2026-06-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00032-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00032-DOC-2-V1','EXP-00032-DOC-2',1,'USR-00002','2026-06-03',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00032-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00033-DOC-1-V1','EXP-00033-DOC-1',1,'USR-00002','2026-06-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00033-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00033-DOC-2-V1','EXP-00033-DOC-2',1,'USR-00002','2026-06-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00034-DOC-1-V1','EXP-00034-DOC-1',1,'USR-00002','2026-06-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00034-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00034-DOC-2-V1','EXP-00034-DOC-2',1,'USR-00002','2026-06-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00034-DOC-3-V1','EXP-00034-DOC-3',1,'USR-00002','2026-06-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00034-DOC-4-V1','EXP-00034-DOC-4',1,'USR-00002','2026-06-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00035-DOC-1-V1','EXP-00035-DOC-1',1,'USR-00002','2026-06-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00035-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00035-DOC-2-V1','EXP-00035-DOC-2',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00035-DOC-3-V1','EXP-00035-DOC-3',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00036-DOC-1-V1','EXP-00036-DOC-1',1,'USR-00002','2026-06-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00036-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00036-DOC-2-V1','EXP-00036-DOC-2',1,'USR-00002','2026-06-30','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00036-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00036-DOC-3-V1','EXP-00036-DOC-3',1,'USR-00002','2026-06-30',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00036-DOC-3
Tipo: Justificante
Fecha: 2026-06-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00036-DOC-4-V1','EXP-00036-DOC-4',1,'USR-00002','2026-06-30',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00036-DOC-4
Tipo: Formulario
Fecha: 2026-06-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00037-DOC-1-V1','EXP-00037-DOC-1',1,'USR-00002','2026-06-22','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00037-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00037-DOC-2-V1','EXP-00037-DOC-2',1,'USR-00002','2026-06-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00037-DOC-3-V1','EXP-00037-DOC-3',1,'USR-00002','2026-06-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00037-DOC-4-V1','EXP-00037-DOC-4',1,'USR-00002','2026-06-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00038-DOC-1-V1','EXP-00038-DOC-1',1,'USR-00002','2026-06-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00038-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00038-DOC-2-V1','EXP-00038-DOC-2',1,'USR-00002','2026-06-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00039-DOC-1-V1','EXP-00039-DOC-1',1,'USR-00002','2026-06-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00039-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00039-DOC-2-V1','EXP-00039-DOC-2',1,'USR-00002','2026-06-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00040-DOC-1-V1','EXP-00040-DOC-1',1,'USR-00002','2026-06-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00040-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00040-DOC-2-V1','EXP-00040-DOC-2',1,'USR-00002','2026-06-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00040-DOC-3-V1','EXP-00040-DOC-3',1,'USR-00002','2026-06-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00040-DOC-4-V1','EXP-00040-DOC-4',1,'USR-00002','2026-06-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00041-DOC-1-V1','EXP-00041-DOC-1',1,'USR-00002','2026-06-02','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00041-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00041-DOC-2-V1','EXP-00041-DOC-2',1,'USR-00002','2026-06-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00041-DOC-3-V1','EXP-00041-DOC-3',1,'USR-00002','2026-06-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00041-DOC-4-V1','EXP-00041-DOC-4',1,'USR-00002','2026-06-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00042-DOC-1-V1','EXP-00042-DOC-1',1,'USR-00002','2026-06-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00042-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00042-DOC-2-V1','EXP-00042-DOC-2',1,'USR-00002','2026-06-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00042-DOC-3-V1','EXP-00042-DOC-3',1,'USR-00002','2026-06-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00043-DOC-1-V1','EXP-00043-DOC-1',1,'USR-00002','2026-06-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00043-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00043-DOC-2-V1','EXP-00043-DOC-2',1,'USR-00002','2026-06-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00044-DOC-1-V1','EXP-00044-DOC-1',1,'USR-00002','2026-06-19','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00044-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00044-DOC-2-V1','EXP-00044-DOC-2',1,'USR-00002','2026-06-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00044-DOC-3-V1','EXP-00044-DOC-3',1,'USR-00002','2026-06-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00044-DOC-4-V1','EXP-00044-DOC-4',1,'USR-00002','2026-06-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00045-DOC-1-V1','EXP-00045-DOC-1',1,'USR-00002','2026-06-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00045-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00045-DOC-2-V1','EXP-00045-DOC-2',1,'USR-00002','2026-06-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00046-DOC-1-V1','EXP-00046-DOC-1',1,'USR-00002','2026-06-14','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00046-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00046-DOC-2-V1','EXP-00046-DOC-2',1,'USR-00002','2026-06-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00047-DOC-1-V1','EXP-00047-DOC-1',1,'USR-00002','2026-06-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00047-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00047-DOC-2-V1','EXP-00047-DOC-2',1,'USR-00002','2026-06-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00047-DOC-3-V1','EXP-00047-DOC-3',1,'USR-00002','2026-06-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00048-DOC-1-V1','EXP-00048-DOC-1',1,'USR-00002','2026-06-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00048-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00048-DOC-2-V1','EXP-00048-DOC-2',1,'USR-00002','2026-06-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00049-DOC-1-V1','EXP-00049-DOC-1',1,'USR-00002','2026-06-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00049-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00049-DOC-2-V1','EXP-00049-DOC-2',1,'USR-00002','2026-06-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00050-DOC-1-V1','EXP-00050-DOC-1',1,'USR-00002','2026-06-15','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00050-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00050-DOC-2-V1','EXP-00050-DOC-2',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00050-DOC-3-V1','EXP-00050-DOC-3',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00051-DOC-1-V1','EXP-00051-DOC-1',1,'USR-00002','2026-06-07','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00051-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00051-DOC-2-V1','EXP-00051-DOC-2',1,'USR-00002','2026-06-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00051-DOC-3-V1','EXP-00051-DOC-3',1,'USR-00002','2026-06-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00051-DOC-4-V1','EXP-00051-DOC-4',1,'USR-00002','2026-06-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00052-DOC-1-V1','EXP-00052-DOC-1',1,'USR-00002','2026-06-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00052-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00052-DOC-2-V1','EXP-00052-DOC-2',1,'USR-00002','2026-06-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00052-DOC-3-V1','EXP-00052-DOC-3',1,'USR-00002','2026-06-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00053-DOC-1-V1','EXP-00053-DOC-1',1,'USR-00002','2026-06-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00053-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00053-DOC-2-V1','EXP-00053-DOC-2',1,'USR-00002','2026-06-09',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00053-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00053-DOC-3-V1','EXP-00053-DOC-3',1,'USR-00002','2026-06-09','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00053-DOC-3
Tipo: Justificante
Fecha: 2026-06-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00054-DOC-1-V1','EXP-00054-DOC-1',1,'USR-00002','2026-06-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00054-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00054-DOC-2-V1','EXP-00054-DOC-2',1,'USR-00002','2026-06-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00054-DOC-3-V1','EXP-00054-DOC-3',1,'USR-00002','2026-06-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00055-DOC-1-V1','EXP-00055-DOC-1',1,'USR-00002','2026-06-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00055-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00055-DOC-2-V1','EXP-00055-DOC-2',1,'USR-00002','2026-06-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00055-DOC-3-V1','EXP-00055-DOC-3',1,'USR-00002','2026-06-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00055-DOC-4-V1','EXP-00055-DOC-4',1,'USR-00002','2026-06-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00056-DOC-1-V1','EXP-00056-DOC-1',1,'USR-00002','2026-06-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00056-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00056-DOC-2-V1','EXP-00056-DOC-2',1,'USR-00002','2026-06-22','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00056-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00056-DOC-3-V1','EXP-00056-DOC-3',1,'USR-00002','2026-06-22',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00056-DOC-3
Tipo: Justificante
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00057-DOC-1-V1','EXP-00057-DOC-1',1,'USR-00002','2026-06-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00057-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00057-DOC-2-V1','EXP-00057-DOC-2',1,'USR-00002','2026-06-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00058-DOC-1-V1','EXP-00058-DOC-1',1,'USR-00002','2026-06-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00058-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00058-DOC-2-V1','EXP-00058-DOC-2',1,'USR-00002','2026-06-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00058-DOC-3-V1','EXP-00058-DOC-3',1,'USR-00002','2026-06-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00058-DOC-4-V1','EXP-00058-DOC-4',1,'USR-00002','2026-06-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00059-DOC-1-V1','EXP-00059-DOC-1',1,'USR-00002','2026-06-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00059-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00059-DOC-2-V1','EXP-00059-DOC-2',1,'USR-00002','2026-06-26','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00059-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00060-DOC-1-V1','EXP-00060-DOC-1',1,'USR-00002','2026-06-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00060-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00060-DOC-2-V1','EXP-00060-DOC-2',1,'USR-00002','2026-06-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00061-DOC-1-V1','EXP-00061-DOC-1',1,'USR-00002','2026-06-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00061-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00061-DOC-2-V1','EXP-00061-DOC-2',1,'USR-00002','2026-06-27',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00061-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00061-DOC-3-V1','EXP-00061-DOC-3',1,'USR-00002','2026-06-27',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00061-DOC-3
Tipo: Justificante
Fecha: 2026-06-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00062-DOC-1-V1','EXP-00062-DOC-1',1,'USR-00002','2026-06-19','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00062-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00062-DOC-2-V1','EXP-00062-DOC-2',1,'USR-00002','2026-06-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00063-DOC-1-V1','EXP-00063-DOC-1',1,'USR-00002','2026-06-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00063-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00063-DOC-2-V1','EXP-00063-DOC-2',1,'USR-00002','2026-06-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00063-DOC-3-V1','EXP-00063-DOC-3',1,'USR-00002','2026-06-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00063-DOC-4-V1','EXP-00063-DOC-4',1,'USR-00002','2026-06-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00064-DOC-1-V1','EXP-00064-DOC-1',1,'USR-00002','2026-06-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00064-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00064-DOC-2-V1','EXP-00064-DOC-2',1,'USR-00002','2026-06-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00065-DOC-1-V1','EXP-00065-DOC-1',1,'USR-00002','2026-06-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00065-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00065-DOC-2-V1','EXP-00065-DOC-2',1,'USR-00002','2026-06-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00065-DOC-3-V1','EXP-00065-DOC-3',1,'USR-00002','2026-06-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00066-DOC-1-V1','EXP-00066-DOC-1',1,'USR-00002','2026-06-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00066-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00066-DOC-2-V1','EXP-00066-DOC-2',1,'USR-00002','2026-06-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00066-DOC-3-V1','EXP-00066-DOC-3',1,'USR-00002','2026-06-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00066-DOC-4-V1','EXP-00066-DOC-4',1,'USR-00002','2026-06-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00067-DOC-1-V1','EXP-00067-DOC-1',1,'USR-00002','2026-06-01','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00067-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00067-DOC-2-V1','EXP-00067-DOC-2',1,'USR-00002','2026-06-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00068-DOC-1-V1','EXP-00068-DOC-1',1,'USR-00002','2026-06-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00068-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00068-DOC-2-V1','EXP-00068-DOC-2',1,'USR-00002','2026-06-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00068-DOC-3-V1','EXP-00068-DOC-3',1,'USR-00002','2026-06-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00069-DOC-1-V1','EXP-00069-DOC-1',1,'USR-00002','2026-06-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00069-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00069-DOC-2-V1','EXP-00069-DOC-2',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00069-DOC-3-V1','EXP-00069-DOC-3',1,'USR-00002','2026-06-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00070-DOC-1-V1','EXP-00070-DOC-1',1,'USR-00002','2026-06-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00070-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00070-DOC-2-V1','EXP-00070-DOC-2',1,'USR-00002','2026-06-19','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00070-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00071-DOC-1-V1','EXP-00071-DOC-1',1,'USR-00002','2026-06-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00071-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00071-DOC-2-V1','EXP-00071-DOC-2',1,'USR-00002','2026-06-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00072-DOC-1-V1','EXP-00072-DOC-1',1,'USR-00002','2026-06-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00072-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00072-DOC-2-V1','EXP-00072-DOC-2',1,'USR-00002','2026-06-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00073-DOC-1-V1','EXP-00073-DOC-1',1,'USR-00002','2026-06-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00073-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00073-DOC-2-V1','EXP-00073-DOC-2',1,'USR-00002','2026-06-24','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00073-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00074-DOC-1-V1','EXP-00074-DOC-1',1,'USR-00002','2026-06-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00074-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00074-DOC-2-V1','EXP-00074-DOC-2',1,'USR-00002','2026-06-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00074-DOC-3-V1','EXP-00074-DOC-3',1,'USR-00002','2026-06-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00075-DOC-1-V1','EXP-00075-DOC-1',1,'USR-00002','2026-06-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00075-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00075-DOC-2-V1','EXP-00075-DOC-2',1,'USR-00002','2026-06-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00075-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00075-DOC-3-V1','EXP-00075-DOC-3',1,'USR-00002','2026-06-08','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00075-DOC-3
Tipo: Justificante
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00075-DOC-4-V1','EXP-00075-DOC-4',1,'USR-00002','2026-06-08',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00075-DOC-4
Tipo: Formulario
Fecha: 2026-06-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00076-DOC-1-V1','EXP-00076-DOC-1',1,'USR-00002','2026-06-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00076-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00076-DOC-2-V1','EXP-00076-DOC-2',1,'USR-00002','2026-06-29','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00076-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00077-DOC-1-V1','EXP-00077-DOC-1',1,'USR-00002','2026-06-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00077-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00077-DOC-2-V1','EXP-00077-DOC-2',1,'USR-00002','2026-06-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00077-DOC-3-V1','EXP-00077-DOC-3',1,'USR-00002','2026-06-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00078-DOC-1-V1','EXP-00078-DOC-1',1,'USR-00002','2026-06-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00078-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00078-DOC-2-V1','EXP-00078-DOC-2',1,'USR-00002','2026-06-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00079-DOC-1-V1','EXP-00079-DOC-1',1,'USR-00002','2026-06-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00079-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00079-DOC-2-V1','EXP-00079-DOC-2',1,'USR-00002','2026-06-27',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00079-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00080-DOC-1-V1','EXP-00080-DOC-1',1,'USR-00002','2026-06-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00080-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00080-DOC-2-V1','EXP-00080-DOC-2',1,'USR-00002','2026-06-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00081-DOC-1-V1','EXP-00081-DOC-1',1,'USR-00002','2026-06-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00081-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00081-DOC-2-V1','EXP-00081-DOC-2',1,'USR-00002','2026-06-05',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00081-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00081-DOC-3-V1','EXP-00081-DOC-3',1,'USR-00002','2026-06-05','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00081-DOC-3
Tipo: Justificante
Fecha: 2026-06-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00081-DOC-4-V1','EXP-00081-DOC-4',1,'USR-00002','2026-06-05',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00081-DOC-4
Tipo: Formulario
Fecha: 2026-06-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00082-DOC-1-V1','EXP-00082-DOC-1',1,'USR-00002','2026-06-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00082-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00082-DOC-2-V1','EXP-00082-DOC-2',1,'USR-00002','2026-06-04','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00082-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00082-DOC-3-V1','EXP-00082-DOC-3',1,'USR-00002','2026-06-04',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00082-DOC-3
Tipo: Justificante
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00082-DOC-4-V1','EXP-00082-DOC-4',1,'USR-00002','2026-06-04',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00082-DOC-4
Tipo: Formulario
Fecha: 2026-06-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00083-DOC-1-V1','EXP-00083-DOC-1',1,'USR-00002','2026-06-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00083-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00083-DOC-2-V1','EXP-00083-DOC-2',1,'USR-00002','2026-06-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00083-DOC-3-V1','EXP-00083-DOC-3',1,'USR-00002','2026-06-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00083-DOC-4-V1','EXP-00083-DOC-4',1,'USR-00002','2026-06-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00084-DOC-1-V1','EXP-00084-DOC-1',1,'USR-00002','2026-06-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00084-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00084-DOC-2-V1','EXP-00084-DOC-2',1,'USR-00002','2026-06-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00084-DOC-3-V1','EXP-00084-DOC-3',1,'USR-00002','2026-06-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00084-DOC-4-V1','EXP-00084-DOC-4',1,'USR-00002','2026-06-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00085-DOC-1-V1','EXP-00085-DOC-1',1,'USR-00002','2026-06-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00085-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00085-DOC-2-V1','EXP-00085-DOC-2',1,'USR-00002','2026-06-12','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00085-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00085-DOC-3-V1','EXP-00085-DOC-3',1,'USR-00002','2026-06-12',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00085-DOC-3
Tipo: Justificante
Fecha: 2026-06-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00086-DOC-1-V1','EXP-00086-DOC-1',1,'USR-00002','2026-06-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00086-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00086-DOC-2-V1','EXP-00086-DOC-2',1,'USR-00002','2026-06-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00086-DOC-3-V1','EXP-00086-DOC-3',1,'USR-00002','2026-06-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00087-DOC-1-V1','EXP-00087-DOC-1',1,'USR-00002','2026-06-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00087-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00087-DOC-2-V1','EXP-00087-DOC-2',1,'USR-00002','2026-06-30','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00087-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00087-DOC-3-V1','EXP-00087-DOC-3',1,'USR-00002','2026-06-30',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00087-DOC-3
Tipo: Justificante
Fecha: 2026-06-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00088-DOC-1-V1','EXP-00088-DOC-1',1,'USR-00002','2026-06-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00088-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00088-DOC-2-V1','EXP-00088-DOC-2',1,'USR-00002','2026-06-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00088-DOC-3-V1','EXP-00088-DOC-3',1,'USR-00002','2026-06-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00089-DOC-1-V1','EXP-00089-DOC-1',1,'USR-00002','2026-06-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00089-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00089-DOC-2-V1','EXP-00089-DOC-2',1,'USR-00002','2026-06-21','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00089-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00089-DOC-3-V1','EXP-00089-DOC-3',1,'USR-00002','2026-06-21',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00089-DOC-3
Tipo: Justificante
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00089-DOC-4-V1','EXP-00089-DOC-4',1,'USR-00002','2026-06-21',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00089-DOC-4
Tipo: Formulario
Fecha: 2026-06-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00090-DOC-1-V1','EXP-00090-DOC-1',1,'USR-00002','2026-06-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00090-DOC-1
Tipo: Documento de identidad
Fecha: 2026-06-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00090-DOC-2-V1','EXP-00090-DOC-2',1,'USR-00002','2026-06-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00090-DOC-3-V1','EXP-00090-DOC-3',1,'USR-00002','2026-06-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00090-DOC-4-V1','EXP-00090-DOC-4',1,'USR-00002','2026-06-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00091-DOC-1-V1','EXP-00091-DOC-1',1,'USR-00002','2026-07-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00091-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00091-DOC-2-V1','EXP-00091-DOC-2',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00091-DOC-3-V1','EXP-00091-DOC-3',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00091-DOC-4-V1','EXP-00091-DOC-4',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00092-DOC-1-V1','EXP-00092-DOC-1',1,'USR-00002','2026-07-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00092-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00092-DOC-2-V1','EXP-00092-DOC-2',1,'USR-00002','2026-07-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00092-DOC-3-V1','EXP-00092-DOC-3',1,'USR-00002','2026-07-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00092-DOC-4-V1','EXP-00092-DOC-4',1,'USR-00002','2026-07-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00093-DOC-1-V1','EXP-00093-DOC-1',1,'USR-00002','2026-07-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00093-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00093-DOC-2-V1','EXP-00093-DOC-2',1,'USR-00002','2026-07-17',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00093-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00093-DOC-3-V1','EXP-00093-DOC-3',1,'USR-00002','2026-07-17',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00093-DOC-3
Tipo: Justificante
Fecha: 2026-07-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00093-DOC-4-V1','EXP-00093-DOC-4',1,'USR-00002','2026-07-17','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00093-DOC-4
Tipo: Formulario
Fecha: 2026-07-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00094-DOC-1-V1','EXP-00094-DOC-1',1,'USR-00002','2026-07-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00094-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00094-DOC-2-V1','EXP-00094-DOC-2',1,'USR-00002','2026-07-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00094-DOC-3-V1','EXP-00094-DOC-3',1,'USR-00002','2026-07-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00095-DOC-1-V1','EXP-00095-DOC-1',1,'USR-00002','2026-07-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00095-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00095-DOC-2-V1','EXP-00095-DOC-2',1,'USR-00002','2026-07-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00095-DOC-3-V1','EXP-00095-DOC-3',1,'USR-00002','2026-07-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00096-DOC-1-V1','EXP-00096-DOC-1',1,'USR-00002','2026-07-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00096-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00096-DOC-2-V1','EXP-00096-DOC-2',1,'USR-00002','2026-07-14',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00096-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00097-DOC-1-V1','EXP-00097-DOC-1',1,'USR-00002','2026-07-07','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00097-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00097-DOC-2-V1','EXP-00097-DOC-2',1,'USR-00002','2026-07-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00098-DOC-1-V1','EXP-00098-DOC-1',1,'USR-00002','2026-07-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00098-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00098-DOC-2-V1','EXP-00098-DOC-2',1,'USR-00002','2026-07-13','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00098-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00098-DOC-3-V1','EXP-00098-DOC-3',1,'USR-00002','2026-07-13',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00098-DOC-3
Tipo: Justificante
Fecha: 2026-07-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00099-DOC-1-V1','EXP-00099-DOC-1',1,'USR-00002','2026-07-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00099-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00099-DOC-2-V1','EXP-00099-DOC-2',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00099-DOC-3-V1','EXP-00099-DOC-3',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00099-DOC-4-V1','EXP-00099-DOC-4',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00100-DOC-1-V1','EXP-00100-DOC-1',1,'USR-00002','2026-07-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00100-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00100-DOC-2-V1','EXP-00100-DOC-2',1,'USR-00002','2026-07-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00100-DOC-3-V1','EXP-00100-DOC-3',1,'USR-00002','2026-07-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00101-DOC-1-V1','EXP-00101-DOC-1',1,'USR-00002','2026-07-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00101-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00101-DOC-2-V1','EXP-00101-DOC-2',1,'USR-00002','2026-07-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00101-DOC-3-V1','EXP-00101-DOC-3',1,'USR-00002','2026-07-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00102-DOC-1-V1','EXP-00102-DOC-1',1,'USR-00002','2026-07-06','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00102-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00102-DOC-2-V1','EXP-00102-DOC-2',1,'USR-00002','2026-07-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00102-DOC-3-V1','EXP-00102-DOC-3',1,'USR-00002','2026-07-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00103-DOC-1-V1','EXP-00103-DOC-1',1,'USR-00002','2026-07-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00103-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00103-DOC-2-V1','EXP-00103-DOC-2',1,'USR-00002','2026-07-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00103-DOC-3-V1','EXP-00103-DOC-3',1,'USR-00002','2026-07-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00103-DOC-4-V1','EXP-00103-DOC-4',1,'USR-00002','2026-07-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00104-DOC-1-V1','EXP-00104-DOC-1',1,'USR-00002','2026-07-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00104-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00104-DOC-2-V1','EXP-00104-DOC-2',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00104-DOC-3-V1','EXP-00104-DOC-3',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00105-DOC-1-V1','EXP-00105-DOC-1',1,'USR-00002','2026-07-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00105-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00105-DOC-2-V1','EXP-00105-DOC-2',1,'USR-00002','2026-07-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00105-DOC-3-V1','EXP-00105-DOC-3',1,'USR-00002','2026-07-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00106-DOC-1-V1','EXP-00106-DOC-1',1,'USR-00002','2026-07-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00106-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00106-DOC-2-V1','EXP-00106-DOC-2',1,'USR-00002','2026-07-06',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00106-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00106-DOC-3-V1','EXP-00106-DOC-3',1,'USR-00002','2026-07-06','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00106-DOC-3
Tipo: Justificante
Fecha: 2026-07-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00107-DOC-1-V1','EXP-00107-DOC-1',1,'USR-00002','2026-07-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00107-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00107-DOC-2-V1','EXP-00107-DOC-2',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00107-DOC-3-V1','EXP-00107-DOC-3',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00107-DOC-4-V1','EXP-00107-DOC-4',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00108-DOC-1-V1','EXP-00108-DOC-1',1,'USR-00002','2026-07-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00108-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00108-DOC-2-V1','EXP-00108-DOC-2',1,'USR-00002','2026-07-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00108-DOC-3-V1','EXP-00108-DOC-3',1,'USR-00002','2026-07-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00109-DOC-1-V1','EXP-00109-DOC-1',1,'USR-00002','2026-07-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00109-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00109-DOC-2-V1','EXP-00109-DOC-2',1,'USR-00002','2026-07-27','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00109-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00109-DOC-3-V1','EXP-00109-DOC-3',1,'USR-00002','2026-07-27',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00109-DOC-3
Tipo: Justificante
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00109-DOC-4-V1','EXP-00109-DOC-4',1,'USR-00002','2026-07-27',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00109-DOC-4
Tipo: Formulario
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00110-DOC-1-V1','EXP-00110-DOC-1',1,'USR-00002','2026-07-13','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00110-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00110-DOC-2-V1','EXP-00110-DOC-2',1,'USR-00002','2026-07-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00111-DOC-1-V1','EXP-00111-DOC-1',1,'USR-00002','2026-07-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00111-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00111-DOC-2-V1','EXP-00111-DOC-2',1,'USR-00002','2026-07-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00111-DOC-3-V1','EXP-00111-DOC-3',1,'USR-00002','2026-07-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00112-DOC-1-V1','EXP-00112-DOC-1',1,'USR-00002','2026-07-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00112-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00112-DOC-2-V1','EXP-00112-DOC-2',1,'USR-00002','2026-07-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00112-DOC-3-V1','EXP-00112-DOC-3',1,'USR-00002','2026-07-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00112-DOC-4-V1','EXP-00112-DOC-4',1,'USR-00002','2026-07-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00113-DOC-1-V1','EXP-00113-DOC-1',1,'USR-00002','2026-07-23','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00113-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00113-DOC-2-V1','EXP-00113-DOC-2',1,'USR-00002','2026-07-23',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00113-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00114-DOC-1-V1','EXP-00114-DOC-1',1,'USR-00002','2026-07-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00114-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00114-DOC-2-V1','EXP-00114-DOC-2',1,'USR-00002','2026-07-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00114-DOC-3-V1','EXP-00114-DOC-3',1,'USR-00002','2026-07-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00114-DOC-4-V1','EXP-00114-DOC-4',1,'USR-00002','2026-07-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00115-DOC-1-V1','EXP-00115-DOC-1',1,'USR-00002','2026-07-29','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00115-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00115-DOC-2-V1','EXP-00115-DOC-2',1,'USR-00002','2026-07-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00115-DOC-3-V1','EXP-00115-DOC-3',1,'USR-00002','2026-07-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00116-DOC-1-V1','EXP-00116-DOC-1',1,'USR-00002','2026-07-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00116-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00116-DOC-2-V1','EXP-00116-DOC-2',1,'USR-00002','2026-07-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00116-DOC-3-V1','EXP-00116-DOC-3',1,'USR-00002','2026-07-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00117-DOC-1-V1','EXP-00117-DOC-1',1,'USR-00002','2026-07-13','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00117-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00117-DOC-2-V1','EXP-00117-DOC-2',1,'USR-00002','2026-07-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00117-DOC-3-V1','EXP-00117-DOC-3',1,'USR-00002','2026-07-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00117-DOC-4-V1','EXP-00117-DOC-4',1,'USR-00002','2026-07-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00118-DOC-1-V1','EXP-00118-DOC-1',1,'USR-00002','2026-07-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00118-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00118-DOC-2-V1','EXP-00118-DOC-2',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00118-DOC-3-V1','EXP-00118-DOC-3',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00118-DOC-4-V1','EXP-00118-DOC-4',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00119-DOC-1-V1','EXP-00119-DOC-1',1,'USR-00002','2026-07-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00119-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00119-DOC-2-V1','EXP-00119-DOC-2',1,'USR-00002','2026-07-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00120-DOC-1-V1','EXP-00120-DOC-1',1,'USR-00002','2026-07-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00120-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00120-DOC-2-V1','EXP-00120-DOC-2',1,'USR-00002','2026-07-03',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00120-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00121-DOC-1-V1','EXP-00121-DOC-1',1,'USR-00002','2026-07-23','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00121-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00121-DOC-2-V1','EXP-00121-DOC-2',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00122-DOC-1-V1','EXP-00122-DOC-1',1,'USR-00002','2026-07-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00122-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00122-DOC-2-V1','EXP-00122-DOC-2',1,'USR-00002','2026-07-08','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00122-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00123-DOC-1-V1','EXP-00123-DOC-1',1,'USR-00002','2026-07-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00123-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00123-DOC-2-V1','EXP-00123-DOC-2',1,'USR-00002','2026-07-18',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00123-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00123-DOC-3-V1','EXP-00123-DOC-3',1,'USR-00002','2026-07-18','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00123-DOC-3
Tipo: Justificante
Fecha: 2026-07-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00123-DOC-4-V1','EXP-00123-DOC-4',1,'USR-00002','2026-07-18',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00123-DOC-4
Tipo: Formulario
Fecha: 2026-07-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00124-DOC-1-V1','EXP-00124-DOC-1',1,'USR-00002','2026-07-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00124-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00124-DOC-2-V1','EXP-00124-DOC-2',1,'USR-00002','2026-07-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00125-DOC-1-V1','EXP-00125-DOC-1',1,'USR-00002','2026-07-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00125-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00125-DOC-2-V1','EXP-00125-DOC-2',1,'USR-00002','2026-07-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00125-DOC-3-V1','EXP-00125-DOC-3',1,'USR-00002','2026-07-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00125-DOC-4-V1','EXP-00125-DOC-4',1,'USR-00002','2026-07-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00126-DOC-1-V1','EXP-00126-DOC-1',1,'USR-00002','2026-07-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00126-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00126-DOC-2-V1','EXP-00126-DOC-2',1,'USR-00002','2026-07-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00127-DOC-1-V1','EXP-00127-DOC-1',1,'USR-00002','2026-07-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00127-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00127-DOC-2-V1','EXP-00127-DOC-2',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00127-DOC-3-V1','EXP-00127-DOC-3',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00128-DOC-1-V1','EXP-00128-DOC-1',1,'USR-00002','2026-07-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00128-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00128-DOC-2-V1','EXP-00128-DOC-2',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00129-DOC-1-V1','EXP-00129-DOC-1',1,'USR-00002','2026-07-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00129-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00129-DOC-2-V1','EXP-00129-DOC-2',1,'USR-00002','2026-07-25',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00129-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00129-DOC-3-V1','EXP-00129-DOC-3',1,'USR-00002','2026-07-25',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00129-DOC-3
Tipo: Justificante
Fecha: 2026-07-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00129-DOC-4-V1','EXP-00129-DOC-4',1,'USR-00002','2026-07-25','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00129-DOC-4
Tipo: Formulario
Fecha: 2026-07-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00130-DOC-1-V1','EXP-00130-DOC-1',1,'USR-00002','2026-07-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00130-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00130-DOC-2-V1','EXP-00130-DOC-2',1,'USR-00002','2026-07-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00131-DOC-1-V1','EXP-00131-DOC-1',1,'USR-00002','2026-07-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00131-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00131-DOC-2-V1','EXP-00131-DOC-2',1,'USR-00002','2026-07-27',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00131-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00132-DOC-1-V1','EXP-00132-DOC-1',1,'USR-00002','2026-07-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00132-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00132-DOC-2-V1','EXP-00132-DOC-2',1,'USR-00002','2026-07-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00133-DOC-1-V1','EXP-00133-DOC-1',1,'USR-00002','2026-07-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00133-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00133-DOC-2-V1','EXP-00133-DOC-2',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00133-DOC-3-V1','EXP-00133-DOC-3',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00134-DOC-1-V1','EXP-00134-DOC-1',1,'USR-00002','2026-07-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00134-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00134-DOC-2-V1','EXP-00134-DOC-2',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00134-DOC-3-V1','EXP-00134-DOC-3',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00134-DOC-4-V1','EXP-00134-DOC-4',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00135-DOC-1-V1','EXP-00135-DOC-1',1,'USR-00002','2026-07-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00135-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00135-DOC-2-V1','EXP-00135-DOC-2',1,'USR-00002','2026-07-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00135-DOC-3-V1','EXP-00135-DOC-3',1,'USR-00002','2026-07-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00135-DOC-4-V1','EXP-00135-DOC-4',1,'USR-00002','2026-07-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00136-DOC-1-V1','EXP-00136-DOC-1',1,'USR-00002','2026-07-28','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00136-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00136-DOC-2-V1','EXP-00136-DOC-2',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00136-DOC-3-V1','EXP-00136-DOC-3',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00137-DOC-1-V1','EXP-00137-DOC-1',1,'USR-00002','2026-07-05','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00137-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00137-DOC-2-V1','EXP-00137-DOC-2',1,'USR-00002','2026-07-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00138-DOC-1-V1','EXP-00138-DOC-1',1,'USR-00002','2026-07-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00138-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00138-DOC-2-V1','EXP-00138-DOC-2',1,'USR-00002','2026-07-21','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00138-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00138-DOC-3-V1','EXP-00138-DOC-3',1,'USR-00002','2026-07-21',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00138-DOC-3
Tipo: Justificante
Fecha: 2026-07-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00139-DOC-1-V1','EXP-00139-DOC-1',1,'USR-00002','2026-07-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00139-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00139-DOC-2-V1','EXP-00139-DOC-2',1,'USR-00002','2026-07-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00140-DOC-1-V1','EXP-00140-DOC-1',1,'USR-00002','2026-07-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00140-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00140-DOC-2-V1','EXP-00140-DOC-2',1,'USR-00002','2026-07-10',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00140-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00140-DOC-3-V1','EXP-00140-DOC-3',1,'USR-00002','2026-07-10','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00140-DOC-3
Tipo: Justificante
Fecha: 2026-07-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00141-DOC-1-V1','EXP-00141-DOC-1',1,'USR-00002','2026-07-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00141-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00141-DOC-2-V1','EXP-00141-DOC-2',1,'USR-00002','2026-07-12',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00141-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00141-DOC-3-V1','EXP-00141-DOC-3',1,'USR-00002','2026-07-12','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00141-DOC-3
Tipo: Justificante
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00142-DOC-1-V1','EXP-00142-DOC-1',1,'USR-00002','2026-07-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00142-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00142-DOC-2-V1','EXP-00142-DOC-2',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00142-DOC-3-V1','EXP-00142-DOC-3',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00143-DOC-1-V1','EXP-00143-DOC-1',1,'USR-00002','2026-07-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00143-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00143-DOC-2-V1','EXP-00143-DOC-2',1,'USR-00002','2026-07-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00143-DOC-3-V1','EXP-00143-DOC-3',1,'USR-00002','2026-07-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00143-DOC-4-V1','EXP-00143-DOC-4',1,'USR-00002','2026-07-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00144-DOC-1-V1','EXP-00144-DOC-1',1,'USR-00002','2026-07-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00144-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00144-DOC-2-V1','EXP-00144-DOC-2',1,'USR-00002','2026-07-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00144-DOC-3-V1','EXP-00144-DOC-3',1,'USR-00002','2026-07-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00145-DOC-1-V1','EXP-00145-DOC-1',1,'USR-00002','2026-07-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00145-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00145-DOC-2-V1','EXP-00145-DOC-2',1,'USR-00002','2026-07-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00145-DOC-3-V1','EXP-00145-DOC-3',1,'USR-00002','2026-07-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00145-DOC-4-V1','EXP-00145-DOC-4',1,'USR-00002','2026-07-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00146-DOC-1-V1','EXP-00146-DOC-1',1,'USR-00002','2026-07-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00146-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00146-DOC-2-V1','EXP-00146-DOC-2',1,'USR-00002','2026-07-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00146-DOC-3-V1','EXP-00146-DOC-3',1,'USR-00002','2026-07-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00146-DOC-4-V1','EXP-00146-DOC-4',1,'USR-00002','2026-07-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00147-DOC-1-V1','EXP-00147-DOC-1',1,'USR-00002','2026-07-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00147-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00147-DOC-2-V1','EXP-00147-DOC-2',1,'USR-00002','2026-07-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00148-DOC-1-V1','EXP-00148-DOC-1',1,'USR-00002','2026-07-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00148-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00148-DOC-2-V1','EXP-00148-DOC-2',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00149-DOC-1-V1','EXP-00149-DOC-1',1,'USR-00002','2026-07-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00149-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00149-DOC-2-V1','EXP-00149-DOC-2',1,'USR-00002','2026-07-16','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00149-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00149-DOC-3-V1','EXP-00149-DOC-3',1,'USR-00002','2026-07-16',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00149-DOC-3
Tipo: Justificante
Fecha: 2026-07-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00150-DOC-1-V1','EXP-00150-DOC-1',1,'USR-00002','2026-07-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00150-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00150-DOC-2-V1','EXP-00150-DOC-2',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00150-DOC-3-V1','EXP-00150-DOC-3',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00150-DOC-4-V1','EXP-00150-DOC-4',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00151-DOC-1-V1','EXP-00151-DOC-1',1,'USR-00002','2026-07-23','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00151-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00151-DOC-2-V1','EXP-00151-DOC-2',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00151-DOC-3-V1','EXP-00151-DOC-3',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00151-DOC-4-V1','EXP-00151-DOC-4',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00152-DOC-1-V1','EXP-00152-DOC-1',1,'USR-00002','2026-07-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00152-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00152-DOC-2-V1','EXP-00152-DOC-2',1,'USR-00002','2026-07-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00153-DOC-1-V1','EXP-00153-DOC-1',1,'USR-00002','2026-07-12','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00153-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00153-DOC-2-V1','EXP-00153-DOC-2',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00153-DOC-3-V1','EXP-00153-DOC-3',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00153-DOC-4-V1','EXP-00153-DOC-4',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00154-DOC-1-V1','EXP-00154-DOC-1',1,'USR-00002','2026-07-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00154-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00154-DOC-2-V1','EXP-00154-DOC-2',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00155-DOC-1-V1','EXP-00155-DOC-1',1,'USR-00002','2026-07-28','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00155-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00155-DOC-2-V1','EXP-00155-DOC-2',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00155-DOC-3-V1','EXP-00155-DOC-3',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00155-DOC-4-V1','EXP-00155-DOC-4',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00156-DOC-1-V1','EXP-00156-DOC-1',1,'USR-00002','2026-07-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00156-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00156-DOC-2-V1','EXP-00156-DOC-2',1,'USR-00002','2026-07-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00157-DOC-1-V1','EXP-00157-DOC-1',1,'USR-00002','2026-07-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00157-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00157-DOC-2-V1','EXP-00157-DOC-2',1,'USR-00002','2026-07-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00158-DOC-1-V1','EXP-00158-DOC-1',1,'USR-00002','2026-07-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00158-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00158-DOC-2-V1','EXP-00158-DOC-2',1,'USR-00002','2026-07-23','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00158-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00159-DOC-1-V1','EXP-00159-DOC-1',1,'USR-00002','2026-07-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00159-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00159-DOC-2-V1','EXP-00159-DOC-2',1,'USR-00002','2026-07-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00160-DOC-1-V1','EXP-00160-DOC-1',1,'USR-00002','2026-07-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00160-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00160-DOC-2-V1','EXP-00160-DOC-2',1,'USR-00002','2026-07-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00160-DOC-3-V1','EXP-00160-DOC-3',1,'USR-00002','2026-07-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00160-DOC-4-V1','EXP-00160-DOC-4',1,'USR-00002','2026-07-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00161-DOC-1-V1','EXP-00161-DOC-1',1,'USR-00002','2026-07-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00161-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00161-DOC-2-V1','EXP-00161-DOC-2',1,'USR-00002','2026-07-01',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00161-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00161-DOC-3-V1','EXP-00161-DOC-3',1,'USR-00002','2026-07-01','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00161-DOC-3
Tipo: Justificante
Fecha: 2026-07-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00162-DOC-1-V1','EXP-00162-DOC-1',1,'USR-00002','2026-07-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00162-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00162-DOC-2-V1','EXP-00162-DOC-2',1,'USR-00002','2026-07-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00162-DOC-3-V1','EXP-00162-DOC-3',1,'USR-00002','2026-07-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00163-DOC-1-V1','EXP-00163-DOC-1',1,'USR-00002','2026-07-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00163-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00163-DOC-2-V1','EXP-00163-DOC-2',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00164-DOC-1-V1','EXP-00164-DOC-1',1,'USR-00002','2026-07-28','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00164-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00164-DOC-2-V1','EXP-00164-DOC-2',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00164-DOC-3-V1','EXP-00164-DOC-3',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00164-DOC-4-V1','EXP-00164-DOC-4',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00165-DOC-1-V1','EXP-00165-DOC-1',1,'USR-00002','2026-07-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00165-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00165-DOC-2-V1','EXP-00165-DOC-2',1,'USR-00002','2026-07-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00166-DOC-1-V1','EXP-00166-DOC-1',1,'USR-00002','2026-07-14','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00166-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00166-DOC-2-V1','EXP-00166-DOC-2',1,'USR-00002','2026-07-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00166-DOC-3-V1','EXP-00166-DOC-3',1,'USR-00002','2026-07-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00167-DOC-1-V1','EXP-00167-DOC-1',1,'USR-00002','2026-07-08','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00167-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00167-DOC-2-V1','EXP-00167-DOC-2',1,'USR-00002','2026-07-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00168-DOC-1-V1','EXP-00168-DOC-1',1,'USR-00002','2026-07-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00168-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00168-DOC-2-V1','EXP-00168-DOC-2',1,'USR-00002','2026-07-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00168-DOC-3-V1','EXP-00168-DOC-3',1,'USR-00002','2026-07-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00169-DOC-1-V1','EXP-00169-DOC-1',1,'USR-00002','2026-07-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00169-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00169-DOC-2-V1','EXP-00169-DOC-2',1,'USR-00002','2026-07-09','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00169-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00169-DOC-3-V1','EXP-00169-DOC-3',1,'USR-00002','2026-07-09',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00169-DOC-3
Tipo: Justificante
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00169-DOC-4-V1','EXP-00169-DOC-4',1,'USR-00002','2026-07-09',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00169-DOC-4
Tipo: Formulario
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00170-DOC-1-V1','EXP-00170-DOC-1',1,'USR-00002','2026-07-07','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00170-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00170-DOC-2-V1','EXP-00170-DOC-2',1,'USR-00002','2026-07-07',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00170-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00170-DOC-3-V1','EXP-00170-DOC-3',1,'USR-00002','2026-07-07',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00170-DOC-3
Tipo: Justificante
Fecha: 2026-07-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00171-DOC-1-V1','EXP-00171-DOC-1',1,'USR-00002','2026-07-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00171-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00171-DOC-2-V1','EXP-00171-DOC-2',1,'USR-00002','2026-07-09',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00171-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00171-DOC-3-V1','EXP-00171-DOC-3',1,'USR-00002','2026-07-09',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00171-DOC-3
Tipo: Justificante
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00172-DOC-1-V1','EXP-00172-DOC-1',1,'USR-00002','2026-07-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00172-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00172-DOC-2-V1','EXP-00172-DOC-2',1,'USR-00002','2026-07-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00173-DOC-1-V1','EXP-00173-DOC-1',1,'USR-00002','2026-07-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00173-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00173-DOC-2-V1','EXP-00173-DOC-2',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00173-DOC-3-V1','EXP-00173-DOC-3',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00173-DOC-4-V1','EXP-00173-DOC-4',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00174-DOC-1-V1','EXP-00174-DOC-1',1,'USR-00002','2026-07-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00174-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00174-DOC-2-V1','EXP-00174-DOC-2',1,'USR-00002','2026-07-27',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00174-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00174-DOC-3-V1','EXP-00174-DOC-3',1,'USR-00002','2026-07-27',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00174-DOC-3
Tipo: Justificante
Fecha: 2026-07-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00175-DOC-1-V1','EXP-00175-DOC-1',1,'USR-00002','2026-07-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00175-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00175-DOC-2-V1','EXP-00175-DOC-2',1,'USR-00002','2026-07-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00175-DOC-3-V1','EXP-00175-DOC-3',1,'USR-00002','2026-07-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00175-DOC-4-V1','EXP-00175-DOC-4',1,'USR-00002','2026-07-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00176-DOC-1-V1','EXP-00176-DOC-1',1,'USR-00002','2026-07-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00176-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00176-DOC-2-V1','EXP-00176-DOC-2',1,'USR-00002','2026-07-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00177-DOC-1-V1','EXP-00177-DOC-1',1,'USR-00002','2026-07-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00177-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00177-DOC-2-V1','EXP-00177-DOC-2',1,'USR-00002','2026-07-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00177-DOC-3-V1','EXP-00177-DOC-3',1,'USR-00002','2026-07-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00177-DOC-4-V1','EXP-00177-DOC-4',1,'USR-00002','2026-07-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00178-DOC-1-V1','EXP-00178-DOC-1',1,'USR-00002','2026-07-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00178-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00178-DOC-2-V1','EXP-00178-DOC-2',1,'USR-00002','2026-07-31',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00178-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00178-DOC-3-V1','EXP-00178-DOC-3',1,'USR-00002','2026-07-31','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00178-DOC-3
Tipo: Justificante
Fecha: 2026-07-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00178-DOC-4-V1','EXP-00178-DOC-4',1,'USR-00002','2026-07-31',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00178-DOC-4
Tipo: Formulario
Fecha: 2026-07-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00179-DOC-1-V1','EXP-00179-DOC-1',1,'USR-00002','2026-07-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00179-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00179-DOC-2-V1','EXP-00179-DOC-2',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00179-DOC-3-V1','EXP-00179-DOC-3',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00179-DOC-4-V1','EXP-00179-DOC-4',1,'USR-00002','2026-07-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00180-DOC-1-V1','EXP-00180-DOC-1',1,'USR-00002','2026-07-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00180-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00180-DOC-2-V1','EXP-00180-DOC-2',1,'USR-00002','2026-07-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00180-DOC-3-V1','EXP-00180-DOC-3',1,'USR-00002','2026-07-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00181-DOC-1-V1','EXP-00181-DOC-1',1,'USR-00002','2026-07-14','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00181-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00181-DOC-2-V1','EXP-00181-DOC-2',1,'USR-00002','2026-07-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00181-DOC-3-V1','EXP-00181-DOC-3',1,'USR-00002','2026-07-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00182-DOC-1-V1','EXP-00182-DOC-1',1,'USR-00002','2026-07-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00182-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00182-DOC-2-V1','EXP-00182-DOC-2',1,'USR-00002','2026-07-20',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00182-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00183-DOC-1-V1','EXP-00183-DOC-1',1,'USR-00002','2026-07-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00183-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00183-DOC-2-V1','EXP-00183-DOC-2',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00183-DOC-3-V1','EXP-00183-DOC-3',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00184-DOC-1-V1','EXP-00184-DOC-1',1,'USR-00002','2026-07-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00184-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00184-DOC-2-V1','EXP-00184-DOC-2',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00184-DOC-3-V1','EXP-00184-DOC-3',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00184-DOC-4-V1','EXP-00184-DOC-4',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00185-DOC-1-V1','EXP-00185-DOC-1',1,'USR-00002','2026-07-30','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00185-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00185-DOC-2-V1','EXP-00185-DOC-2',1,'USR-00002','2026-07-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00185-DOC-3-V1','EXP-00185-DOC-3',1,'USR-00002','2026-07-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00186-DOC-1-V1','EXP-00186-DOC-1',1,'USR-00002','2026-07-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00186-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00186-DOC-2-V1','EXP-00186-DOC-2',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00187-DOC-1-V1','EXP-00187-DOC-1',1,'USR-00002','2026-07-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00187-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00187-DOC-2-V1','EXP-00187-DOC-2',1,'USR-00002','2026-07-08','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00187-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00188-DOC-1-V1','EXP-00188-DOC-1',1,'USR-00002','2026-07-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00188-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00188-DOC-2-V1','EXP-00188-DOC-2',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00188-DOC-3-V1','EXP-00188-DOC-3',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00188-DOC-4-V1','EXP-00188-DOC-4',1,'USR-00002','2026-07-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00189-DOC-1-V1','EXP-00189-DOC-1',1,'USR-00002','2026-07-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00189-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00189-DOC-2-V1','EXP-00189-DOC-2',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00189-DOC-3-V1','EXP-00189-DOC-3',1,'USR-00002','2026-07-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00190-DOC-1-V1','EXP-00190-DOC-1',1,'USR-00002','2026-07-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00190-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00190-DOC-2-V1','EXP-00190-DOC-2',1,'USR-00002','2026-07-23','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00190-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00190-DOC-3-V1','EXP-00190-DOC-3',1,'USR-00002','2026-07-23',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00190-DOC-3
Tipo: Justificante
Fecha: 2026-07-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00191-DOC-1-V1','EXP-00191-DOC-1',1,'USR-00002','2026-07-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00191-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00191-DOC-2-V1','EXP-00191-DOC-2',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00191-DOC-3-V1','EXP-00191-DOC-3',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00191-DOC-4-V1','EXP-00191-DOC-4',1,'USR-00002','2026-07-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00192-DOC-1-V1','EXP-00192-DOC-1',1,'USR-00002','2026-07-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00192-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00192-DOC-2-V1','EXP-00192-DOC-2',1,'USR-00002','2026-07-17',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00192-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00193-DOC-1-V1','EXP-00193-DOC-1',1,'USR-00002','2026-07-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00193-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00193-DOC-2-V1','EXP-00193-DOC-2',1,'USR-00002','2026-07-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00193-DOC-3-V1','EXP-00193-DOC-3',1,'USR-00002','2026-07-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00194-DOC-1-V1','EXP-00194-DOC-1',1,'USR-00002','2026-07-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00194-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00194-DOC-2-V1','EXP-00194-DOC-2',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00194-DOC-3-V1','EXP-00194-DOC-3',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00194-DOC-4-V1','EXP-00194-DOC-4',1,'USR-00002','2026-07-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00195-DOC-1-V1','EXP-00195-DOC-1',1,'USR-00002','2026-07-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00195-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00195-DOC-2-V1','EXP-00195-DOC-2',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00195-DOC-3-V1','EXP-00195-DOC-3',1,'USR-00002','2026-07-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00196-DOC-1-V1','EXP-00196-DOC-1',1,'USR-00002','2026-07-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00196-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00196-DOC-2-V1','EXP-00196-DOC-2',1,'USR-00002','2026-07-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00196-DOC-3-V1','EXP-00196-DOC-3',1,'USR-00002','2026-07-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00196-DOC-4-V1','EXP-00196-DOC-4',1,'USR-00002','2026-07-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00197-DOC-1-V1','EXP-00197-DOC-1',1,'USR-00002','2026-07-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00197-DOC-1
Tipo: Documento de identidad
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00197-DOC-2-V1','EXP-00197-DOC-2',1,'USR-00002','2026-07-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00197-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00197-DOC-3-V1','EXP-00197-DOC-3',1,'USR-00002','2026-07-08','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00197-DOC-3
Tipo: Justificante
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00197-DOC-4-V1','EXP-00197-DOC-4',1,'USR-00002','2026-07-08',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00197-DOC-4
Tipo: Formulario
Fecha: 2026-07-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00198-DOC-1-V1','EXP-00198-DOC-1',1,'USR-00002','2026-08-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00198-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00198-DOC-2-V1','EXP-00198-DOC-2',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00198-DOC-3-V1','EXP-00198-DOC-3',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00199-DOC-1-V1','EXP-00199-DOC-1',1,'USR-00002','2026-08-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00199-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00199-DOC-2-V1','EXP-00199-DOC-2',1,'USR-00002','2026-08-14','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00199-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00200-DOC-1-V1','EXP-00200-DOC-1',1,'USR-00002','2026-08-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00200-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00200-DOC-2-V1','EXP-00200-DOC-2',1,'USR-00002','2026-08-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00201-DOC-1-V1','EXP-00201-DOC-1',1,'USR-00002','2026-08-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00201-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00201-DOC-2-V1','EXP-00201-DOC-2',1,'USR-00002','2026-08-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00201-DOC-3-V1','EXP-00201-DOC-3',1,'USR-00002','2026-08-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00202-DOC-1-V1','EXP-00202-DOC-1',1,'USR-00002','2026-08-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00202-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00202-DOC-2-V1','EXP-00202-DOC-2',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00202-DOC-3-V1','EXP-00202-DOC-3',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00202-DOC-4-V1','EXP-00202-DOC-4',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00203-DOC-1-V1','EXP-00203-DOC-1',1,'USR-00002','2026-08-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00203-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00203-DOC-2-V1','EXP-00203-DOC-2',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00203-DOC-3-V1','EXP-00203-DOC-3',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00204-DOC-1-V1','EXP-00204-DOC-1',1,'USR-00002','2026-08-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00204-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00204-DOC-2-V1','EXP-00204-DOC-2',1,'USR-00002','2026-08-07',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00204-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00205-DOC-1-V1','EXP-00205-DOC-1',1,'USR-00002','2026-08-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00205-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00205-DOC-2-V1','EXP-00205-DOC-2',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00205-DOC-3-V1','EXP-00205-DOC-3',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00206-DOC-1-V1','EXP-00206-DOC-1',1,'USR-00002','2026-08-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00206-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00206-DOC-2-V1','EXP-00206-DOC-2',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00206-DOC-3-V1','EXP-00206-DOC-3',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00206-DOC-4-V1','EXP-00206-DOC-4',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00207-DOC-1-V1','EXP-00207-DOC-1',1,'USR-00002','2026-08-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00207-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00207-DOC-2-V1','EXP-00207-DOC-2',1,'USR-00002','2026-08-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00207-DOC-3-V1','EXP-00207-DOC-3',1,'USR-00002','2026-08-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00208-DOC-1-V1','EXP-00208-DOC-1',1,'USR-00002','2026-08-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00208-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00208-DOC-2-V1','EXP-00208-DOC-2',1,'USR-00002','2026-08-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00208-DOC-3-V1','EXP-00208-DOC-3',1,'USR-00002','2026-08-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00208-DOC-4-V1','EXP-00208-DOC-4',1,'USR-00002','2026-08-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00209-DOC-1-V1','EXP-00209-DOC-1',1,'USR-00002','2026-08-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00209-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00209-DOC-2-V1','EXP-00209-DOC-2',1,'USR-00002','2026-08-09','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00209-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00210-DOC-1-V1','EXP-00210-DOC-1',1,'USR-00002','2026-08-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00210-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00210-DOC-2-V1','EXP-00210-DOC-2',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00210-DOC-3-V1','EXP-00210-DOC-3',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00210-DOC-4-V1','EXP-00210-DOC-4',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00211-DOC-1-V1','EXP-00211-DOC-1',1,'USR-00002','2026-08-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00211-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00211-DOC-2-V1','EXP-00211-DOC-2',1,'USR-00002','2026-08-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00212-DOC-1-V1','EXP-00212-DOC-1',1,'USR-00002','2026-08-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00212-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00212-DOC-2-V1','EXP-00212-DOC-2',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00213-DOC-1-V1','EXP-00213-DOC-1',1,'USR-00002','2026-08-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00213-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00213-DOC-2-V1','EXP-00213-DOC-2',1,'USR-00002','2026-08-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00214-DOC-1-V1','EXP-00214-DOC-1',1,'USR-00002','2026-08-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00214-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00214-DOC-2-V1','EXP-00214-DOC-2',1,'USR-00002','2026-08-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00214-DOC-3-V1','EXP-00214-DOC-3',1,'USR-00002','2026-08-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00215-DOC-1-V1','EXP-00215-DOC-1',1,'USR-00002','2026-08-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00215-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00215-DOC-2-V1','EXP-00215-DOC-2',1,'USR-00002','2026-08-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00215-DOC-3-V1','EXP-00215-DOC-3',1,'USR-00002','2026-08-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00216-DOC-1-V1','EXP-00216-DOC-1',1,'USR-00002','2026-08-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00216-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00216-DOC-2-V1','EXP-00216-DOC-2',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00216-DOC-3-V1','EXP-00216-DOC-3',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00216-DOC-4-V1','EXP-00216-DOC-4',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00217-DOC-1-V1','EXP-00217-DOC-1',1,'USR-00002','2026-08-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00217-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00217-DOC-2-V1','EXP-00217-DOC-2',1,'USR-00002','2026-08-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00217-DOC-3-V1','EXP-00217-DOC-3',1,'USR-00002','2026-08-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00218-DOC-1-V1','EXP-00218-DOC-1',1,'USR-00002','2026-08-23','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00218-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00218-DOC-2-V1','EXP-00218-DOC-2',1,'USR-00002','2026-08-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00218-DOC-3-V1','EXP-00218-DOC-3',1,'USR-00002','2026-08-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00219-DOC-1-V1','EXP-00219-DOC-1',1,'USR-00002','2026-08-10','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00219-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00219-DOC-2-V1','EXP-00219-DOC-2',1,'USR-00002','2026-08-10',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00219-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00219-DOC-3-V1','EXP-00219-DOC-3',1,'USR-00002','2026-08-10',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00219-DOC-3
Tipo: Justificante
Fecha: 2026-08-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00220-DOC-1-V1','EXP-00220-DOC-1',1,'USR-00002','2026-08-31','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00220-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00220-DOC-2-V1','EXP-00220-DOC-2',1,'USR-00002','2026-08-31',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00220-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00220-DOC-3-V1','EXP-00220-DOC-3',1,'USR-00002','2026-08-31',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00220-DOC-3
Tipo: Justificante
Fecha: 2026-08-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00221-DOC-1-V1','EXP-00221-DOC-1',1,'USR-00002','2026-08-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00221-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00221-DOC-2-V1','EXP-00221-DOC-2',1,'USR-00002','2026-08-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00221-DOC-3-V1','EXP-00221-DOC-3',1,'USR-00002','2026-08-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00222-DOC-1-V1','EXP-00222-DOC-1',1,'USR-00002','2026-08-10','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00222-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00222-DOC-2-V1','EXP-00222-DOC-2',1,'USR-00002','2026-08-10',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00222-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00223-DOC-1-V1','EXP-00223-DOC-1',1,'USR-00002','2026-08-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00223-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00223-DOC-2-V1','EXP-00223-DOC-2',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00224-DOC-1-V1','EXP-00224-DOC-1',1,'USR-00002','2026-08-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00224-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00224-DOC-2-V1','EXP-00224-DOC-2',1,'USR-00002','2026-08-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00225-DOC-1-V1','EXP-00225-DOC-1',1,'USR-00002','2026-08-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00225-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00225-DOC-2-V1','EXP-00225-DOC-2',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00225-DOC-3-V1','EXP-00225-DOC-3',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00226-DOC-1-V1','EXP-00226-DOC-1',1,'USR-00002','2026-08-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00226-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00226-DOC-2-V1','EXP-00226-DOC-2',1,'USR-00002','2026-08-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00227-DOC-1-V1','EXP-00227-DOC-1',1,'USR-00002','2026-08-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00227-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00227-DOC-2-V1','EXP-00227-DOC-2',1,'USR-00002','2026-08-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00228-DOC-1-V1','EXP-00228-DOC-1',1,'USR-00002','2026-08-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00228-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00228-DOC-2-V1','EXP-00228-DOC-2',1,'USR-00002','2026-08-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00228-DOC-3-V1','EXP-00228-DOC-3',1,'USR-00002','2026-08-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00229-DOC-1-V1','EXP-00229-DOC-1',1,'USR-00002','2026-08-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00229-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00229-DOC-2-V1','EXP-00229-DOC-2',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00230-DOC-1-V1','EXP-00230-DOC-1',1,'USR-00002','2026-08-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00230-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00230-DOC-2-V1','EXP-00230-DOC-2',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00230-DOC-3-V1','EXP-00230-DOC-3',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00231-DOC-1-V1','EXP-00231-DOC-1',1,'USR-00002','2026-08-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00231-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00231-DOC-2-V1','EXP-00231-DOC-2',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00231-DOC-3-V1','EXP-00231-DOC-3',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00231-DOC-4-V1','EXP-00231-DOC-4',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00232-DOC-1-V1','EXP-00232-DOC-1',1,'USR-00002','2026-08-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00232-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00232-DOC-2-V1','EXP-00232-DOC-2',1,'USR-00002','2026-08-28',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00232-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00232-DOC-3-V1','EXP-00232-DOC-3',1,'USR-00002','2026-08-28','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00232-DOC-3
Tipo: Justificante
Fecha: 2026-08-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00232-DOC-4-V1','EXP-00232-DOC-4',1,'USR-00002','2026-08-28',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00232-DOC-4
Tipo: Formulario
Fecha: 2026-08-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00233-DOC-1-V1','EXP-00233-DOC-1',1,'USR-00002','2026-08-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00233-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00233-DOC-2-V1','EXP-00233-DOC-2',1,'USR-00002','2026-08-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00234-DOC-1-V1','EXP-00234-DOC-1',1,'USR-00002','2026-08-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00234-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00234-DOC-2-V1','EXP-00234-DOC-2',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00234-DOC-3-V1','EXP-00234-DOC-3',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00235-DOC-1-V1','EXP-00235-DOC-1',1,'USR-00002','2026-08-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00235-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00235-DOC-2-V1','EXP-00235-DOC-2',1,'USR-00002','2026-08-15',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00235-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00235-DOC-3-V1','EXP-00235-DOC-3',1,'USR-00002','2026-08-15','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00235-DOC-3
Tipo: Justificante
Fecha: 2026-08-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00236-DOC-1-V1','EXP-00236-DOC-1',1,'USR-00002','2026-08-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00236-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00236-DOC-2-V1','EXP-00236-DOC-2',1,'USR-00002','2026-08-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00236-DOC-3-V1','EXP-00236-DOC-3',1,'USR-00002','2026-08-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00237-DOC-1-V1','EXP-00237-DOC-1',1,'USR-00002','2026-08-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00237-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00237-DOC-2-V1','EXP-00237-DOC-2',1,'USR-00002','2026-08-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00238-DOC-1-V1','EXP-00238-DOC-1',1,'USR-00002','2026-08-22','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00238-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00238-DOC-2-V1','EXP-00238-DOC-2',1,'USR-00002','2026-08-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00238-DOC-3-V1','EXP-00238-DOC-3',1,'USR-00002','2026-08-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00239-DOC-1-V1','EXP-00239-DOC-1',1,'USR-00002','2026-08-12','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00239-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00239-DOC-2-V1','EXP-00239-DOC-2',1,'USR-00002','2026-08-12',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00239-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00239-DOC-3-V1','EXP-00239-DOC-3',1,'USR-00002','2026-08-12',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00239-DOC-3
Tipo: Justificante
Fecha: 2026-08-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00240-DOC-1-V1','EXP-00240-DOC-1',1,'USR-00002','2026-08-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00240-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00240-DOC-2-V1','EXP-00240-DOC-2',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00240-DOC-3-V1','EXP-00240-DOC-3',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00241-DOC-1-V1','EXP-00241-DOC-1',1,'USR-00002','2026-08-22','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00241-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00241-DOC-2-V1','EXP-00241-DOC-2',1,'USR-00002','2026-08-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00241-DOC-3-V1','EXP-00241-DOC-3',1,'USR-00002','2026-08-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00242-DOC-1-V1','EXP-00242-DOC-1',1,'USR-00002','2026-08-02','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00242-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00242-DOC-2-V1','EXP-00242-DOC-2',1,'USR-00002','2026-08-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00242-DOC-3-V1','EXP-00242-DOC-3',1,'USR-00002','2026-08-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00242-DOC-4-V1','EXP-00242-DOC-4',1,'USR-00002','2026-08-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00243-DOC-1-V1','EXP-00243-DOC-1',1,'USR-00002','2026-08-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00243-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00243-DOC-2-V1','EXP-00243-DOC-2',1,'USR-00002','2026-08-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00243-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00243-DOC-3-V1','EXP-00243-DOC-3',1,'USR-00002','2026-08-08','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00243-DOC-3
Tipo: Justificante
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00243-DOC-4-V1','EXP-00243-DOC-4',1,'USR-00002','2026-08-08',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00243-DOC-4
Tipo: Formulario
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00244-DOC-1-V1','EXP-00244-DOC-1',1,'USR-00002','2026-08-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00244-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00244-DOC-2-V1','EXP-00244-DOC-2',1,'USR-00002','2026-08-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00244-DOC-3-V1','EXP-00244-DOC-3',1,'USR-00002','2026-08-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00244-DOC-4-V1','EXP-00244-DOC-4',1,'USR-00002','2026-08-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00245-DOC-1-V1','EXP-00245-DOC-1',1,'USR-00002','2026-08-08','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00245-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00245-DOC-2-V1','EXP-00245-DOC-2',1,'USR-00002','2026-08-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00245-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00245-DOC-3-V1','EXP-00245-DOC-3',1,'USR-00002','2026-08-08',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00245-DOC-3
Tipo: Justificante
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00246-DOC-1-V1','EXP-00246-DOC-1',1,'USR-00002','2026-08-19','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00246-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00246-DOC-2-V1','EXP-00246-DOC-2',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00246-DOC-3-V1','EXP-00246-DOC-3',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00246-DOC-4-V1','EXP-00246-DOC-4',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00247-DOC-1-V1','EXP-00247-DOC-1',1,'USR-00002','2026-08-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00247-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00247-DOC-2-V1','EXP-00247-DOC-2',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00247-DOC-3-V1','EXP-00247-DOC-3',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00247-DOC-4-V1','EXP-00247-DOC-4',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00248-DOC-1-V1','EXP-00248-DOC-1',1,'USR-00002','2026-08-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00248-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00248-DOC-2-V1','EXP-00248-DOC-2',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00248-DOC-3-V1','EXP-00248-DOC-3',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00248-DOC-4-V1','EXP-00248-DOC-4',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00249-DOC-1-V1','EXP-00249-DOC-1',1,'USR-00002','2026-08-31','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00249-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00249-DOC-2-V1','EXP-00249-DOC-2',1,'USR-00002','2026-08-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00249-DOC-3-V1','EXP-00249-DOC-3',1,'USR-00002','2026-08-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00250-DOC-1-V1','EXP-00250-DOC-1',1,'USR-00002','2026-08-31','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00250-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00250-DOC-2-V1','EXP-00250-DOC-2',1,'USR-00002','2026-08-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00250-DOC-3-V1','EXP-00250-DOC-3',1,'USR-00002','2026-08-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00250-DOC-4-V1','EXP-00250-DOC-4',1,'USR-00002','2026-08-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00251-DOC-1-V1','EXP-00251-DOC-1',1,'USR-00002','2026-08-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00251-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00251-DOC-2-V1','EXP-00251-DOC-2',1,'USR-00002','2026-08-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00251-DOC-3-V1','EXP-00251-DOC-3',1,'USR-00002','2026-08-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00251-DOC-4-V1','EXP-00251-DOC-4',1,'USR-00002','2026-08-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00252-DOC-1-V1','EXP-00252-DOC-1',1,'USR-00002','2026-08-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00252-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00252-DOC-2-V1','EXP-00252-DOC-2',1,'USR-00002','2026-08-29','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00252-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00252-DOC-3-V1','EXP-00252-DOC-3',1,'USR-00002','2026-08-29',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00252-DOC-3
Tipo: Justificante
Fecha: 2026-08-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00252-DOC-4-V1','EXP-00252-DOC-4',1,'USR-00002','2026-08-29',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00252-DOC-4
Tipo: Formulario
Fecha: 2026-08-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00253-DOC-1-V1','EXP-00253-DOC-1',1,'USR-00002','2026-08-23','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00253-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00253-DOC-2-V1','EXP-00253-DOC-2',1,'USR-00002','2026-08-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00254-DOC-1-V1','EXP-00254-DOC-1',1,'USR-00002','2026-08-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00254-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00254-DOC-2-V1','EXP-00254-DOC-2',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00254-DOC-3-V1','EXP-00254-DOC-3',1,'USR-00002','2026-08-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00255-DOC-1-V1','EXP-00255-DOC-1',1,'USR-00002','2026-08-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00255-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00255-DOC-2-V1','EXP-00255-DOC-2',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00255-DOC-3-V1','EXP-00255-DOC-3',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00256-DOC-1-V1','EXP-00256-DOC-1',1,'USR-00002','2026-08-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00256-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00256-DOC-2-V1','EXP-00256-DOC-2',1,'USR-00002','2026-08-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00256-DOC-3-V1','EXP-00256-DOC-3',1,'USR-00002','2026-08-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00256-DOC-4-V1','EXP-00256-DOC-4',1,'USR-00002','2026-08-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00257-DOC-1-V1','EXP-00257-DOC-1',1,'USR-00002','2026-08-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00257-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00257-DOC-2-V1','EXP-00257-DOC-2',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00257-DOC-3-V1','EXP-00257-DOC-3',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00257-DOC-4-V1','EXP-00257-DOC-4',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00258-DOC-1-V1','EXP-00258-DOC-1',1,'USR-00002','2026-08-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00258-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00258-DOC-2-V1','EXP-00258-DOC-2',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00258-DOC-3-V1','EXP-00258-DOC-3',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00258-DOC-4-V1','EXP-00258-DOC-4',1,'USR-00002','2026-08-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00259-DOC-1-V1','EXP-00259-DOC-1',1,'USR-00002','2026-08-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00259-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00259-DOC-2-V1','EXP-00259-DOC-2',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00259-DOC-3-V1','EXP-00259-DOC-3',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00260-DOC-1-V1','EXP-00260-DOC-1',1,'USR-00002','2026-08-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00260-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00260-DOC-2-V1','EXP-00260-DOC-2',1,'USR-00002','2026-08-19','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00260-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00261-DOC-1-V1','EXP-00261-DOC-1',1,'USR-00002','2026-08-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00261-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00261-DOC-2-V1','EXP-00261-DOC-2',1,'USR-00002','2026-08-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00261-DOC-3-V1','EXP-00261-DOC-3',1,'USR-00002','2026-08-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00262-DOC-1-V1','EXP-00262-DOC-1',1,'USR-00002','2026-08-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00262-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00262-DOC-2-V1','EXP-00262-DOC-2',1,'USR-00002','2026-08-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00263-DOC-1-V1','EXP-00263-DOC-1',1,'USR-00002','2026-08-07','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00263-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00263-DOC-2-V1','EXP-00263-DOC-2',1,'USR-00002','2026-08-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00264-DOC-1-V1','EXP-00264-DOC-1',1,'USR-00002','2026-08-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00264-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00264-DOC-2-V1','EXP-00264-DOC-2',1,'USR-00002','2026-08-01','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00264-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00264-DOC-3-V1','EXP-00264-DOC-3',1,'USR-00002','2026-08-01',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00264-DOC-3
Tipo: Justificante
Fecha: 2026-08-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00264-DOC-4-V1','EXP-00264-DOC-4',1,'USR-00002','2026-08-01',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00264-DOC-4
Tipo: Formulario
Fecha: 2026-08-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00265-DOC-1-V1','EXP-00265-DOC-1',1,'USR-00002','2026-08-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00265-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00265-DOC-2-V1','EXP-00265-DOC-2',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00265-DOC-3-V1','EXP-00265-DOC-3',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00266-DOC-1-V1','EXP-00266-DOC-1',1,'USR-00002','2026-08-13','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00266-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00266-DOC-2-V1','EXP-00266-DOC-2',1,'USR-00002','2026-08-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00267-DOC-1-V1','EXP-00267-DOC-1',1,'USR-00002','2026-08-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00267-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00267-DOC-2-V1','EXP-00267-DOC-2',1,'USR-00002','2026-08-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00268-DOC-1-V1','EXP-00268-DOC-1',1,'USR-00002','2026-08-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00268-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00268-DOC-2-V1','EXP-00268-DOC-2',1,'USR-00002','2026-08-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00269-DOC-1-V1','EXP-00269-DOC-1',1,'USR-00002','2026-08-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00269-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00269-DOC-2-V1','EXP-00269-DOC-2',1,'USR-00002','2026-08-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00269-DOC-3-V1','EXP-00269-DOC-3',1,'USR-00002','2026-08-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00270-DOC-1-V1','EXP-00270-DOC-1',1,'USR-00002','2026-08-10','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00270-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00270-DOC-2-V1','EXP-00270-DOC-2',1,'USR-00002','2026-08-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00271-DOC-1-V1','EXP-00271-DOC-1',1,'USR-00002','2026-08-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00271-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00271-DOC-2-V1','EXP-00271-DOC-2',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00272-DOC-1-V1','EXP-00272-DOC-1',1,'USR-00002','2026-08-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00272-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00272-DOC-2-V1','EXP-00272-DOC-2',1,'USR-00002','2026-08-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00273-DOC-1-V1','EXP-00273-DOC-1',1,'USR-00002','2026-08-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00273-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00273-DOC-2-V1','EXP-00273-DOC-2',1,'USR-00002','2026-08-25',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00273-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00274-DOC-1-V1','EXP-00274-DOC-1',1,'USR-00002','2026-08-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00274-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00274-DOC-2-V1','EXP-00274-DOC-2',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00274-DOC-3-V1','EXP-00274-DOC-3',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00275-DOC-1-V1','EXP-00275-DOC-1',1,'USR-00002','2026-08-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00275-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00275-DOC-2-V1','EXP-00275-DOC-2',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00275-DOC-3-V1','EXP-00275-DOC-3',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00276-DOC-1-V1','EXP-00276-DOC-1',1,'USR-00002','2026-08-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00276-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00276-DOC-2-V1','EXP-00276-DOC-2',1,'USR-00002','2026-08-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00277-DOC-1-V1','EXP-00277-DOC-1',1,'USR-00002','2026-08-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00277-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00277-DOC-2-V1','EXP-00277-DOC-2',1,'USR-00002','2026-08-21',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00277-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00278-DOC-1-V1','EXP-00278-DOC-1',1,'USR-00002','2026-08-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00278-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00278-DOC-2-V1','EXP-00278-DOC-2',1,'USR-00002','2026-08-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00278-DOC-3-V1','EXP-00278-DOC-3',1,'USR-00002','2026-08-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00279-DOC-1-V1','EXP-00279-DOC-1',1,'USR-00002','2026-08-02','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00279-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00279-DOC-2-V1','EXP-00279-DOC-2',1,'USR-00002','2026-08-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00280-DOC-1-V1','EXP-00280-DOC-1',1,'USR-00002','2026-08-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00280-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00280-DOC-2-V1','EXP-00280-DOC-2',1,'USR-00002','2026-08-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00280-DOC-3-V1','EXP-00280-DOC-3',1,'USR-00002','2026-08-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00281-DOC-1-V1','EXP-00281-DOC-1',1,'USR-00002','2026-08-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00281-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00281-DOC-2-V1','EXP-00281-DOC-2',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00281-DOC-3-V1','EXP-00281-DOC-3',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00281-DOC-4-V1','EXP-00281-DOC-4',1,'USR-00002','2026-08-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00282-DOC-1-V1','EXP-00282-DOC-1',1,'USR-00002','2026-08-28','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00282-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00282-DOC-2-V1','EXP-00282-DOC-2',1,'USR-00002','2026-08-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00282-DOC-3-V1','EXP-00282-DOC-3',1,'USR-00002','2026-08-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00282-DOC-4-V1','EXP-00282-DOC-4',1,'USR-00002','2026-08-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00283-DOC-1-V1','EXP-00283-DOC-1',1,'USR-00002','2026-08-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00283-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00283-DOC-2-V1','EXP-00283-DOC-2',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00283-DOC-3-V1','EXP-00283-DOC-3',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00283-DOC-4-V1','EXP-00283-DOC-4',1,'USR-00002','2026-08-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00284-DOC-1-V1','EXP-00284-DOC-1',1,'USR-00002','2026-08-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00284-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00284-DOC-2-V1','EXP-00284-DOC-2',1,'USR-00002','2026-08-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00284-DOC-3-V1','EXP-00284-DOC-3',1,'USR-00002','2026-08-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00285-DOC-1-V1','EXP-00285-DOC-1',1,'USR-00002','2026-08-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00285-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00285-DOC-2-V1','EXP-00285-DOC-2',1,'USR-00002','2026-08-14','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00285-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00285-DOC-3-V1','EXP-00285-DOC-3',1,'USR-00002','2026-08-14',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00285-DOC-3
Tipo: Justificante
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00286-DOC-1-V1','EXP-00286-DOC-1',1,'USR-00002','2026-08-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00286-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00286-DOC-2-V1','EXP-00286-DOC-2',1,'USR-00002','2026-08-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00286-DOC-3-V1','EXP-00286-DOC-3',1,'USR-00002','2026-08-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00287-DOC-1-V1','EXP-00287-DOC-1',1,'USR-00002','2026-08-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00287-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00287-DOC-2-V1','EXP-00287-DOC-2',1,'USR-00002','2026-08-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00287-DOC-3-V1','EXP-00287-DOC-3',1,'USR-00002','2026-08-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00288-DOC-1-V1','EXP-00288-DOC-1',1,'USR-00002','2026-08-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00288-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00288-DOC-2-V1','EXP-00288-DOC-2',1,'USR-00002','2026-08-22','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00288-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00288-DOC-3-V1','EXP-00288-DOC-3',1,'USR-00002','2026-08-22',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00288-DOC-3
Tipo: Justificante
Fecha: 2026-08-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00288-DOC-4-V1','EXP-00288-DOC-4',1,'USR-00002','2026-08-22',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00288-DOC-4
Tipo: Formulario
Fecha: 2026-08-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00289-DOC-1-V1','EXP-00289-DOC-1',1,'USR-00002','2026-08-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00289-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00289-DOC-2-V1','EXP-00289-DOC-2',1,'USR-00002','2026-08-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00290-DOC-1-V1','EXP-00290-DOC-1',1,'USR-00002','2026-08-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00290-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00290-DOC-2-V1','EXP-00290-DOC-2',1,'USR-00002','2026-08-16','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00290-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00290-DOC-3-V1','EXP-00290-DOC-3',1,'USR-00002','2026-08-16',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00290-DOC-3
Tipo: Justificante
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00290-DOC-4-V1','EXP-00290-DOC-4',1,'USR-00002','2026-08-16',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00290-DOC-4
Tipo: Formulario
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00291-DOC-1-V1','EXP-00291-DOC-1',1,'USR-00002','2026-08-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00291-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00291-DOC-2-V1','EXP-00291-DOC-2',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00291-DOC-3-V1','EXP-00291-DOC-3',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00292-DOC-1-V1','EXP-00292-DOC-1',1,'USR-00002','2026-08-13','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00292-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00292-DOC-2-V1','EXP-00292-DOC-2',1,'USR-00002','2026-08-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00293-DOC-1-V1','EXP-00293-DOC-1',1,'USR-00002','2026-08-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00293-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00293-DOC-2-V1','EXP-00293-DOC-2',1,'USR-00002','2026-08-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00294-DOC-1-V1','EXP-00294-DOC-1',1,'USR-00002','2026-08-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00294-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00294-DOC-2-V1','EXP-00294-DOC-2',1,'USR-00002','2026-08-24',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00294-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00294-DOC-3-V1','EXP-00294-DOC-3',1,'USR-00002','2026-08-24','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00294-DOC-3
Tipo: Justificante
Fecha: 2026-08-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00295-DOC-1-V1','EXP-00295-DOC-1',1,'USR-00002','2026-08-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00295-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00295-DOC-2-V1','EXP-00295-DOC-2',1,'USR-00002','2026-08-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00296-DOC-1-V1','EXP-00296-DOC-1',1,'USR-00002','2026-08-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00296-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00296-DOC-2-V1','EXP-00296-DOC-2',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00296-DOC-3-V1','EXP-00296-DOC-3',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00296-DOC-4-V1','EXP-00296-DOC-4',1,'USR-00002','2026-08-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00297-DOC-1-V1','EXP-00297-DOC-1',1,'USR-00002','2026-08-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00297-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00297-DOC-2-V1','EXP-00297-DOC-2',1,'USR-00002','2026-08-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00297-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00297-DOC-3-V1','EXP-00297-DOC-3',1,'USR-00002','2026-08-08','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00297-DOC-3
Tipo: Justificante
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00297-DOC-4-V1','EXP-00297-DOC-4',1,'USR-00002','2026-08-08',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00297-DOC-4
Tipo: Formulario
Fecha: 2026-08-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00298-DOC-1-V1','EXP-00298-DOC-1',1,'USR-00002','2026-08-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00298-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00298-DOC-2-V1','EXP-00298-DOC-2',1,'USR-00002','2026-08-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00298-DOC-3-V1','EXP-00298-DOC-3',1,'USR-00002','2026-08-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00299-DOC-1-V1','EXP-00299-DOC-1',1,'USR-00002','2026-08-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00299-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00299-DOC-2-V1','EXP-00299-DOC-2',1,'USR-00002','2026-08-16','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00299-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00299-DOC-3-V1','EXP-00299-DOC-3',1,'USR-00002','2026-08-16',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00299-DOC-3
Tipo: Justificante
Fecha: 2026-08-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00300-DOC-1-V1','EXP-00300-DOC-1',1,'USR-00002','2026-08-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00300-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00300-DOC-2-V1','EXP-00300-DOC-2',1,'USR-00002','2026-08-29','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00300-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00301-DOC-1-V1','EXP-00301-DOC-1',1,'USR-00002','2026-08-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00301-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00301-DOC-2-V1','EXP-00301-DOC-2',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00301-DOC-3-V1','EXP-00301-DOC-3',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00301-DOC-4-V1','EXP-00301-DOC-4',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00302-DOC-1-V1','EXP-00302-DOC-1',1,'USR-00002','2026-08-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00302-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00302-DOC-2-V1','EXP-00302-DOC-2',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00302-DOC-3-V1','EXP-00302-DOC-3',1,'USR-00002','2026-08-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00303-DOC-1-V1','EXP-00303-DOC-1',1,'USR-00002','2026-08-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00303-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00303-DOC-2-V1','EXP-00303-DOC-2',1,'USR-00002','2026-08-01','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00303-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00304-DOC-1-V1','EXP-00304-DOC-1',1,'USR-00002','2026-08-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00304-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00304-DOC-2-V1','EXP-00304-DOC-2',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00304-DOC-3-V1','EXP-00304-DOC-3',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00304-DOC-4-V1','EXP-00304-DOC-4',1,'USR-00002','2026-08-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00305-DOC-1-V1','EXP-00305-DOC-1',1,'USR-00002','2026-08-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00305-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00305-DOC-2-V1','EXP-00305-DOC-2',1,'USR-00002','2026-08-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00306-DOC-1-V1','EXP-00306-DOC-1',1,'USR-00002','2026-08-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00306-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00306-DOC-2-V1','EXP-00306-DOC-2',1,'USR-00002','2026-08-23',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00306-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00306-DOC-3-V1','EXP-00306-DOC-3',1,'USR-00002','2026-08-23','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00306-DOC-3
Tipo: Justificante
Fecha: 2026-08-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00306-DOC-4-V1','EXP-00306-DOC-4',1,'USR-00002','2026-08-23',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00306-DOC-4
Tipo: Formulario
Fecha: 2026-08-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00307-DOC-1-V1','EXP-00307-DOC-1',1,'USR-00002','2026-08-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00307-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00307-DOC-2-V1','EXP-00307-DOC-2',1,'USR-00002','2026-08-17','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00307-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00307-DOC-3-V1','EXP-00307-DOC-3',1,'USR-00002','2026-08-17',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00307-DOC-3
Tipo: Justificante
Fecha: 2026-08-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00307-DOC-4-V1','EXP-00307-DOC-4',1,'USR-00002','2026-08-17',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00307-DOC-4
Tipo: Formulario
Fecha: 2026-08-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00308-DOC-1-V1','EXP-00308-DOC-1',1,'USR-00002','2026-08-14','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00308-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00308-DOC-2-V1','EXP-00308-DOC-2',1,'USR-00002','2026-08-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00308-DOC-3-V1','EXP-00308-DOC-3',1,'USR-00002','2026-08-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00309-DOC-1-V1','EXP-00309-DOC-1',1,'USR-00002','2026-08-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00309-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00309-DOC-2-V1','EXP-00309-DOC-2',1,'USR-00002','2026-08-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00310-DOC-1-V1','EXP-00310-DOC-1',1,'USR-00002','2026-08-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00310-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00310-DOC-2-V1','EXP-00310-DOC-2',1,'USR-00002','2026-08-05','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00310-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-08-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00310-DOC-3-V1','EXP-00310-DOC-3',1,'USR-00002','2026-08-05',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00310-DOC-3
Tipo: Justificante
Fecha: 2026-08-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00310-DOC-4-V1','EXP-00310-DOC-4',1,'USR-00002','2026-08-05',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00310-DOC-4
Tipo: Formulario
Fecha: 2026-08-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00311-DOC-1-V1','EXP-00311-DOC-1',1,'USR-00002','2026-08-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00311-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00311-DOC-2-V1','EXP-00311-DOC-2',1,'USR-00002','2026-08-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00311-DOC-3-V1','EXP-00311-DOC-3',1,'USR-00002','2026-08-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00312-DOC-1-V1','EXP-00312-DOC-1',1,'USR-00002','2026-08-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00312-DOC-1
Tipo: Documento de identidad
Fecha: 2026-08-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00312-DOC-2-V1','EXP-00312-DOC-2',1,'USR-00002','2026-08-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00313-DOC-1-V1','EXP-00313-DOC-1',1,'USR-00002','2026-09-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00313-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00313-DOC-2-V1','EXP-00313-DOC-2',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00314-DOC-1-V1','EXP-00314-DOC-1',1,'USR-00002','2026-09-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00314-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00314-DOC-2-V1','EXP-00314-DOC-2',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00314-DOC-3-V1','EXP-00314-DOC-3',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00314-DOC-4-V1','EXP-00314-DOC-4',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00315-DOC-1-V1','EXP-00315-DOC-1',1,'USR-00002','2026-09-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00315-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00315-DOC-2-V1','EXP-00315-DOC-2',1,'USR-00002','2026-09-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00316-DOC-1-V1','EXP-00316-DOC-1',1,'USR-00002','2026-09-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00316-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00316-DOC-2-V1','EXP-00316-DOC-2',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00316-DOC-3-V1','EXP-00316-DOC-3',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00317-DOC-1-V1','EXP-00317-DOC-1',1,'USR-00002','2026-09-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00317-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00317-DOC-2-V1','EXP-00317-DOC-2',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00317-DOC-3-V1','EXP-00317-DOC-3',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00318-DOC-1-V1','EXP-00318-DOC-1',1,'USR-00002','2026-09-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00318-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00318-DOC-2-V1','EXP-00318-DOC-2',1,'USR-00002','2026-09-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00319-DOC-1-V1','EXP-00319-DOC-1',1,'USR-00002','2026-09-01','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00319-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00319-DOC-2-V1','EXP-00319-DOC-2',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00320-DOC-1-V1','EXP-00320-DOC-1',1,'USR-00002','2026-09-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00320-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00320-DOC-2-V1','EXP-00320-DOC-2',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00320-DOC-3-V1','EXP-00320-DOC-3',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00321-DOC-1-V1','EXP-00321-DOC-1',1,'USR-00002','2026-09-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00321-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00321-DOC-2-V1','EXP-00321-DOC-2',1,'USR-00002','2026-09-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00322-DOC-1-V1','EXP-00322-DOC-1',1,'USR-00002','2026-09-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00322-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00322-DOC-2-V1','EXP-00322-DOC-2',1,'USR-00002','2026-09-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00323-DOC-1-V1','EXP-00323-DOC-1',1,'USR-00002','2026-09-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00323-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00323-DOC-2-V1','EXP-00323-DOC-2',1,'USR-00002','2026-09-27',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00323-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00323-DOC-3-V1','EXP-00323-DOC-3',1,'USR-00002','2026-09-27',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00323-DOC-3
Tipo: Justificante
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00323-DOC-4-V1','EXP-00323-DOC-4',1,'USR-00002','2026-09-27','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00323-DOC-4
Tipo: Formulario
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00324-DOC-1-V1','EXP-00324-DOC-1',1,'USR-00002','2026-09-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00324-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00324-DOC-2-V1','EXP-00324-DOC-2',1,'USR-00002','2026-09-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00324-DOC-3-V1','EXP-00324-DOC-3',1,'USR-00002','2026-09-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00324-DOC-4-V1','EXP-00324-DOC-4',1,'USR-00002','2026-09-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00325-DOC-1-V1','EXP-00325-DOC-1',1,'USR-00002','2026-09-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00325-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00325-DOC-2-V1','EXP-00325-DOC-2',1,'USR-00002','2026-09-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00325-DOC-3-V1','EXP-00325-DOC-3',1,'USR-00002','2026-09-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00325-DOC-4-V1','EXP-00325-DOC-4',1,'USR-00002','2026-09-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00326-DOC-1-V1','EXP-00326-DOC-1',1,'USR-00002','2026-09-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00326-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00326-DOC-2-V1','EXP-00326-DOC-2',1,'USR-00002','2026-09-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00326-DOC-3-V1','EXP-00326-DOC-3',1,'USR-00002','2026-09-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00327-DOC-1-V1','EXP-00327-DOC-1',1,'USR-00002','2026-09-10','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00327-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00327-DOC-2-V1','EXP-00327-DOC-2',1,'USR-00002','2026-09-10',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00327-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00327-DOC-3-V1','EXP-00327-DOC-3',1,'USR-00002','2026-09-10',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00327-DOC-3
Tipo: Justificante
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00327-DOC-4-V1','EXP-00327-DOC-4',1,'USR-00002','2026-09-10','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00327-DOC-4
Tipo: Formulario
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00328-DOC-1-V1','EXP-00328-DOC-1',1,'USR-00002','2026-09-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00328-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00328-DOC-2-V1','EXP-00328-DOC-2',1,'USR-00002','2026-09-07',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00328-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00328-DOC-3-V1','EXP-00328-DOC-3',1,'USR-00002','2026-09-07','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00328-DOC-3
Tipo: Justificante
Fecha: 2026-09-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00329-DOC-1-V1','EXP-00329-DOC-1',1,'USR-00002','2026-09-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00329-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00329-DOC-2-V1','EXP-00329-DOC-2',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00329-DOC-3-V1','EXP-00329-DOC-3',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00330-DOC-1-V1','EXP-00330-DOC-1',1,'USR-00002','2026-09-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00330-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00330-DOC-2-V1','EXP-00330-DOC-2',1,'USR-00002','2026-09-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00330-DOC-3-V1','EXP-00330-DOC-3',1,'USR-00002','2026-09-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00331-DOC-1-V1','EXP-00331-DOC-1',1,'USR-00002','2026-09-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00331-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00331-DOC-2-V1','EXP-00331-DOC-2',1,'USR-00002','2026-09-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00331-DOC-3-V1','EXP-00331-DOC-3',1,'USR-00002','2026-09-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00331-DOC-4-V1','EXP-00331-DOC-4',1,'USR-00002','2026-09-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00332-DOC-1-V1','EXP-00332-DOC-1',1,'USR-00002','2026-09-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00332-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00332-DOC-2-V1','EXP-00332-DOC-2',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00332-DOC-3-V1','EXP-00332-DOC-3',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00332-DOC-4-V1','EXP-00332-DOC-4',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00333-DOC-1-V1','EXP-00333-DOC-1',1,'USR-00002','2026-09-22','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00333-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00333-DOC-2-V1','EXP-00333-DOC-2',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00334-DOC-1-V1','EXP-00334-DOC-1',1,'USR-00002','2026-09-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00334-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00334-DOC-2-V1','EXP-00334-DOC-2',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00334-DOC-3-V1','EXP-00334-DOC-3',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00335-DOC-1-V1','EXP-00335-DOC-1',1,'USR-00002','2026-09-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00335-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00335-DOC-2-V1','EXP-00335-DOC-2',1,'USR-00002','2026-09-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00336-DOC-1-V1','EXP-00336-DOC-1',1,'USR-00002','2026-09-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00336-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00336-DOC-2-V1','EXP-00336-DOC-2',1,'USR-00002','2026-09-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00336-DOC-3-V1','EXP-00336-DOC-3',1,'USR-00002','2026-09-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00337-DOC-1-V1','EXP-00337-DOC-1',1,'USR-00002','2026-09-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00337-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00337-DOC-2-V1','EXP-00337-DOC-2',1,'USR-00002','2026-09-27',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00337-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00337-DOC-3-V1','EXP-00337-DOC-3',1,'USR-00002','2026-09-27','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00337-DOC-3
Tipo: Justificante
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00337-DOC-4-V1','EXP-00337-DOC-4',1,'USR-00002','2026-09-27',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00337-DOC-4
Tipo: Formulario
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00338-DOC-1-V1','EXP-00338-DOC-1',1,'USR-00002','2026-09-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00338-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00338-DOC-2-V1','EXP-00338-DOC-2',1,'USR-00002','2026-09-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00339-DOC-1-V1','EXP-00339-DOC-1',1,'USR-00002','2026-09-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00339-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00339-DOC-2-V1','EXP-00339-DOC-2',1,'USR-00002','2026-09-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00340-DOC-1-V1','EXP-00340-DOC-1',1,'USR-00002','2026-09-28','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00340-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00340-DOC-2-V1','EXP-00340-DOC-2',1,'USR-00002','2026-09-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00340-DOC-3-V1','EXP-00340-DOC-3',1,'USR-00002','2026-09-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00340-DOC-4-V1','EXP-00340-DOC-4',1,'USR-00002','2026-09-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00341-DOC-1-V1','EXP-00341-DOC-1',1,'USR-00002','2026-09-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00341-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00341-DOC-2-V1','EXP-00341-DOC-2',1,'USR-00002','2026-09-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00341-DOC-3-V1','EXP-00341-DOC-3',1,'USR-00002','2026-09-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00342-DOC-1-V1','EXP-00342-DOC-1',1,'USR-00002','2026-09-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00342-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00342-DOC-2-V1','EXP-00342-DOC-2',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00343-DOC-1-V1','EXP-00343-DOC-1',1,'USR-00002','2026-09-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00343-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00343-DOC-2-V1','EXP-00343-DOC-2',1,'USR-00002','2026-09-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00343-DOC-3-V1','EXP-00343-DOC-3',1,'USR-00002','2026-09-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00343-DOC-4-V1','EXP-00343-DOC-4',1,'USR-00002','2026-09-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00344-DOC-1-V1','EXP-00344-DOC-1',1,'USR-00002','2026-09-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00344-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00344-DOC-2-V1','EXP-00344-DOC-2',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00344-DOC-3-V1','EXP-00344-DOC-3',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00345-DOC-1-V1','EXP-00345-DOC-1',1,'USR-00002','2026-09-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00345-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00345-DOC-2-V1','EXP-00345-DOC-2',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00345-DOC-3-V1','EXP-00345-DOC-3',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00346-DOC-1-V1','EXP-00346-DOC-1',1,'USR-00002','2026-09-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00346-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00346-DOC-2-V1','EXP-00346-DOC-2',1,'USR-00002','2026-09-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00346-DOC-3-V1','EXP-00346-DOC-3',1,'USR-00002','2026-09-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00346-DOC-4-V1','EXP-00346-DOC-4',1,'USR-00002','2026-09-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00347-DOC-1-V1','EXP-00347-DOC-1',1,'USR-00002','2026-09-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00347-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00347-DOC-2-V1','EXP-00347-DOC-2',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00347-DOC-3-V1','EXP-00347-DOC-3',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00348-DOC-1-V1','EXP-00348-DOC-1',1,'USR-00002','2026-09-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00348-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00348-DOC-2-V1','EXP-00348-DOC-2',1,'USR-00002','2026-09-04','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00348-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00349-DOC-1-V1','EXP-00349-DOC-1',1,'USR-00002','2026-09-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00349-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00349-DOC-2-V1','EXP-00349-DOC-2',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00350-DOC-1-V1','EXP-00350-DOC-1',1,'USR-00002','2026-09-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00350-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00350-DOC-2-V1','EXP-00350-DOC-2',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00351-DOC-1-V1','EXP-00351-DOC-1',1,'USR-00002','2026-09-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00351-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00351-DOC-2-V1','EXP-00351-DOC-2',1,'USR-00002','2026-09-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00352-DOC-1-V1','EXP-00352-DOC-1',1,'USR-00002','2026-09-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00352-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00352-DOC-2-V1','EXP-00352-DOC-2',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00352-DOC-3-V1','EXP-00352-DOC-3',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00352-DOC-4-V1','EXP-00352-DOC-4',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00353-DOC-1-V1','EXP-00353-DOC-1',1,'USR-00002','2026-09-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00353-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00353-DOC-2-V1','EXP-00353-DOC-2',1,'USR-00002','2026-09-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00354-DOC-1-V1','EXP-00354-DOC-1',1,'USR-00002','2026-09-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00354-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00354-DOC-2-V1','EXP-00354-DOC-2',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00354-DOC-3-V1','EXP-00354-DOC-3',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00355-DOC-1-V1','EXP-00355-DOC-1',1,'USR-00002','2026-09-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00355-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00355-DOC-2-V1','EXP-00355-DOC-2',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00355-DOC-3-V1','EXP-00355-DOC-3',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00355-DOC-4-V1','EXP-00355-DOC-4',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00356-DOC-1-V1','EXP-00356-DOC-1',1,'USR-00002','2026-09-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00356-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00356-DOC-2-V1','EXP-00356-DOC-2',1,'USR-00002','2026-09-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00356-DOC-3-V1','EXP-00356-DOC-3',1,'USR-00002','2026-09-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00356-DOC-4-V1','EXP-00356-DOC-4',1,'USR-00002','2026-09-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00357-DOC-1-V1','EXP-00357-DOC-1',1,'USR-00002','2026-09-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00357-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00357-DOC-2-V1','EXP-00357-DOC-2',1,'USR-00002','2026-09-11',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00357-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00357-DOC-3-V1','EXP-00357-DOC-3',1,'USR-00002','2026-09-11',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00357-DOC-3
Tipo: Justificante
Fecha: 2026-09-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00357-DOC-4-V1','EXP-00357-DOC-4',1,'USR-00002','2026-09-11','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00357-DOC-4
Tipo: Formulario
Fecha: 2026-09-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00358-DOC-1-V1','EXP-00358-DOC-1',1,'USR-00002','2026-09-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00358-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00358-DOC-2-V1','EXP-00358-DOC-2',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00359-DOC-1-V1','EXP-00359-DOC-1',1,'USR-00002','2026-09-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00359-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00359-DOC-2-V1','EXP-00359-DOC-2',1,'USR-00002','2026-09-17',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00359-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00360-DOC-1-V1','EXP-00360-DOC-1',1,'USR-00002','2026-09-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00360-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00360-DOC-2-V1','EXP-00360-DOC-2',1,'USR-00002','2026-09-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00361-DOC-1-V1','EXP-00361-DOC-1',1,'USR-00002','2026-09-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00361-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00361-DOC-2-V1','EXP-00361-DOC-2',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00361-DOC-3-V1','EXP-00361-DOC-3',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00361-DOC-4-V1','EXP-00361-DOC-4',1,'USR-00002','2026-09-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00362-DOC-1-V1','EXP-00362-DOC-1',1,'USR-00002','2026-09-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00362-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00362-DOC-2-V1','EXP-00362-DOC-2',1,'USR-00002','2026-09-25','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00362-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00362-DOC-3-V1','EXP-00362-DOC-3',1,'USR-00002','2026-09-25',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00362-DOC-3
Tipo: Justificante
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00362-DOC-4-V1','EXP-00362-DOC-4',1,'USR-00002','2026-09-25',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00362-DOC-4
Tipo: Formulario
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00363-DOC-1-V1','EXP-00363-DOC-1',1,'USR-00002','2026-09-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00363-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00363-DOC-2-V1','EXP-00363-DOC-2',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00363-DOC-3-V1','EXP-00363-DOC-3',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00363-DOC-4-V1','EXP-00363-DOC-4',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00364-DOC-1-V1','EXP-00364-DOC-1',1,'USR-00002','2026-09-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00364-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00364-DOC-2-V1','EXP-00364-DOC-2',1,'USR-00002','2026-09-05',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00364-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00364-DOC-3-V1','EXP-00364-DOC-3',1,'USR-00002','2026-09-05','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00364-DOC-3
Tipo: Justificante
Fecha: 2026-09-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00364-DOC-4-V1','EXP-00364-DOC-4',1,'USR-00002','2026-09-05',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00364-DOC-4
Tipo: Formulario
Fecha: 2026-09-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00365-DOC-1-V1','EXP-00365-DOC-1',1,'USR-00002','2026-09-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00365-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00365-DOC-2-V1','EXP-00365-DOC-2',1,'USR-00002','2026-09-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00366-DOC-1-V1','EXP-00366-DOC-1',1,'USR-00002','2026-09-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00366-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00366-DOC-2-V1','EXP-00366-DOC-2',1,'USR-00002','2026-09-28',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00366-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00366-DOC-3-V1','EXP-00366-DOC-3',1,'USR-00002','2026-09-28','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00366-DOC-3
Tipo: Justificante
Fecha: 2026-09-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00366-DOC-4-V1','EXP-00366-DOC-4',1,'USR-00002','2026-09-28',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00366-DOC-4
Tipo: Formulario
Fecha: 2026-09-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00367-DOC-1-V1','EXP-00367-DOC-1',1,'USR-00002','2026-09-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00367-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00367-DOC-2-V1','EXP-00367-DOC-2',1,'USR-00002','2026-09-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00367-DOC-3-V1','EXP-00367-DOC-3',1,'USR-00002','2026-09-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00367-DOC-4-V1','EXP-00367-DOC-4',1,'USR-00002','2026-09-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00368-DOC-1-V1','EXP-00368-DOC-1',1,'USR-00002','2026-09-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00368-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00368-DOC-2-V1','EXP-00368-DOC-2',1,'USR-00002','2026-09-20',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00368-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00368-DOC-3-V1','EXP-00368-DOC-3',1,'USR-00002','2026-09-20',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00368-DOC-3
Tipo: Justificante
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00369-DOC-1-V1','EXP-00369-DOC-1',1,'USR-00002','2026-09-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00369-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00369-DOC-2-V1','EXP-00369-DOC-2',1,'USR-00002','2026-09-17',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00369-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00369-DOC-3-V1','EXP-00369-DOC-3',1,'USR-00002','2026-09-17',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00369-DOC-3
Tipo: Justificante
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00370-DOC-1-V1','EXP-00370-DOC-1',1,'USR-00002','2026-09-15','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00370-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00370-DOC-2-V1','EXP-00370-DOC-2',1,'USR-00002','2026-09-15',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00370-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00370-DOC-3-V1','EXP-00370-DOC-3',1,'USR-00002','2026-09-15',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00370-DOC-3
Tipo: Justificante
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00370-DOC-4-V1','EXP-00370-DOC-4',1,'USR-00002','2026-09-15','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00370-DOC-4
Tipo: Formulario
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00371-DOC-1-V1','EXP-00371-DOC-1',1,'USR-00002','2026-09-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00371-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00371-DOC-2-V1','EXP-00371-DOC-2',1,'USR-00002','2026-09-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00371-DOC-3-V1','EXP-00371-DOC-3',1,'USR-00002','2026-09-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00371-DOC-4-V1','EXP-00371-DOC-4',1,'USR-00002','2026-09-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00372-DOC-1-V1','EXP-00372-DOC-1',1,'USR-00002','2026-09-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00372-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00372-DOC-2-V1','EXP-00372-DOC-2',1,'USR-00002','2026-09-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00372-DOC-3-V1','EXP-00372-DOC-3',1,'USR-00002','2026-09-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00373-DOC-1-V1','EXP-00373-DOC-1',1,'USR-00002','2026-09-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00373-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00373-DOC-2-V1','EXP-00373-DOC-2',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00373-DOC-3-V1','EXP-00373-DOC-3',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00373-DOC-4-V1','EXP-00373-DOC-4',1,'USR-00002','2026-09-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00374-DOC-1-V1','EXP-00374-DOC-1',1,'USR-00002','2026-09-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00374-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00374-DOC-2-V1','EXP-00374-DOC-2',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00374-DOC-3-V1','EXP-00374-DOC-3',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00374-DOC-4-V1','EXP-00374-DOC-4',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00375-DOC-1-V1','EXP-00375-DOC-1',1,'USR-00002','2026-09-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00375-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00375-DOC-2-V1','EXP-00375-DOC-2',1,'USR-00002','2026-09-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00375-DOC-3-V1','EXP-00375-DOC-3',1,'USR-00002','2026-09-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00375-DOC-4-V1','EXP-00375-DOC-4',1,'USR-00002','2026-09-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00376-DOC-1-V1','EXP-00376-DOC-1',1,'USR-00002','2026-09-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00376-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00376-DOC-2-V1','EXP-00376-DOC-2',1,'USR-00002','2026-09-25','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00376-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00377-DOC-1-V1','EXP-00377-DOC-1',1,'USR-00002','2026-09-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00377-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00377-DOC-2-V1','EXP-00377-DOC-2',1,'USR-00002','2026-09-17',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00377-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00377-DOC-3-V1','EXP-00377-DOC-3',1,'USR-00002','2026-09-17','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00377-DOC-3
Tipo: Justificante
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00378-DOC-1-V1','EXP-00378-DOC-1',1,'USR-00002','2026-09-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00378-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00378-DOC-2-V1','EXP-00378-DOC-2',1,'USR-00002','2026-09-26',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00378-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00378-DOC-3-V1','EXP-00378-DOC-3',1,'USR-00002','2026-09-26','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00378-DOC-3
Tipo: Justificante
Fecha: 2026-09-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00378-DOC-4-V1','EXP-00378-DOC-4',1,'USR-00002','2026-09-26',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00378-DOC-4
Tipo: Formulario
Fecha: 2026-09-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00379-DOC-1-V1','EXP-00379-DOC-1',1,'USR-00002','2026-09-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00379-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00379-DOC-2-V1','EXP-00379-DOC-2',1,'USR-00002','2026-09-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00380-DOC-1-V1','EXP-00380-DOC-1',1,'USR-00002','2026-09-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00380-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00380-DOC-2-V1','EXP-00380-DOC-2',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00380-DOC-3-V1','EXP-00380-DOC-3',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00380-DOC-4-V1','EXP-00380-DOC-4',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00381-DOC-1-V1','EXP-00381-DOC-1',1,'USR-00002','2026-09-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00381-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00381-DOC-2-V1','EXP-00381-DOC-2',1,'USR-00002','2026-09-11','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00381-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00382-DOC-1-V1','EXP-00382-DOC-1',1,'USR-00002','2026-09-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00382-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00382-DOC-2-V1','EXP-00382-DOC-2',1,'USR-00002','2026-09-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00383-DOC-1-V1','EXP-00383-DOC-1',1,'USR-00002','2026-09-29','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00383-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00383-DOC-2-V1','EXP-00383-DOC-2',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00383-DOC-3-V1','EXP-00383-DOC-3',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00383-DOC-4-V1','EXP-00383-DOC-4',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00384-DOC-1-V1','EXP-00384-DOC-1',1,'USR-00002','2026-09-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00384-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00384-DOC-2-V1','EXP-00384-DOC-2',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00384-DOC-3-V1','EXP-00384-DOC-3',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00384-DOC-4-V1','EXP-00384-DOC-4',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00385-DOC-1-V1','EXP-00385-DOC-1',1,'USR-00002','2026-09-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00385-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00385-DOC-2-V1','EXP-00385-DOC-2',1,'USR-00002','2026-09-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00385-DOC-3-V1','EXP-00385-DOC-3',1,'USR-00002','2026-09-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00386-DOC-1-V1','EXP-00386-DOC-1',1,'USR-00002','2026-09-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00386-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00386-DOC-2-V1','EXP-00386-DOC-2',1,'USR-00002','2026-09-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00386-DOC-3-V1','EXP-00386-DOC-3',1,'USR-00002','2026-09-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00387-DOC-1-V1','EXP-00387-DOC-1',1,'USR-00002','2026-09-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00387-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00387-DOC-2-V1','EXP-00387-DOC-2',1,'USR-00002','2026-09-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00387-DOC-3-V1','EXP-00387-DOC-3',1,'USR-00002','2026-09-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00388-DOC-1-V1','EXP-00388-DOC-1',1,'USR-00002','2026-09-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00388-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00388-DOC-2-V1','EXP-00388-DOC-2',1,'USR-00002','2026-09-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00388-DOC-3-V1','EXP-00388-DOC-3',1,'USR-00002','2026-09-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00388-DOC-4-V1','EXP-00388-DOC-4',1,'USR-00002','2026-09-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00389-DOC-1-V1','EXP-00389-DOC-1',1,'USR-00002','2026-09-15','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00389-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00389-DOC-2-V1','EXP-00389-DOC-2',1,'USR-00002','2026-09-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00390-DOC-1-V1','EXP-00390-DOC-1',1,'USR-00002','2026-09-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00390-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00390-DOC-2-V1','EXP-00390-DOC-2',1,'USR-00002','2026-09-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00390-DOC-3-V1','EXP-00390-DOC-3',1,'USR-00002','2026-09-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00391-DOC-1-V1','EXP-00391-DOC-1',1,'USR-00002','2026-09-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00391-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00391-DOC-2-V1','EXP-00391-DOC-2',1,'USR-00002','2026-09-14','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00391-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00391-DOC-3-V1','EXP-00391-DOC-3',1,'USR-00002','2026-09-14',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00391-DOC-3
Tipo: Justificante
Fecha: 2026-09-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00391-DOC-4-V1','EXP-00391-DOC-4',1,'USR-00002','2026-09-14',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00391-DOC-4
Tipo: Formulario
Fecha: 2026-09-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00392-DOC-1-V1','EXP-00392-DOC-1',1,'USR-00002','2026-09-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00392-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00392-DOC-2-V1','EXP-00392-DOC-2',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00392-DOC-3-V1','EXP-00392-DOC-3',1,'USR-00002','2026-09-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00393-DOC-1-V1','EXP-00393-DOC-1',1,'USR-00002','2026-09-13','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00393-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00393-DOC-2-V1','EXP-00393-DOC-2',1,'USR-00002','2026-09-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00393-DOC-3-V1','EXP-00393-DOC-3',1,'USR-00002','2026-09-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00394-DOC-1-V1','EXP-00394-DOC-1',1,'USR-00002','2026-09-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00394-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00394-DOC-2-V1','EXP-00394-DOC-2',1,'USR-00002','2026-09-20',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00394-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00395-DOC-1-V1','EXP-00395-DOC-1',1,'USR-00002','2026-09-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00395-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00395-DOC-2-V1','EXP-00395-DOC-2',1,'USR-00002','2026-09-15','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00395-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00395-DOC-3-V1','EXP-00395-DOC-3',1,'USR-00002','2026-09-15',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00395-DOC-3
Tipo: Justificante
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00395-DOC-4-V1','EXP-00395-DOC-4',1,'USR-00002','2026-09-15',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00395-DOC-4
Tipo: Formulario
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00396-DOC-1-V1','EXP-00396-DOC-1',1,'USR-00002','2026-09-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00396-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00396-DOC-2-V1','EXP-00396-DOC-2',1,'USR-00002','2026-09-17',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00396-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00396-DOC-3-V1','EXP-00396-DOC-3',1,'USR-00002','2026-09-17',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00396-DOC-3
Tipo: Justificante
Fecha: 2026-09-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00397-DOC-1-V1','EXP-00397-DOC-1',1,'USR-00002','2026-09-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00397-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00397-DOC-2-V1','EXP-00397-DOC-2',1,'USR-00002','2026-09-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00397-DOC-3-V1','EXP-00397-DOC-3',1,'USR-00002','2026-09-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00397-DOC-4-V1','EXP-00397-DOC-4',1,'USR-00002','2026-09-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00398-DOC-1-V1','EXP-00398-DOC-1',1,'USR-00002','2026-09-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00398-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00398-DOC-2-V1','EXP-00398-DOC-2',1,'USR-00002','2026-09-20',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00398-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00398-DOC-3-V1','EXP-00398-DOC-3',1,'USR-00002','2026-09-20','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00398-DOC-3
Tipo: Justificante
Fecha: 2026-09-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00399-DOC-1-V1','EXP-00399-DOC-1',1,'USR-00002','2026-09-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00399-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00399-DOC-2-V1','EXP-00399-DOC-2',1,'USR-00002','2026-09-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00399-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00399-DOC-3-V1','EXP-00399-DOC-3',1,'USR-00002','2026-09-08','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00399-DOC-3
Tipo: Justificante
Fecha: 2026-09-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00400-DOC-1-V1','EXP-00400-DOC-1',1,'USR-00002','2026-09-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00400-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00400-DOC-2-V1','EXP-00400-DOC-2',1,'USR-00002','2026-09-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00401-DOC-1-V1','EXP-00401-DOC-1',1,'USR-00002','2026-09-14','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00401-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00401-DOC-2-V1','EXP-00401-DOC-2',1,'USR-00002','2026-09-14',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00401-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00402-DOC-1-V1','EXP-00402-DOC-1',1,'USR-00002','2026-09-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00402-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00402-DOC-2-V1','EXP-00402-DOC-2',1,'USR-00002','2026-09-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00403-DOC-1-V1','EXP-00403-DOC-1',1,'USR-00002','2026-09-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00403-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00403-DOC-2-V1','EXP-00403-DOC-2',1,'USR-00002','2026-09-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00404-DOC-1-V1','EXP-00404-DOC-1',1,'USR-00002','2026-09-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00404-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00404-DOC-2-V1','EXP-00404-DOC-2',1,'USR-00002','2026-09-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00405-DOC-1-V1','EXP-00405-DOC-1',1,'USR-00002','2026-09-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00405-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00405-DOC-2-V1','EXP-00405-DOC-2',1,'USR-00002','2026-09-29','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00405-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00406-DOC-1-V1','EXP-00406-DOC-1',1,'USR-00002','2026-09-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00406-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00406-DOC-2-V1','EXP-00406-DOC-2',1,'USR-00002','2026-09-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00406-DOC-3-V1','EXP-00406-DOC-3',1,'USR-00002','2026-09-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00407-DOC-1-V1','EXP-00407-DOC-1',1,'USR-00002','2026-09-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00407-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00407-DOC-2-V1','EXP-00407-DOC-2',1,'USR-00002','2026-09-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00408-DOC-1-V1','EXP-00408-DOC-1',1,'USR-00002','2026-09-30','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00408-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00408-DOC-2-V1','EXP-00408-DOC-2',1,'USR-00002','2026-09-30',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00408-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00408-DOC-3-V1','EXP-00408-DOC-3',1,'USR-00002','2026-09-30',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00408-DOC-3
Tipo: Justificante
Fecha: 2026-09-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00409-DOC-1-V1','EXP-00409-DOC-1',1,'USR-00002','2026-09-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00409-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00409-DOC-2-V1','EXP-00409-DOC-2',1,'USR-00002','2026-09-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00409-DOC-3-V1','EXP-00409-DOC-3',1,'USR-00002','2026-09-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00409-DOC-4-V1','EXP-00409-DOC-4',1,'USR-00002','2026-09-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00410-DOC-1-V1','EXP-00410-DOC-1',1,'USR-00002','2026-09-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00410-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00410-DOC-2-V1','EXP-00410-DOC-2',1,'USR-00002','2026-09-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00411-DOC-1-V1','EXP-00411-DOC-1',1,'USR-00002','2026-09-29','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00411-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00411-DOC-2-V1','EXP-00411-DOC-2',1,'USR-00002','2026-09-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00412-DOC-1-V1','EXP-00412-DOC-1',1,'USR-00002','2026-09-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00412-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00412-DOC-2-V1','EXP-00412-DOC-2',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00412-DOC-3-V1','EXP-00412-DOC-3',1,'USR-00002','2026-09-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00413-DOC-1-V1','EXP-00413-DOC-1',1,'USR-00002','2026-09-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00413-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00413-DOC-2-V1','EXP-00413-DOC-2',1,'USR-00002','2026-09-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00413-DOC-3-V1','EXP-00413-DOC-3',1,'USR-00002','2026-09-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00414-DOC-1-V1','EXP-00414-DOC-1',1,'USR-00002','2026-09-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00414-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00414-DOC-2-V1','EXP-00414-DOC-2',1,'USR-00002','2026-09-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00415-DOC-1-V1','EXP-00415-DOC-1',1,'USR-00002','2026-09-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00415-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00415-DOC-2-V1','EXP-00415-DOC-2',1,'USR-00002','2026-09-10',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00415-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00415-DOC-3-V1','EXP-00415-DOC-3',1,'USR-00002','2026-09-10','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00415-DOC-3
Tipo: Justificante
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00415-DOC-4-V1','EXP-00415-DOC-4',1,'USR-00002','2026-09-10',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00415-DOC-4
Tipo: Formulario
Fecha: 2026-09-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00416-DOC-1-V1','EXP-00416-DOC-1',1,'USR-00002','2026-09-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00416-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00416-DOC-2-V1','EXP-00416-DOC-2',1,'USR-00002','2026-09-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00417-DOC-1-V1','EXP-00417-DOC-1',1,'USR-00002','2026-09-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00417-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00417-DOC-2-V1','EXP-00417-DOC-2',1,'USR-00002','2026-09-18',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00417-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-09-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00417-DOC-3-V1','EXP-00417-DOC-3',1,'USR-00002','2026-09-18','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00417-DOC-3
Tipo: Justificante
Fecha: 2026-09-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00417-DOC-4-V1','EXP-00417-DOC-4',1,'USR-00002','2026-09-18',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00417-DOC-4
Tipo: Formulario
Fecha: 2026-09-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00418-DOC-1-V1','EXP-00418-DOC-1',1,'USR-00002','2026-09-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00418-DOC-1
Tipo: Documento de identidad
Fecha: 2026-09-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00418-DOC-2-V1','EXP-00418-DOC-2',1,'USR-00002','2026-09-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00418-DOC-3-V1','EXP-00418-DOC-3',1,'USR-00002','2026-09-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00419-DOC-1-V1','EXP-00419-DOC-1',1,'USR-00002','2026-10-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00419-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00419-DOC-2-V1','EXP-00419-DOC-2',1,'USR-00002','2026-10-04','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00419-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00419-DOC-3-V1','EXP-00419-DOC-3',1,'USR-00002','2026-10-04',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00419-DOC-3
Tipo: Justificante
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00420-DOC-1-V1','EXP-00420-DOC-1',1,'USR-00002','2026-10-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00420-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00420-DOC-2-V1','EXP-00420-DOC-2',1,'USR-00002','2026-10-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00420-DOC-3-V1','EXP-00420-DOC-3',1,'USR-00002','2026-10-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00421-DOC-1-V1','EXP-00421-DOC-1',1,'USR-00002','2026-10-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00421-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00421-DOC-2-V1','EXP-00421-DOC-2',1,'USR-00002','2026-10-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00421-DOC-3-V1','EXP-00421-DOC-3',1,'USR-00002','2026-10-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00422-DOC-1-V1','EXP-00422-DOC-1',1,'USR-00002','2026-10-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00422-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00422-DOC-2-V1','EXP-00422-DOC-2',1,'USR-00002','2026-10-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00422-DOC-3-V1','EXP-00422-DOC-3',1,'USR-00002','2026-10-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00423-DOC-1-V1','EXP-00423-DOC-1',1,'USR-00002','2026-10-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00423-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00423-DOC-2-V1','EXP-00423-DOC-2',1,'USR-00002','2026-10-09','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00423-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00423-DOC-3-V1','EXP-00423-DOC-3',1,'USR-00002','2026-10-09',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00423-DOC-3
Tipo: Justificante
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00423-DOC-4-V1','EXP-00423-DOC-4',1,'USR-00002','2026-10-09',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00423-DOC-4
Tipo: Formulario
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00424-DOC-1-V1','EXP-00424-DOC-1',1,'USR-00002','2026-10-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00424-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00424-DOC-2-V1','EXP-00424-DOC-2',1,'USR-00002','2026-10-21',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00424-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00424-DOC-3-V1','EXP-00424-DOC-3',1,'USR-00002','2026-10-21',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00424-DOC-3
Tipo: Justificante
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00424-DOC-4-V1','EXP-00424-DOC-4',1,'USR-00002','2026-10-21','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00424-DOC-4
Tipo: Formulario
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00425-DOC-1-V1','EXP-00425-DOC-1',1,'USR-00002','2026-10-30',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00425-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00425-DOC-2-V1','EXP-00425-DOC-2',1,'USR-00002','2026-10-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00426-DOC-1-V1','EXP-00426-DOC-1',1,'USR-00002','2026-10-15','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00426-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00426-DOC-2-V1','EXP-00426-DOC-2',1,'USR-00002','2026-10-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00426-DOC-3-V1','EXP-00426-DOC-3',1,'USR-00002','2026-10-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00427-DOC-1-V1','EXP-00427-DOC-1',1,'USR-00002','2026-10-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00427-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00427-DOC-2-V1','EXP-00427-DOC-2',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00428-DOC-1-V1','EXP-00428-DOC-1',1,'USR-00002','2026-10-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00428-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00428-DOC-2-V1','EXP-00428-DOC-2',1,'USR-00002','2026-10-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00428-DOC-3-V1','EXP-00428-DOC-3',1,'USR-00002','2026-10-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00428-DOC-4-V1','EXP-00428-DOC-4',1,'USR-00002','2026-10-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00429-DOC-1-V1','EXP-00429-DOC-1',1,'USR-00002','2026-10-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00429-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00429-DOC-2-V1','EXP-00429-DOC-2',1,'USR-00002','2026-10-16',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00429-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00430-DOC-1-V1','EXP-00430-DOC-1',1,'USR-00002','2026-10-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00430-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00430-DOC-2-V1','EXP-00430-DOC-2',1,'USR-00002','2026-10-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00430-DOC-3-V1','EXP-00430-DOC-3',1,'USR-00002','2026-10-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00431-DOC-1-V1','EXP-00431-DOC-1',1,'USR-00002','2026-10-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00431-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00431-DOC-2-V1','EXP-00431-DOC-2',1,'USR-00002','2026-10-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00431-DOC-3-V1','EXP-00431-DOC-3',1,'USR-00002','2026-10-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00431-DOC-4-V1','EXP-00431-DOC-4',1,'USR-00002','2026-10-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00432-DOC-1-V1','EXP-00432-DOC-1',1,'USR-00002','2026-10-07','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00432-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00432-DOC-2-V1','EXP-00432-DOC-2',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00432-DOC-3-V1','EXP-00432-DOC-3',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00433-DOC-1-V1','EXP-00433-DOC-1',1,'USR-00002','2026-10-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00433-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00433-DOC-2-V1','EXP-00433-DOC-2',1,'USR-00002','2026-10-04',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00433-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00433-DOC-3-V1','EXP-00433-DOC-3',1,'USR-00002','2026-10-04',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00433-DOC-3
Tipo: Justificante
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00433-DOC-4-V1','EXP-00433-DOC-4',1,'USR-00002','2026-10-04','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00433-DOC-4
Tipo: Formulario
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00434-DOC-1-V1','EXP-00434-DOC-1',1,'USR-00002','2026-10-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00434-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00434-DOC-2-V1','EXP-00434-DOC-2',1,'USR-00002','2026-10-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00435-DOC-1-V1','EXP-00435-DOC-1',1,'USR-00002','2026-10-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00435-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00435-DOC-2-V1','EXP-00435-DOC-2',1,'USR-00002','2026-10-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00436-DOC-1-V1','EXP-00436-DOC-1',1,'USR-00002','2026-10-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00436-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00436-DOC-2-V1','EXP-00436-DOC-2',1,'USR-00002','2026-10-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00437-DOC-1-V1','EXP-00437-DOC-1',1,'USR-00002','2026-10-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00437-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00437-DOC-2-V1','EXP-00437-DOC-2',1,'USR-00002','2026-10-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00437-DOC-3-V1','EXP-00437-DOC-3',1,'USR-00002','2026-10-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00438-DOC-1-V1','EXP-00438-DOC-1',1,'USR-00002','2026-10-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00438-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00438-DOC-2-V1','EXP-00438-DOC-2',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00438-DOC-3-V1','EXP-00438-DOC-3',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00438-DOC-4-V1','EXP-00438-DOC-4',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00439-DOC-1-V1','EXP-00439-DOC-1',1,'USR-00002','2026-10-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00439-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00439-DOC-2-V1','EXP-00439-DOC-2',1,'USR-00002','2026-10-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00439-DOC-3-V1','EXP-00439-DOC-3',1,'USR-00002','2026-10-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00440-DOC-1-V1','EXP-00440-DOC-1',1,'USR-00002','2026-10-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00440-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00440-DOC-2-V1','EXP-00440-DOC-2',1,'USR-00002','2026-10-04','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00440-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00440-DOC-3-V1','EXP-00440-DOC-3',1,'USR-00002','2026-10-04',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00440-DOC-3
Tipo: Justificante
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00440-DOC-4-V1','EXP-00440-DOC-4',1,'USR-00002','2026-10-04',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00440-DOC-4
Tipo: Formulario
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00441-DOC-1-V1','EXP-00441-DOC-1',1,'USR-00002','2026-10-12','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00441-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00441-DOC-2-V1','EXP-00441-DOC-2',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00441-DOC-3-V1','EXP-00441-DOC-3',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00442-DOC-1-V1','EXP-00442-DOC-1',1,'USR-00002','2026-10-30','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00442-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-30
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00442-DOC-2-V1','EXP-00442-DOC-2',1,'USR-00002','2026-10-30',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00443-DOC-1-V1','EXP-00443-DOC-1',1,'USR-00002','2026-10-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00443-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00443-DOC-2-V1','EXP-00443-DOC-2',1,'USR-00002','2026-10-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00444-DOC-1-V1','EXP-00444-DOC-1',1,'USR-00002','2026-10-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00444-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00444-DOC-2-V1','EXP-00444-DOC-2',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00444-DOC-3-V1','EXP-00444-DOC-3',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00445-DOC-1-V1','EXP-00445-DOC-1',1,'USR-00002','2026-10-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00445-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00445-DOC-2-V1','EXP-00445-DOC-2',1,'USR-00002','2026-10-06',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00445-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00445-DOC-3-V1','EXP-00445-DOC-3',1,'USR-00002','2026-10-06','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00445-DOC-3
Tipo: Justificante
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00445-DOC-4-V1','EXP-00445-DOC-4',1,'USR-00002','2026-10-06',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00445-DOC-4
Tipo: Formulario
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00446-DOC-1-V1','EXP-00446-DOC-1',1,'USR-00002','2026-10-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00446-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00446-DOC-2-V1','EXP-00446-DOC-2',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00446-DOC-3-V1','EXP-00446-DOC-3',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00446-DOC-4-V1','EXP-00446-DOC-4',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00447-DOC-1-V1','EXP-00447-DOC-1',1,'USR-00002','2026-10-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00447-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00447-DOC-2-V1','EXP-00447-DOC-2',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00447-DOC-3-V1','EXP-00447-DOC-3',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00448-DOC-1-V1','EXP-00448-DOC-1',1,'USR-00002','2026-10-31','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00448-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00448-DOC-2-V1','EXP-00448-DOC-2',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00448-DOC-3-V1','EXP-00448-DOC-3',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00448-DOC-4-V1','EXP-00448-DOC-4',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00449-DOC-1-V1','EXP-00449-DOC-1',1,'USR-00002','2026-10-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00449-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00449-DOC-2-V1','EXP-00449-DOC-2',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00450-DOC-1-V1','EXP-00450-DOC-1',1,'USR-00002','2026-10-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00450-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00450-DOC-2-V1','EXP-00450-DOC-2',1,'USR-00002','2026-10-03',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00450-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00450-DOC-3-V1','EXP-00450-DOC-3',1,'USR-00002','2026-10-03',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00450-DOC-3
Tipo: Justificante
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00451-DOC-1-V1','EXP-00451-DOC-1',1,'USR-00002','2026-10-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00451-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00451-DOC-2-V1','EXP-00451-DOC-2',1,'USR-00002','2026-10-20',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00451-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00451-DOC-3-V1','EXP-00451-DOC-3',1,'USR-00002','2026-10-20',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00451-DOC-3
Tipo: Justificante
Fecha: 2026-10-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00452-DOC-1-V1','EXP-00452-DOC-1',1,'USR-00002','2026-10-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00452-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00452-DOC-2-V1','EXP-00452-DOC-2',1,'USR-00002','2026-10-17',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00452-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00452-DOC-3-V1','EXP-00452-DOC-3',1,'USR-00002','2026-10-17',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00452-DOC-3
Tipo: Justificante
Fecha: 2026-10-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00452-DOC-4-V1','EXP-00452-DOC-4',1,'USR-00002','2026-10-17','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00452-DOC-4
Tipo: Formulario
Fecha: 2026-10-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00453-DOC-1-V1','EXP-00453-DOC-1',1,'USR-00002','2026-10-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00453-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00453-DOC-2-V1','EXP-00453-DOC-2',1,'USR-00002','2026-10-04',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00453-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00454-DOC-1-V1','EXP-00454-DOC-1',1,'USR-00002','2026-10-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00454-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00454-DOC-2-V1','EXP-00454-DOC-2',1,'USR-00002','2026-10-04',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00454-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00454-DOC-3-V1','EXP-00454-DOC-3',1,'USR-00002','2026-10-04',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00454-DOC-3
Tipo: Justificante
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00455-DOC-1-V1','EXP-00455-DOC-1',1,'USR-00002','2026-10-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00455-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00455-DOC-2-V1','EXP-00455-DOC-2',1,'USR-00002','2026-10-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00455-DOC-3-V1','EXP-00455-DOC-3',1,'USR-00002','2026-10-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00455-DOC-4-V1','EXP-00455-DOC-4',1,'USR-00002','2026-10-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00456-DOC-1-V1','EXP-00456-DOC-1',1,'USR-00002','2026-10-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00456-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00456-DOC-2-V1','EXP-00456-DOC-2',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00456-DOC-3-V1','EXP-00456-DOC-3',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00457-DOC-1-V1','EXP-00457-DOC-1',1,'USR-00002','2026-10-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00457-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00457-DOC-2-V1','EXP-00457-DOC-2',1,'USR-00002','2026-10-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00458-DOC-1-V1','EXP-00458-DOC-1',1,'USR-00002','2026-10-31','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00458-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00458-DOC-2-V1','EXP-00458-DOC-2',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00458-DOC-3-V1','EXP-00458-DOC-3',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00459-DOC-1-V1','EXP-00459-DOC-1',1,'USR-00002','2026-10-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00459-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00459-DOC-2-V1','EXP-00459-DOC-2',1,'USR-00002','2026-10-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00459-DOC-3-V1','EXP-00459-DOC-3',1,'USR-00002','2026-10-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00459-DOC-4-V1','EXP-00459-DOC-4',1,'USR-00002','2026-10-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00460-DOC-1-V1','EXP-00460-DOC-1',1,'USR-00002','2026-10-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00460-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00460-DOC-2-V1','EXP-00460-DOC-2',1,'USR-00002','2026-10-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00460-DOC-3-V1','EXP-00460-DOC-3',1,'USR-00002','2026-10-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00461-DOC-1-V1','EXP-00461-DOC-1',1,'USR-00002','2026-10-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00461-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00461-DOC-2-V1','EXP-00461-DOC-2',1,'USR-00002','2026-10-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00461-DOC-3-V1','EXP-00461-DOC-3',1,'USR-00002','2026-10-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00462-DOC-1-V1','EXP-00462-DOC-1',1,'USR-00002','2026-10-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00462-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00462-DOC-2-V1','EXP-00462-DOC-2',1,'USR-00002','2026-10-10',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00462-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00463-DOC-1-V1','EXP-00463-DOC-1',1,'USR-00002','2026-10-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00463-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00463-DOC-2-V1','EXP-00463-DOC-2',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00464-DOC-1-V1','EXP-00464-DOC-1',1,'USR-00002','2026-10-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00464-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00464-DOC-2-V1','EXP-00464-DOC-2',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00464-DOC-3-V1','EXP-00464-DOC-3',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00464-DOC-4-V1','EXP-00464-DOC-4',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00465-DOC-1-V1','EXP-00465-DOC-1',1,'USR-00002','2026-10-14','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00465-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00465-DOC-2-V1','EXP-00465-DOC-2',1,'USR-00002','2026-10-14',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00465-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00465-DOC-3-V1','EXP-00465-DOC-3',1,'USR-00002','2026-10-14',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00465-DOC-3
Tipo: Justificante
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00466-DOC-1-V1','EXP-00466-DOC-1',1,'USR-00002','2026-10-01','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00466-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00466-DOC-2-V1','EXP-00466-DOC-2',1,'USR-00002','2026-10-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00466-DOC-3-V1','EXP-00466-DOC-3',1,'USR-00002','2026-10-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00466-DOC-4-V1','EXP-00466-DOC-4',1,'USR-00002','2026-10-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00467-DOC-1-V1','EXP-00467-DOC-1',1,'USR-00002','2026-10-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00467-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00467-DOC-2-V1','EXP-00467-DOC-2',1,'USR-00002','2026-10-16',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00467-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00467-DOC-3-V1','EXP-00467-DOC-3',1,'USR-00002','2026-10-16','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00467-DOC-3
Tipo: Justificante
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00468-DOC-1-V1','EXP-00468-DOC-1',1,'USR-00002','2026-10-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00468-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00468-DOC-2-V1','EXP-00468-DOC-2',1,'USR-00002','2026-10-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00469-DOC-1-V1','EXP-00469-DOC-1',1,'USR-00002','2026-10-29','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00469-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00469-DOC-2-V1','EXP-00469-DOC-2',1,'USR-00002','2026-10-29',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00469-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00469-DOC-3-V1','EXP-00469-DOC-3',1,'USR-00002','2026-10-29',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00469-DOC-3
Tipo: Justificante
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00469-DOC-4-V1','EXP-00469-DOC-4',1,'USR-00002','2026-10-29','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00469-DOC-4
Tipo: Formulario
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00470-DOC-1-V1','EXP-00470-DOC-1',1,'USR-00002','2026-10-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00470-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00470-DOC-2-V1','EXP-00470-DOC-2',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00471-DOC-1-V1','EXP-00471-DOC-1',1,'USR-00002','2026-10-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00471-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00471-DOC-2-V1','EXP-00471-DOC-2',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00471-DOC-3-V1','EXP-00471-DOC-3',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00471-DOC-4-V1','EXP-00471-DOC-4',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00472-DOC-1-V1','EXP-00472-DOC-1',1,'USR-00002','2026-10-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00472-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00472-DOC-2-V1','EXP-00472-DOC-2',1,'USR-00002','2026-10-28',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00472-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00472-DOC-3-V1','EXP-00472-DOC-3',1,'USR-00002','2026-10-28','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00472-DOC-3
Tipo: Justificante
Fecha: 2026-10-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00473-DOC-1-V1','EXP-00473-DOC-1',1,'USR-00002','2026-10-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00473-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00473-DOC-2-V1','EXP-00473-DOC-2',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00473-DOC-3-V1','EXP-00473-DOC-3',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00474-DOC-1-V1','EXP-00474-DOC-1',1,'USR-00002','2026-10-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00474-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00474-DOC-2-V1','EXP-00474-DOC-2',1,'USR-00002','2026-10-29',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00474-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00474-DOC-3-V1','EXP-00474-DOC-3',1,'USR-00002','2026-10-29','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00474-DOC-3
Tipo: Justificante
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00474-DOC-4-V1','EXP-00474-DOC-4',1,'USR-00002','2026-10-29',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00474-DOC-4
Tipo: Formulario
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00475-DOC-1-V1','EXP-00475-DOC-1',1,'USR-00002','2026-10-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00475-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00475-DOC-2-V1','EXP-00475-DOC-2',1,'USR-00002','2026-10-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00476-DOC-1-V1','EXP-00476-DOC-1',1,'USR-00002','2026-10-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00476-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00476-DOC-2-V1','EXP-00476-DOC-2',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00477-DOC-1-V1','EXP-00477-DOC-1',1,'USR-00002','2026-10-29','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00477-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00477-DOC-2-V1','EXP-00477-DOC-2',1,'USR-00002','2026-10-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00477-DOC-3-V1','EXP-00477-DOC-3',1,'USR-00002','2026-10-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00477-DOC-4-V1','EXP-00477-DOC-4',1,'USR-00002','2026-10-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00478-DOC-1-V1','EXP-00478-DOC-1',1,'USR-00002','2026-10-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00478-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00478-DOC-2-V1','EXP-00478-DOC-2',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00478-DOC-3-V1','EXP-00478-DOC-3',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00479-DOC-1-V1','EXP-00479-DOC-1',1,'USR-00002','2026-10-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00479-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00479-DOC-2-V1','EXP-00479-DOC-2',1,'USR-00002','2026-10-01',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00479-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00480-DOC-1-V1','EXP-00480-DOC-1',1,'USR-00002','2026-10-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00480-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00480-DOC-2-V1','EXP-00480-DOC-2',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00480-DOC-3-V1','EXP-00480-DOC-3',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00481-DOC-1-V1','EXP-00481-DOC-1',1,'USR-00002','2026-10-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00481-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00481-DOC-2-V1','EXP-00481-DOC-2',1,'USR-00002','2026-10-24',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00481-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00482-DOC-1-V1','EXP-00482-DOC-1',1,'USR-00002','2026-10-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00482-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00482-DOC-2-V1','EXP-00482-DOC-2',1,'USR-00002','2026-10-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00482-DOC-3-V1','EXP-00482-DOC-3',1,'USR-00002','2026-10-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00482-DOC-4-V1','EXP-00482-DOC-4',1,'USR-00002','2026-10-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00483-DOC-1-V1','EXP-00483-DOC-1',1,'USR-00002','2026-10-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00483-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00483-DOC-2-V1','EXP-00483-DOC-2',1,'USR-00002','2026-10-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00484-DOC-1-V1','EXP-00484-DOC-1',1,'USR-00002','2026-10-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00484-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00484-DOC-2-V1','EXP-00484-DOC-2',1,'USR-00002','2026-10-14','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00484-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00484-DOC-3-V1','EXP-00484-DOC-3',1,'USR-00002','2026-10-14',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00484-DOC-3
Tipo: Justificante
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00485-DOC-1-V1','EXP-00485-DOC-1',1,'USR-00002','2026-10-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00485-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00485-DOC-2-V1','EXP-00485-DOC-2',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00485-DOC-3-V1','EXP-00485-DOC-3',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00486-DOC-1-V1','EXP-00486-DOC-1',1,'USR-00002','2026-10-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00486-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00486-DOC-2-V1','EXP-00486-DOC-2',1,'USR-00002','2026-10-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00486-DOC-3-V1','EXP-00486-DOC-3',1,'USR-00002','2026-10-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00487-DOC-1-V1','EXP-00487-DOC-1',1,'USR-00002','2026-10-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00487-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00487-DOC-2-V1','EXP-00487-DOC-2',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00487-DOC-3-V1','EXP-00487-DOC-3',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00487-DOC-4-V1','EXP-00487-DOC-4',1,'USR-00002','2026-10-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00488-DOC-1-V1','EXP-00488-DOC-1',1,'USR-00002','2026-10-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00488-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00488-DOC-2-V1','EXP-00488-DOC-2',1,'USR-00002','2026-10-16',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00488-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00488-DOC-3-V1','EXP-00488-DOC-3',1,'USR-00002','2026-10-16',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00488-DOC-3
Tipo: Justificante
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00489-DOC-1-V1','EXP-00489-DOC-1',1,'USR-00002','2026-10-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00489-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00489-DOC-2-V1','EXP-00489-DOC-2',1,'USR-00002','2026-10-18',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00489-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00489-DOC-3-V1','EXP-00489-DOC-3',1,'USR-00002','2026-10-18',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00489-DOC-3
Tipo: Justificante
Fecha: 2026-10-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00489-DOC-4-V1','EXP-00489-DOC-4',1,'USR-00002','2026-10-18','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00489-DOC-4
Tipo: Formulario
Fecha: 2026-10-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00490-DOC-1-V1','EXP-00490-DOC-1',1,'USR-00002','2026-10-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00490-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00490-DOC-2-V1','EXP-00490-DOC-2',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00490-DOC-3-V1','EXP-00490-DOC-3',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00491-DOC-1-V1','EXP-00491-DOC-1',1,'USR-00002','2026-10-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00491-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00491-DOC-2-V1','EXP-00491-DOC-2',1,'USR-00002','2026-10-24',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00491-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00491-DOC-3-V1','EXP-00491-DOC-3',1,'USR-00002','2026-10-24','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00491-DOC-3
Tipo: Justificante
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00491-DOC-4-V1','EXP-00491-DOC-4',1,'USR-00002','2026-10-24',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00491-DOC-4
Tipo: Formulario
Fecha: 2026-10-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00492-DOC-1-V1','EXP-00492-DOC-1',1,'USR-00002','2026-10-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00492-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00492-DOC-2-V1','EXP-00492-DOC-2',1,'USR-00002','2026-10-21','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00492-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00492-DOC-3-V1','EXP-00492-DOC-3',1,'USR-00002','2026-10-21',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00492-DOC-3
Tipo: Justificante
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00493-DOC-1-V1','EXP-00493-DOC-1',1,'USR-00002','2026-10-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00493-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00493-DOC-2-V1','EXP-00493-DOC-2',1,'USR-00002','2026-10-21','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00493-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00494-DOC-1-V1','EXP-00494-DOC-1',1,'USR-00002','2026-10-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00494-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00494-DOC-2-V1','EXP-00494-DOC-2',1,'USR-00002','2026-10-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00494-DOC-3-V1','EXP-00494-DOC-3',1,'USR-00002','2026-10-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00495-DOC-1-V1','EXP-00495-DOC-1',1,'USR-00002','2026-10-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00495-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00495-DOC-2-V1','EXP-00495-DOC-2',1,'USR-00002','2026-10-01',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00495-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00495-DOC-3-V1','EXP-00495-DOC-3',1,'USR-00002','2026-10-01','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00495-DOC-3
Tipo: Justificante
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00496-DOC-1-V1','EXP-00496-DOC-1',1,'USR-00002','2026-10-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00496-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00496-DOC-2-V1','EXP-00496-DOC-2',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00496-DOC-3-V1','EXP-00496-DOC-3',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00496-DOC-4-V1','EXP-00496-DOC-4',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00497-DOC-1-V1','EXP-00497-DOC-1',1,'USR-00002','2026-10-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00497-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00497-DOC-2-V1','EXP-00497-DOC-2',1,'USR-00002','2026-10-15','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00497-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00497-DOC-3-V1','EXP-00497-DOC-3',1,'USR-00002','2026-10-15',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00497-DOC-3
Tipo: Justificante
Fecha: 2026-10-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00497-DOC-4-V1','EXP-00497-DOC-4',1,'USR-00002','2026-10-15',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00497-DOC-4
Tipo: Formulario
Fecha: 2026-10-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00498-DOC-1-V1','EXP-00498-DOC-1',1,'USR-00002','2026-10-06','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00498-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00498-DOC-2-V1','EXP-00498-DOC-2',1,'USR-00002','2026-10-06',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00498-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00499-DOC-1-V1','EXP-00499-DOC-1',1,'USR-00002','2026-10-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00499-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00499-DOC-2-V1','EXP-00499-DOC-2',1,'USR-00002','2026-10-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00499-DOC-3-V1','EXP-00499-DOC-3',1,'USR-00002','2026-10-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00500-DOC-1-V1','EXP-00500-DOC-1',1,'USR-00002','2026-10-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00500-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00500-DOC-2-V1','EXP-00500-DOC-2',1,'USR-00002','2026-10-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00501-DOC-1-V1','EXP-00501-DOC-1',1,'USR-00002','2026-10-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00501-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00501-DOC-2-V1','EXP-00501-DOC-2',1,'USR-00002','2026-10-31',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00501-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00501-DOC-3-V1','EXP-00501-DOC-3',1,'USR-00002','2026-10-31','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00501-DOC-3
Tipo: Justificante
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00501-DOC-4-V1','EXP-00501-DOC-4',1,'USR-00002','2026-10-31',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00501-DOC-4
Tipo: Formulario
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00502-DOC-1-V1','EXP-00502-DOC-1',1,'USR-00002','2026-10-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00502-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00502-DOC-2-V1','EXP-00502-DOC-2',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00502-DOC-3-V1','EXP-00502-DOC-3',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00502-DOC-4-V1','EXP-00502-DOC-4',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00503-DOC-1-V1','EXP-00503-DOC-1',1,'USR-00002','2026-10-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00503-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00503-DOC-2-V1','EXP-00503-DOC-2',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00503-DOC-3-V1','EXP-00503-DOC-3',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00503-DOC-4-V1','EXP-00503-DOC-4',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00504-DOC-1-V1','EXP-00504-DOC-1',1,'USR-00002','2026-10-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00504-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00504-DOC-2-V1','EXP-00504-DOC-2',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00504-DOC-3-V1','EXP-00504-DOC-3',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00505-DOC-1-V1','EXP-00505-DOC-1',1,'USR-00002','2026-10-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00505-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00505-DOC-2-V1','EXP-00505-DOC-2',1,'USR-00002','2026-10-19',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00505-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00505-DOC-3-V1','EXP-00505-DOC-3',1,'USR-00002','2026-10-19','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00505-DOC-3
Tipo: Justificante
Fecha: 2026-10-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00505-DOC-4-V1','EXP-00505-DOC-4',1,'USR-00002','2026-10-19',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00505-DOC-4
Tipo: Formulario
Fecha: 2026-10-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00506-DOC-1-V1','EXP-00506-DOC-1',1,'USR-00002','2026-10-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00506-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00506-DOC-2-V1','EXP-00506-DOC-2',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00506-DOC-3-V1','EXP-00506-DOC-3',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00506-DOC-4-V1','EXP-00506-DOC-4',1,'USR-00002','2026-10-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00507-DOC-1-V1','EXP-00507-DOC-1',1,'USR-00002','2026-10-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00507-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00507-DOC-2-V1','EXP-00507-DOC-2',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00508-DOC-1-V1','EXP-00508-DOC-1',1,'USR-00002','2026-10-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00508-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00508-DOC-2-V1','EXP-00508-DOC-2',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00509-DOC-1-V1','EXP-00509-DOC-1',1,'USR-00002','2026-10-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00509-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00509-DOC-2-V1','EXP-00509-DOC-2',1,'USR-00002','2026-10-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00510-DOC-1-V1','EXP-00510-DOC-1',1,'USR-00002','2026-10-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00510-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00510-DOC-2-V1','EXP-00510-DOC-2',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00510-DOC-3-V1','EXP-00510-DOC-3',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00511-DOC-1-V1','EXP-00511-DOC-1',1,'USR-00002','2026-10-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00511-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00511-DOC-2-V1','EXP-00511-DOC-2',1,'USR-00002','2026-10-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00511-DOC-3-V1','EXP-00511-DOC-3',1,'USR-00002','2026-10-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00511-DOC-4-V1','EXP-00511-DOC-4',1,'USR-00002','2026-10-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00512-DOC-1-V1','EXP-00512-DOC-1',1,'USR-00002','2026-10-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00512-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00512-DOC-2-V1','EXP-00512-DOC-2',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00513-DOC-1-V1','EXP-00513-DOC-1',1,'USR-00002','2026-10-05','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00513-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00513-DOC-2-V1','EXP-00513-DOC-2',1,'USR-00002','2026-10-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00514-DOC-1-V1','EXP-00514-DOC-1',1,'USR-00002','2026-10-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00514-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00514-DOC-2-V1','EXP-00514-DOC-2',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00515-DOC-1-V1','EXP-00515-DOC-1',1,'USR-00002','2026-10-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00515-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00515-DOC-2-V1','EXP-00515-DOC-2',1,'USR-00002','2026-10-05',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00515-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00515-DOC-3-V1','EXP-00515-DOC-3',1,'USR-00002','2026-10-05','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00515-DOC-3
Tipo: Justificante
Fecha: 2026-10-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00515-DOC-4-V1','EXP-00515-DOC-4',1,'USR-00002','2026-10-05',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00515-DOC-4
Tipo: Formulario
Fecha: 2026-10-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00516-DOC-1-V1','EXP-00516-DOC-1',1,'USR-00002','2026-10-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00516-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00516-DOC-2-V1','EXP-00516-DOC-2',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00516-DOC-3-V1','EXP-00516-DOC-3',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00517-DOC-1-V1','EXP-00517-DOC-1',1,'USR-00002','2026-10-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00517-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00517-DOC-2-V1','EXP-00517-DOC-2',1,'USR-00002','2026-10-31','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00517-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00517-DOC-3-V1','EXP-00517-DOC-3',1,'USR-00002','2026-10-31',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00517-DOC-3
Tipo: Justificante
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00517-DOC-4-V1','EXP-00517-DOC-4',1,'USR-00002','2026-10-31',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00517-DOC-4
Tipo: Formulario
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00518-DOC-1-V1','EXP-00518-DOC-1',1,'USR-00002','2026-10-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00518-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00518-DOC-2-V1','EXP-00518-DOC-2',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00518-DOC-3-V1','EXP-00518-DOC-3',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00519-DOC-1-V1','EXP-00519-DOC-1',1,'USR-00002','2026-10-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00519-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00519-DOC-2-V1','EXP-00519-DOC-2',1,'USR-00002','2026-10-16',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00519-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00519-DOC-3-V1','EXP-00519-DOC-3',1,'USR-00002','2026-10-16',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00519-DOC-3
Tipo: Justificante
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00520-DOC-1-V1','EXP-00520-DOC-1',1,'USR-00002','2026-10-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00520-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00520-DOC-2-V1','EXP-00520-DOC-2',1,'USR-00002','2026-10-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00521-DOC-1-V1','EXP-00521-DOC-1',1,'USR-00002','2026-10-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00521-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00521-DOC-2-V1','EXP-00521-DOC-2',1,'USR-00002','2026-10-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00521-DOC-3-V1','EXP-00521-DOC-3',1,'USR-00002','2026-10-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00522-DOC-1-V1','EXP-00522-DOC-1',1,'USR-00002','2026-10-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00522-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00522-DOC-2-V1','EXP-00522-DOC-2',1,'USR-00002','2026-10-09','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00522-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00522-DOC-3-V1','EXP-00522-DOC-3',1,'USR-00002','2026-10-09',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00522-DOC-3
Tipo: Justificante
Fecha: 2026-10-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00523-DOC-1-V1','EXP-00523-DOC-1',1,'USR-00002','2026-10-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00523-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00523-DOC-2-V1','EXP-00523-DOC-2',1,'USR-00002','2026-10-03','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00523-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00523-DOC-3-V1','EXP-00523-DOC-3',1,'USR-00002','2026-10-03',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00523-DOC-3
Tipo: Justificante
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00523-DOC-4-V1','EXP-00523-DOC-4',1,'USR-00002','2026-10-03',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00523-DOC-4
Tipo: Formulario
Fecha: 2026-10-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00524-DOC-1-V1','EXP-00524-DOC-1',1,'USR-00002','2026-10-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00524-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00524-DOC-2-V1','EXP-00524-DOC-2',1,'USR-00002','2026-10-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00524-DOC-3-V1','EXP-00524-DOC-3',1,'USR-00002','2026-10-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00524-DOC-4-V1','EXP-00524-DOC-4',1,'USR-00002','2026-10-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00525-DOC-1-V1','EXP-00525-DOC-1',1,'USR-00002','2026-10-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00525-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00525-DOC-2-V1','EXP-00525-DOC-2',1,'USR-00002','2026-10-15',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00525-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00526-DOC-1-V1','EXP-00526-DOC-1',1,'USR-00002','2026-10-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00526-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00526-DOC-2-V1','EXP-00526-DOC-2',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00526-DOC-3-V1','EXP-00526-DOC-3',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00527-DOC-1-V1','EXP-00527-DOC-1',1,'USR-00002','2026-10-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00527-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00527-DOC-2-V1','EXP-00527-DOC-2',1,'USR-00002','2026-10-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00528-DOC-1-V1','EXP-00528-DOC-1',1,'USR-00002','2026-10-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00528-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00528-DOC-2-V1','EXP-00528-DOC-2',1,'USR-00002','2026-10-20','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00528-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00528-DOC-3-V1','EXP-00528-DOC-3',1,'USR-00002','2026-10-20',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00528-DOC-3
Tipo: Justificante
Fecha: 2026-10-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00529-DOC-1-V1','EXP-00529-DOC-1',1,'USR-00002','2026-10-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00529-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00529-DOC-2-V1','EXP-00529-DOC-2',1,'USR-00002','2026-10-01','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00529-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00529-DOC-3-V1','EXP-00529-DOC-3',1,'USR-00002','2026-10-01',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00529-DOC-3
Tipo: Justificante
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00529-DOC-4-V1','EXP-00529-DOC-4',1,'USR-00002','2026-10-01',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00529-DOC-4
Tipo: Formulario
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00530-DOC-1-V1','EXP-00530-DOC-1',1,'USR-00002','2026-10-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00530-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00530-DOC-2-V1','EXP-00530-DOC-2',1,'USR-00002','2026-10-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00530-DOC-3-V1','EXP-00530-DOC-3',1,'USR-00002','2026-10-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00530-DOC-4-V1','EXP-00530-DOC-4',1,'USR-00002','2026-10-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00531-DOC-1-V1','EXP-00531-DOC-1',1,'USR-00002','2026-10-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00531-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00531-DOC-2-V1','EXP-00531-DOC-2',1,'USR-00002','2026-10-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00531-DOC-3-V1','EXP-00531-DOC-3',1,'USR-00002','2026-10-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00532-DOC-1-V1','EXP-00532-DOC-1',1,'USR-00002','2026-10-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00532-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00532-DOC-2-V1','EXP-00532-DOC-2',1,'USR-00002','2026-10-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00533-DOC-1-V1','EXP-00533-DOC-1',1,'USR-00002','2026-10-14','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00533-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00533-DOC-2-V1','EXP-00533-DOC-2',1,'USR-00002','2026-10-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00534-DOC-1-V1','EXP-00534-DOC-1',1,'USR-00002','2026-10-28',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00534-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-28
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00534-DOC-2-V1','EXP-00534-DOC-2',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00534-DOC-3-V1','EXP-00534-DOC-3',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00534-DOC-4-V1','EXP-00534-DOC-4',1,'USR-00002','2026-10-28',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00535-DOC-1-V1','EXP-00535-DOC-1',1,'USR-00002','2026-10-22','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00535-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00535-DOC-2-V1','EXP-00535-DOC-2',1,'USR-00002','2026-10-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00535-DOC-3-V1','EXP-00535-DOC-3',1,'USR-00002','2026-10-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00535-DOC-4-V1','EXP-00535-DOC-4',1,'USR-00002','2026-10-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00536-DOC-1-V1','EXP-00536-DOC-1',1,'USR-00002','2026-10-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00536-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00536-DOC-2-V1','EXP-00536-DOC-2',1,'USR-00002','2026-10-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00536-DOC-3-V1','EXP-00536-DOC-3',1,'USR-00002','2026-10-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00536-DOC-4-V1','EXP-00536-DOC-4',1,'USR-00002','2026-10-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00537-DOC-1-V1','EXP-00537-DOC-1',1,'USR-00002','2026-10-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00537-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00537-DOC-2-V1','EXP-00537-DOC-2',1,'USR-00002','2026-10-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00537-DOC-3-V1','EXP-00537-DOC-3',1,'USR-00002','2026-10-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00538-DOC-1-V1','EXP-00538-DOC-1',1,'USR-00002','2026-10-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00538-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00538-DOC-2-V1','EXP-00538-DOC-2',1,'USR-00002','2026-10-29','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00538-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00539-DOC-1-V1','EXP-00539-DOC-1',1,'USR-00002','2026-10-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00539-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00539-DOC-2-V1','EXP-00539-DOC-2',1,'USR-00002','2026-10-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00539-DOC-3-V1','EXP-00539-DOC-3',1,'USR-00002','2026-10-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00540-DOC-1-V1','EXP-00540-DOC-1',1,'USR-00002','2026-10-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00540-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00540-DOC-2-V1','EXP-00540-DOC-2',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00540-DOC-3-V1','EXP-00540-DOC-3',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00540-DOC-4-V1','EXP-00540-DOC-4',1,'USR-00002','2026-10-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00541-DOC-1-V1','EXP-00541-DOC-1',1,'USR-00002','2026-10-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00541-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00541-DOC-2-V1','EXP-00541-DOC-2',1,'USR-00002','2026-10-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00541-DOC-3-V1','EXP-00541-DOC-3',1,'USR-00002','2026-10-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00541-DOC-4-V1','EXP-00541-DOC-4',1,'USR-00002','2026-10-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00542-DOC-1-V1','EXP-00542-DOC-1',1,'USR-00002','2026-10-19','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00542-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00542-DOC-2-V1','EXP-00542-DOC-2',1,'USR-00002','2026-10-19',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00542-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00543-DOC-1-V1','EXP-00543-DOC-1',1,'USR-00002','2026-10-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00543-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00543-DOC-2-V1','EXP-00543-DOC-2',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00544-DOC-1-V1','EXP-00544-DOC-1',1,'USR-00002','2026-10-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00544-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00544-DOC-2-V1','EXP-00544-DOC-2',1,'USR-00002','2026-10-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00544-DOC-3-V1','EXP-00544-DOC-3',1,'USR-00002','2026-10-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00544-DOC-4-V1','EXP-00544-DOC-4',1,'USR-00002','2026-10-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00545-DOC-1-V1','EXP-00545-DOC-1',1,'USR-00002','2026-10-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00545-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00545-DOC-2-V1','EXP-00545-DOC-2',1,'USR-00002','2026-10-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00545-DOC-3-V1','EXP-00545-DOC-3',1,'USR-00002','2026-10-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00546-DOC-1-V1','EXP-00546-DOC-1',1,'USR-00002','2026-10-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00546-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00546-DOC-2-V1','EXP-00546-DOC-2',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00547-DOC-1-V1','EXP-00547-DOC-1',1,'USR-00002','2026-10-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00547-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00547-DOC-2-V1','EXP-00547-DOC-2',1,'USR-00002','2026-10-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00547-DOC-3-V1','EXP-00547-DOC-3',1,'USR-00002','2026-10-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00548-DOC-1-V1','EXP-00548-DOC-1',1,'USR-00002','2026-10-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00548-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00548-DOC-2-V1','EXP-00548-DOC-2',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00548-DOC-3-V1','EXP-00548-DOC-3',1,'USR-00002','2026-10-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00549-DOC-1-V1','EXP-00549-DOC-1',1,'USR-00002','2026-10-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00549-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00549-DOC-2-V1','EXP-00549-DOC-2',1,'USR-00002','2026-10-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00550-DOC-1-V1','EXP-00550-DOC-1',1,'USR-00002','2026-10-14','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00550-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00550-DOC-2-V1','EXP-00550-DOC-2',1,'USR-00002','2026-10-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00551-DOC-1-V1','EXP-00551-DOC-1',1,'USR-00002','2026-10-31',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00551-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-31
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00551-DOC-2-V1','EXP-00551-DOC-2',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00551-DOC-3-V1','EXP-00551-DOC-3',1,'USR-00002','2026-10-31',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00552-DOC-1-V1','EXP-00552-DOC-1',1,'USR-00002','2026-10-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00552-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00552-DOC-2-V1','EXP-00552-DOC-2',1,'USR-00002','2026-10-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00553-DOC-1-V1','EXP-00553-DOC-1',1,'USR-00002','2026-10-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00553-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00553-DOC-2-V1','EXP-00553-DOC-2',1,'USR-00002','2026-10-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00553-DOC-3-V1','EXP-00553-DOC-3',1,'USR-00002','2026-10-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00554-DOC-1-V1','EXP-00554-DOC-1',1,'USR-00002','2026-10-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00554-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00554-DOC-2-V1','EXP-00554-DOC-2',1,'USR-00002','2026-10-13',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00554-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00554-DOC-3-V1','EXP-00554-DOC-3',1,'USR-00002','2026-10-13','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00554-DOC-3
Tipo: Justificante
Fecha: 2026-10-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00555-DOC-1-V1','EXP-00555-DOC-1',1,'USR-00002','2026-10-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00555-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00555-DOC-2-V1','EXP-00555-DOC-2',1,'USR-00002','2026-10-04',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00555-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00556-DOC-1-V1','EXP-00556-DOC-1',1,'USR-00002','2026-10-06','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00556-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00556-DOC-2-V1','EXP-00556-DOC-2',1,'USR-00002','2026-10-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00556-DOC-3-V1','EXP-00556-DOC-3',1,'USR-00002','2026-10-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00557-DOC-1-V1','EXP-00557-DOC-1',1,'USR-00002','2026-10-06','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00557-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00557-DOC-2-V1','EXP-00557-DOC-2',1,'USR-00002','2026-10-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00558-DOC-1-V1','EXP-00558-DOC-1',1,'USR-00002','2026-10-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00558-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00558-DOC-2-V1','EXP-00558-DOC-2',1,'USR-00002','2026-10-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00559-DOC-1-V1','EXP-00559-DOC-1',1,'USR-00002','2026-10-29',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00559-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-29
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00559-DOC-2-V1','EXP-00559-DOC-2',1,'USR-00002','2026-10-29',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00560-DOC-1-V1','EXP-00560-DOC-1',1,'USR-00002','2026-10-01','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00560-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00560-DOC-2-V1','EXP-00560-DOC-2',1,'USR-00002','2026-10-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00560-DOC-3-V1','EXP-00560-DOC-3',1,'USR-00002','2026-10-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00560-DOC-4-V1','EXP-00560-DOC-4',1,'USR-00002','2026-10-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00561-DOC-1-V1','EXP-00561-DOC-1',1,'USR-00002','2026-10-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00561-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00561-DOC-2-V1','EXP-00561-DOC-2',1,'USR-00002','2026-10-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00562-DOC-1-V1','EXP-00562-DOC-1',1,'USR-00002','2026-10-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00562-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00562-DOC-2-V1','EXP-00562-DOC-2',1,'USR-00002','2026-10-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00563-DOC-1-V1','EXP-00563-DOC-1',1,'USR-00002','2026-10-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00563-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00563-DOC-2-V1','EXP-00563-DOC-2',1,'USR-00002','2026-10-10','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00563-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-10-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00563-DOC-3-V1','EXP-00563-DOC-3',1,'USR-00002','2026-10-10',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00563-DOC-3
Tipo: Justificante
Fecha: 2026-10-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00563-DOC-4-V1','EXP-00563-DOC-4',1,'USR-00002','2026-10-10',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00563-DOC-4
Tipo: Formulario
Fecha: 2026-10-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00564-DOC-1-V1','EXP-00564-DOC-1',1,'USR-00002','2026-10-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00564-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00564-DOC-2-V1','EXP-00564-DOC-2',1,'USR-00002','2026-10-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00564-DOC-3-V1','EXP-00564-DOC-3',1,'USR-00002','2026-10-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00564-DOC-4-V1','EXP-00564-DOC-4',1,'USR-00002','2026-10-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00565-DOC-1-V1','EXP-00565-DOC-1',1,'USR-00002','2026-10-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00565-DOC-1
Tipo: Documento de identidad
Fecha: 2026-10-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00565-DOC-2-V1','EXP-00565-DOC-2',1,'USR-00002','2026-10-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00565-DOC-3-V1','EXP-00565-DOC-3',1,'USR-00002','2026-10-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00565-DOC-4-V1','EXP-00565-DOC-4',1,'USR-00002','2026-10-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00566-DOC-1-V1','EXP-00566-DOC-1',1,'USR-00002','2026-11-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00566-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00566-DOC-2-V1','EXP-00566-DOC-2',1,'USR-00002','2026-11-06','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00566-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00567-DOC-1-V1','EXP-00567-DOC-1',1,'USR-00002','2026-11-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00567-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00567-DOC-2-V1','EXP-00567-DOC-2',1,'USR-00002','2026-11-18',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00567-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00567-DOC-3-V1','EXP-00567-DOC-3',1,'USR-00002','2026-11-18','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00567-DOC-3
Tipo: Justificante
Fecha: 2026-11-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00568-DOC-1-V1','EXP-00568-DOC-1',1,'USR-00002','2026-11-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00568-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00568-DOC-2-V1','EXP-00568-DOC-2',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00568-DOC-3-V1','EXP-00568-DOC-3',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00569-DOC-1-V1','EXP-00569-DOC-1',1,'USR-00002','2026-11-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00569-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00569-DOC-2-V1','EXP-00569-DOC-2',1,'USR-00002','2026-11-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00569-DOC-3-V1','EXP-00569-DOC-3',1,'USR-00002','2026-11-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00570-DOC-1-V1','EXP-00570-DOC-1',1,'USR-00002','2026-11-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00570-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00570-DOC-2-V1','EXP-00570-DOC-2',1,'USR-00002','2026-11-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00570-DOC-3-V1','EXP-00570-DOC-3',1,'USR-00002','2026-11-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00570-DOC-4-V1','EXP-00570-DOC-4',1,'USR-00002','2026-11-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00571-DOC-1-V1','EXP-00571-DOC-1',1,'USR-00002','2026-11-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00571-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00571-DOC-2-V1','EXP-00571-DOC-2',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00571-DOC-3-V1','EXP-00571-DOC-3',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00571-DOC-4-V1','EXP-00571-DOC-4',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00572-DOC-1-V1','EXP-00572-DOC-1',1,'USR-00002','2026-11-08','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00572-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00572-DOC-2-V1','EXP-00572-DOC-2',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00572-DOC-3-V1','EXP-00572-DOC-3',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00573-DOC-1-V1','EXP-00573-DOC-1',1,'USR-00002','2026-11-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00573-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00573-DOC-2-V1','EXP-00573-DOC-2',1,'USR-00002','2026-11-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00574-DOC-1-V1','EXP-00574-DOC-1',1,'USR-00002','2026-11-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00574-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00574-DOC-2-V1','EXP-00574-DOC-2',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00575-DOC-1-V1','EXP-00575-DOC-1',1,'USR-00002','2026-11-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00575-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00575-DOC-2-V1','EXP-00575-DOC-2',1,'USR-00002','2026-11-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00575-DOC-3-V1','EXP-00575-DOC-3',1,'USR-00002','2026-11-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00576-DOC-1-V1','EXP-00576-DOC-1',1,'USR-00002','2026-11-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00576-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00576-DOC-2-V1','EXP-00576-DOC-2',1,'USR-00002','2026-11-13',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00576-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00576-DOC-3-V1','EXP-00576-DOC-3',1,'USR-00002','2026-11-13','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00576-DOC-3
Tipo: Justificante
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00577-DOC-1-V1','EXP-00577-DOC-1',1,'USR-00002','2026-11-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00577-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00577-DOC-2-V1','EXP-00577-DOC-2',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00577-DOC-3-V1','EXP-00577-DOC-3',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00577-DOC-4-V1','EXP-00577-DOC-4',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00578-DOC-1-V1','EXP-00578-DOC-1',1,'USR-00002','2026-11-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00578-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00578-DOC-2-V1','EXP-00578-DOC-2',1,'USR-00002','2026-11-02','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00578-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00578-DOC-3-V1','EXP-00578-DOC-3',1,'USR-00002','2026-11-02',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00578-DOC-3
Tipo: Justificante
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00579-DOC-1-V1','EXP-00579-DOC-1',1,'USR-00002','2026-11-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00579-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00579-DOC-2-V1','EXP-00579-DOC-2',1,'USR-00002','2026-11-17','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00579-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00580-DOC-1-V1','EXP-00580-DOC-1',1,'USR-00002','2026-11-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00580-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00580-DOC-2-V1','EXP-00580-DOC-2',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00581-DOC-1-V1','EXP-00581-DOC-1',1,'USR-00002','2026-11-18','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00581-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00581-DOC-2-V1','EXP-00581-DOC-2',1,'USR-00002','2026-11-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00581-DOC-3-V1','EXP-00581-DOC-3',1,'USR-00002','2026-11-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00581-DOC-4-V1','EXP-00581-DOC-4',1,'USR-00002','2026-11-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00582-DOC-1-V1','EXP-00582-DOC-1',1,'USR-00002','2026-11-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00582-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00582-DOC-2-V1','EXP-00582-DOC-2',1,'USR-00002','2026-11-02',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00582-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00582-DOC-3-V1','EXP-00582-DOC-3',1,'USR-00002','2026-11-02','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00582-DOC-3
Tipo: Justificante
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00583-DOC-1-V1','EXP-00583-DOC-1',1,'USR-00002','2026-11-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00583-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00583-DOC-2-V1','EXP-00583-DOC-2',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00583-DOC-3-V1','EXP-00583-DOC-3',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00583-DOC-4-V1','EXP-00583-DOC-4',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00584-DOC-1-V1','EXP-00584-DOC-1',1,'USR-00002','2026-11-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00584-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00584-DOC-2-V1','EXP-00584-DOC-2',1,'USR-00002','2026-11-23','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00584-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00585-DOC-1-V1','EXP-00585-DOC-1',1,'USR-00002','2026-11-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00585-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00585-DOC-2-V1','EXP-00585-DOC-2',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00586-DOC-1-V1','EXP-00586-DOC-1',1,'USR-00002','2026-11-12','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00586-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00586-DOC-2-V1','EXP-00586-DOC-2',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00586-DOC-3-V1','EXP-00586-DOC-3',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00587-DOC-1-V1','EXP-00587-DOC-1',1,'USR-00002','2026-11-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00587-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00587-DOC-2-V1','EXP-00587-DOC-2',1,'USR-00002','2026-11-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00587-DOC-3-V1','EXP-00587-DOC-3',1,'USR-00002','2026-11-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00588-DOC-1-V1','EXP-00588-DOC-1',1,'USR-00002','2026-11-02','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00588-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00588-DOC-2-V1','EXP-00588-DOC-2',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00588-DOC-3-V1','EXP-00588-DOC-3',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00588-DOC-4-V1','EXP-00588-DOC-4',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00589-DOC-1-V1','EXP-00589-DOC-1',1,'USR-00002','2026-11-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00589-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00589-DOC-2-V1','EXP-00589-DOC-2',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00589-DOC-3-V1','EXP-00589-DOC-3',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00589-DOC-4-V1','EXP-00589-DOC-4',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00590-DOC-1-V1','EXP-00590-DOC-1',1,'USR-00002','2026-11-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00590-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00590-DOC-2-V1','EXP-00590-DOC-2',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00590-DOC-3-V1','EXP-00590-DOC-3',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00590-DOC-4-V1','EXP-00590-DOC-4',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00591-DOC-1-V1','EXP-00591-DOC-1',1,'USR-00002','2026-11-22','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00591-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00591-DOC-2-V1','EXP-00591-DOC-2',1,'USR-00002','2026-11-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00591-DOC-3-V1','EXP-00591-DOC-3',1,'USR-00002','2026-11-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00591-DOC-4-V1','EXP-00591-DOC-4',1,'USR-00002','2026-11-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00592-DOC-1-V1','EXP-00592-DOC-1',1,'USR-00002','2026-11-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00592-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00592-DOC-2-V1','EXP-00592-DOC-2',1,'USR-00002','2026-11-25',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00592-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00592-DOC-3-V1','EXP-00592-DOC-3',1,'USR-00002','2026-11-25','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00592-DOC-3
Tipo: Justificante
Fecha: 2026-11-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00593-DOC-1-V1','EXP-00593-DOC-1',1,'USR-00002','2026-11-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00593-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00593-DOC-2-V1','EXP-00593-DOC-2',1,'USR-00002','2026-11-22',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00593-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00594-DOC-1-V1','EXP-00594-DOC-1',1,'USR-00002','2026-11-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00594-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00594-DOC-2-V1','EXP-00594-DOC-2',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00595-DOC-1-V1','EXP-00595-DOC-1',1,'USR-00002','2026-11-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00595-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00595-DOC-2-V1','EXP-00595-DOC-2',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00595-DOC-3-V1','EXP-00595-DOC-3',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00595-DOC-4-V1','EXP-00595-DOC-4',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00596-DOC-1-V1','EXP-00596-DOC-1',1,'USR-00002','2026-11-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00596-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00596-DOC-2-V1','EXP-00596-DOC-2',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00596-DOC-3-V1','EXP-00596-DOC-3',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00596-DOC-4-V1','EXP-00596-DOC-4',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00597-DOC-1-V1','EXP-00597-DOC-1',1,'USR-00002','2026-11-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00597-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00597-DOC-2-V1','EXP-00597-DOC-2',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00597-DOC-3-V1','EXP-00597-DOC-3',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00598-DOC-1-V1','EXP-00598-DOC-1',1,'USR-00002','2026-11-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00598-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00598-DOC-2-V1','EXP-00598-DOC-2',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00598-DOC-3-V1','EXP-00598-DOC-3',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00599-DOC-1-V1','EXP-00599-DOC-1',1,'USR-00002','2026-11-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00599-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00599-DOC-2-V1','EXP-00599-DOC-2',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00600-DOC-1-V1','EXP-00600-DOC-1',1,'USR-00002','2026-11-12','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00600-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00600-DOC-2-V1','EXP-00600-DOC-2',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00600-DOC-3-V1','EXP-00600-DOC-3',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00600-DOC-4-V1','EXP-00600-DOC-4',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00601-DOC-1-V1','EXP-00601-DOC-1',1,'USR-00002','2026-11-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00601-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00601-DOC-2-V1','EXP-00601-DOC-2',1,'USR-00002','2026-11-05',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00601-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00601-DOC-3-V1','EXP-00601-DOC-3',1,'USR-00002','2026-11-05','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00601-DOC-3
Tipo: Justificante
Fecha: 2026-11-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00602-DOC-1-V1','EXP-00602-DOC-1',1,'USR-00002','2026-11-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00602-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00602-DOC-2-V1','EXP-00602-DOC-2',1,'USR-00002','2026-11-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00602-DOC-3-V1','EXP-00602-DOC-3',1,'USR-00002','2026-11-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00603-DOC-1-V1','EXP-00603-DOC-1',1,'USR-00002','2026-11-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00603-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00603-DOC-2-V1','EXP-00603-DOC-2',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00603-DOC-3-V1','EXP-00603-DOC-3',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00603-DOC-4-V1','EXP-00603-DOC-4',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00604-DOC-1-V1','EXP-00604-DOC-1',1,'USR-00002','2026-11-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00604-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00604-DOC-2-V1','EXP-00604-DOC-2',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00604-DOC-3-V1','EXP-00604-DOC-3',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00604-DOC-4-V1','EXP-00604-DOC-4',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00605-DOC-1-V1','EXP-00605-DOC-1',1,'USR-00002','2026-11-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00605-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00605-DOC-2-V1','EXP-00605-DOC-2',1,'USR-00002','2026-11-09',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00605-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00605-DOC-3-V1','EXP-00605-DOC-3',1,'USR-00002','2026-11-09',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00605-DOC-3
Tipo: Justificante
Fecha: 2026-11-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00606-DOC-1-V1','EXP-00606-DOC-1',1,'USR-00002','2026-11-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00606-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00606-DOC-2-V1','EXP-00606-DOC-2',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00606-DOC-3-V1','EXP-00606-DOC-3',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00607-DOC-1-V1','EXP-00607-DOC-1',1,'USR-00002','2026-11-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00607-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00607-DOC-2-V1','EXP-00607-DOC-2',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00607-DOC-3-V1','EXP-00607-DOC-3',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00608-DOC-1-V1','EXP-00608-DOC-1',1,'USR-00002','2026-11-23','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00608-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00608-DOC-2-V1','EXP-00608-DOC-2',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00609-DOC-1-V1','EXP-00609-DOC-1',1,'USR-00002','2026-11-20',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00609-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00609-DOC-2-V1','EXP-00609-DOC-2',1,'USR-00002','2026-11-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00610-DOC-1-V1','EXP-00610-DOC-1',1,'USR-00002','2026-11-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00610-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00610-DOC-2-V1','EXP-00610-DOC-2',1,'USR-00002','2026-11-07',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00610-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00610-DOC-3-V1','EXP-00610-DOC-3',1,'USR-00002','2026-11-07','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00610-DOC-3
Tipo: Justificante
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00610-DOC-4-V1','EXP-00610-DOC-4',1,'USR-00002','2026-11-07',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00610-DOC-4
Tipo: Formulario
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00611-DOC-1-V1','EXP-00611-DOC-1',1,'USR-00002','2026-11-06',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00611-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00611-DOC-2-V1','EXP-00611-DOC-2',1,'USR-00002','2026-11-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00612-DOC-1-V1','EXP-00612-DOC-1',1,'USR-00002','2026-11-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00612-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00612-DOC-2-V1','EXP-00612-DOC-2',1,'USR-00002','2026-11-21',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00612-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00612-DOC-3-V1','EXP-00612-DOC-3',1,'USR-00002','2026-11-21','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00612-DOC-3
Tipo: Justificante
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00613-DOC-1-V1','EXP-00613-DOC-1',1,'USR-00002','2026-11-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00613-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00613-DOC-2-V1','EXP-00613-DOC-2',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00613-DOC-3-V1','EXP-00613-DOC-3',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00614-DOC-1-V1','EXP-00614-DOC-1',1,'USR-00002','2026-11-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00614-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00614-DOC-2-V1','EXP-00614-DOC-2',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00614-DOC-3-V1','EXP-00614-DOC-3',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00614-DOC-4-V1','EXP-00614-DOC-4',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00615-DOC-1-V1','EXP-00615-DOC-1',1,'USR-00002','2026-11-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00615-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00615-DOC-2-V1','EXP-00615-DOC-2',1,'USR-00002','2026-11-10','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00615-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00616-DOC-1-V1','EXP-00616-DOC-1',1,'USR-00002','2026-11-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00616-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00616-DOC-2-V1','EXP-00616-DOC-2',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00617-DOC-1-V1','EXP-00617-DOC-1',1,'USR-00002','2026-11-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00617-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00617-DOC-2-V1','EXP-00617-DOC-2',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00618-DOC-1-V1','EXP-00618-DOC-1',1,'USR-00002','2026-11-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00618-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00618-DOC-2-V1','EXP-00618-DOC-2',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00618-DOC-3-V1','EXP-00618-DOC-3',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00618-DOC-4-V1','EXP-00618-DOC-4',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00619-DOC-1-V1','EXP-00619-DOC-1',1,'USR-00002','2026-11-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00619-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00619-DOC-2-V1','EXP-00619-DOC-2',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00619-DOC-3-V1','EXP-00619-DOC-3',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00619-DOC-4-V1','EXP-00619-DOC-4',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00620-DOC-1-V1','EXP-00620-DOC-1',1,'USR-00002','2026-11-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00620-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00620-DOC-2-V1','EXP-00620-DOC-2',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00620-DOC-3-V1','EXP-00620-DOC-3',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00620-DOC-4-V1','EXP-00620-DOC-4',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00621-DOC-1-V1','EXP-00621-DOC-1',1,'USR-00002','2026-11-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00621-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00621-DOC-2-V1','EXP-00621-DOC-2',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00622-DOC-1-V1','EXP-00622-DOC-1',1,'USR-00002','2026-11-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00622-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00622-DOC-2-V1','EXP-00622-DOC-2',1,'USR-00002','2026-11-19',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00622-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00623-DOC-1-V1','EXP-00623-DOC-1',1,'USR-00002','2026-11-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00623-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00623-DOC-2-V1','EXP-00623-DOC-2',1,'USR-00002','2026-11-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00623-DOC-3-V1','EXP-00623-DOC-3',1,'USR-00002','2026-11-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00624-DOC-1-V1','EXP-00624-DOC-1',1,'USR-00002','2026-11-12','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00624-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00624-DOC-2-V1','EXP-00624-DOC-2',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00624-DOC-3-V1','EXP-00624-DOC-3',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00625-DOC-1-V1','EXP-00625-DOC-1',1,'USR-00002','2026-11-12','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00625-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00625-DOC-2-V1','EXP-00625-DOC-2',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00625-DOC-3-V1','EXP-00625-DOC-3',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00626-DOC-1-V1','EXP-00626-DOC-1',1,'USR-00002','2026-11-02','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00626-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00626-DOC-2-V1','EXP-00626-DOC-2',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00626-DOC-3-V1','EXP-00626-DOC-3',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00626-DOC-4-V1','EXP-00626-DOC-4',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00627-DOC-1-V1','EXP-00627-DOC-1',1,'USR-00002','2026-11-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00627-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00627-DOC-2-V1','EXP-00627-DOC-2',1,'USR-00002','2026-11-17',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00627-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00627-DOC-3-V1','EXP-00627-DOC-3',1,'USR-00002','2026-11-17','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00627-DOC-3
Tipo: Justificante
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00628-DOC-1-V1','EXP-00628-DOC-1',1,'USR-00002','2026-11-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00628-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00628-DOC-2-V1','EXP-00628-DOC-2',1,'USR-00002','2026-11-26',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00628-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00628-DOC-3-V1','EXP-00628-DOC-3',1,'USR-00002','2026-11-26','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00628-DOC-3
Tipo: Justificante
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00629-DOC-1-V1','EXP-00629-DOC-1',1,'USR-00002','2026-11-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00629-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00629-DOC-2-V1','EXP-00629-DOC-2',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00629-DOC-3-V1','EXP-00629-DOC-3',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00630-DOC-1-V1','EXP-00630-DOC-1',1,'USR-00002','2026-11-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00630-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00630-DOC-2-V1','EXP-00630-DOC-2',1,'USR-00002','2026-11-07',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00630-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00630-DOC-3-V1','EXP-00630-DOC-3',1,'USR-00002','2026-11-07','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00630-DOC-3
Tipo: Justificante
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00631-DOC-1-V1','EXP-00631-DOC-1',1,'USR-00002','2026-11-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00631-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00631-DOC-2-V1','EXP-00631-DOC-2',1,'USR-00002','2026-11-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00631-DOC-3-V1','EXP-00631-DOC-3',1,'USR-00002','2026-11-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00632-DOC-1-V1','EXP-00632-DOC-1',1,'USR-00002','2026-11-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00632-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00632-DOC-2-V1','EXP-00632-DOC-2',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00632-DOC-3-V1','EXP-00632-DOC-3',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00632-DOC-4-V1','EXP-00632-DOC-4',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00633-DOC-1-V1','EXP-00633-DOC-1',1,'USR-00002','2026-11-12',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00633-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-12
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00633-DOC-2-V1','EXP-00633-DOC-2',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00633-DOC-3-V1','EXP-00633-DOC-3',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00633-DOC-4-V1','EXP-00633-DOC-4',1,'USR-00002','2026-11-12',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00634-DOC-1-V1','EXP-00634-DOC-1',1,'USR-00002','2026-11-02','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00634-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00634-DOC-2-V1','EXP-00634-DOC-2',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00635-DOC-1-V1','EXP-00635-DOC-1',1,'USR-00002','2026-11-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00635-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00635-DOC-2-V1','EXP-00635-DOC-2',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00635-DOC-3-V1','EXP-00635-DOC-3',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00636-DOC-1-V1','EXP-00636-DOC-1',1,'USR-00002','2026-11-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00636-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00636-DOC-2-V1','EXP-00636-DOC-2',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00637-DOC-1-V1','EXP-00637-DOC-1',1,'USR-00002','2026-11-09',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00637-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00637-DOC-2-V1','EXP-00637-DOC-2',1,'USR-00002','2026-11-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00637-DOC-3-V1','EXP-00637-DOC-3',1,'USR-00002','2026-11-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00637-DOC-4-V1','EXP-00637-DOC-4',1,'USR-00002','2026-11-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00638-DOC-1-V1','EXP-00638-DOC-1',1,'USR-00002','2026-11-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00638-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00638-DOC-2-V1','EXP-00638-DOC-2',1,'USR-00002','2026-11-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00638-DOC-3-V1','EXP-00638-DOC-3',1,'USR-00002','2026-11-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00638-DOC-4-V1','EXP-00638-DOC-4',1,'USR-00002','2026-11-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00639-DOC-1-V1','EXP-00639-DOC-1',1,'USR-00002','2026-11-02','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00639-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00639-DOC-2-V1','EXP-00639-DOC-2',1,'USR-00002','2026-11-02',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00639-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00640-DOC-1-V1','EXP-00640-DOC-1',1,'USR-00002','2026-11-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00640-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00640-DOC-2-V1','EXP-00640-DOC-2',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00640-DOC-3-V1','EXP-00640-DOC-3',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00640-DOC-4-V1','EXP-00640-DOC-4',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00641-DOC-1-V1','EXP-00641-DOC-1',1,'USR-00002','2026-11-04','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00641-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00641-DOC-2-V1','EXP-00641-DOC-2',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00641-DOC-3-V1','EXP-00641-DOC-3',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00642-DOC-1-V1','EXP-00642-DOC-1',1,'USR-00002','2026-11-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00642-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00642-DOC-2-V1','EXP-00642-DOC-2',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00643-DOC-1-V1','EXP-00643-DOC-1',1,'USR-00002','2026-11-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00643-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00643-DOC-2-V1','EXP-00643-DOC-2',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00643-DOC-3-V1','EXP-00643-DOC-3',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00644-DOC-1-V1','EXP-00644-DOC-1',1,'USR-00002','2026-11-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00644-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00644-DOC-2-V1','EXP-00644-DOC-2',1,'USR-00002','2026-11-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00645-DOC-1-V1','EXP-00645-DOC-1',1,'USR-00002','2026-11-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00645-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00645-DOC-2-V1','EXP-00645-DOC-2',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00645-DOC-3-V1','EXP-00645-DOC-3',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00646-DOC-1-V1','EXP-00646-DOC-1',1,'USR-00002','2026-11-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00646-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00646-DOC-2-V1','EXP-00646-DOC-2',1,'USR-00002','2026-11-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00647-DOC-1-V1','EXP-00647-DOC-1',1,'USR-00002','2026-11-15','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00647-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00647-DOC-2-V1','EXP-00647-DOC-2',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00647-DOC-3-V1','EXP-00647-DOC-3',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00648-DOC-1-V1','EXP-00648-DOC-1',1,'USR-00002','2026-11-16','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00648-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00648-DOC-2-V1','EXP-00648-DOC-2',1,'USR-00002','2026-11-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00648-DOC-3-V1','EXP-00648-DOC-3',1,'USR-00002','2026-11-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00648-DOC-4-V1','EXP-00648-DOC-4',1,'USR-00002','2026-11-16',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00649-DOC-1-V1','EXP-00649-DOC-1',1,'USR-00002','2026-11-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00649-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00649-DOC-2-V1','EXP-00649-DOC-2',1,'USR-00002','2026-11-21',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00649-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00649-DOC-3-V1','EXP-00649-DOC-3',1,'USR-00002','2026-11-21','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00649-DOC-3
Tipo: Justificante
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00649-DOC-4-V1','EXP-00649-DOC-4',1,'USR-00002','2026-11-21',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00649-DOC-4
Tipo: Formulario
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00650-DOC-1-V1','EXP-00650-DOC-1',1,'USR-00002','2026-11-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00650-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00650-DOC-2-V1','EXP-00650-DOC-2',1,'USR-00002','2026-11-04','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00650-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00651-DOC-1-V1','EXP-00651-DOC-1',1,'USR-00002','2026-11-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00651-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00651-DOC-2-V1','EXP-00651-DOC-2',1,'USR-00002','2026-11-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00652-DOC-1-V1','EXP-00652-DOC-1',1,'USR-00002','2026-11-13','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00652-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00652-DOC-2-V1','EXP-00652-DOC-2',1,'USR-00002','2026-11-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00652-DOC-3-V1','EXP-00652-DOC-3',1,'USR-00002','2026-11-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00653-DOC-1-V1','EXP-00653-DOC-1',1,'USR-00002','2026-11-23','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00653-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00653-DOC-2-V1','EXP-00653-DOC-2',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00654-DOC-1-V1','EXP-00654-DOC-1',1,'USR-00002','2026-11-15',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00654-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00654-DOC-2-V1','EXP-00654-DOC-2',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00655-DOC-1-V1','EXP-00655-DOC-1',1,'USR-00002','2026-11-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00655-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00655-DOC-2-V1','EXP-00655-DOC-2',1,'USR-00002','2026-11-22',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00655-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00655-DOC-3-V1','EXP-00655-DOC-3',1,'USR-00002','2026-11-22','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00655-DOC-3
Tipo: Justificante
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00655-DOC-4-V1','EXP-00655-DOC-4',1,'USR-00002','2026-11-22',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00655-DOC-4
Tipo: Formulario
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00656-DOC-1-V1','EXP-00656-DOC-1',1,'USR-00002','2026-11-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00656-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00656-DOC-2-V1','EXP-00656-DOC-2',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00657-DOC-1-V1','EXP-00657-DOC-1',1,'USR-00002','2026-11-16',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00657-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00657-DOC-2-V1','EXP-00657-DOC-2',1,'USR-00002','2026-11-16',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00657-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-16
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00658-DOC-1-V1','EXP-00658-DOC-1',1,'USR-00002','2026-11-10','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00658-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00658-DOC-2-V1','EXP-00658-DOC-2',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00658-DOC-3-V1','EXP-00658-DOC-3',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00659-DOC-1-V1','EXP-00659-DOC-1',1,'USR-00002','2026-11-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00659-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00659-DOC-2-V1','EXP-00659-DOC-2',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00659-DOC-3-V1','EXP-00659-DOC-3',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00660-DOC-1-V1','EXP-00660-DOC-1',1,'USR-00002','2026-11-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00660-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00660-DOC-2-V1','EXP-00660-DOC-2',1,'USR-00002','2026-11-21',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00660-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00660-DOC-3-V1','EXP-00660-DOC-3',1,'USR-00002','2026-11-21',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00660-DOC-3
Tipo: Justificante
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00660-DOC-4-V1','EXP-00660-DOC-4',1,'USR-00002','2026-11-21','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00660-DOC-4
Tipo: Formulario
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00661-DOC-1-V1','EXP-00661-DOC-1',1,'USR-00002','2026-11-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00661-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00661-DOC-2-V1','EXP-00661-DOC-2',1,'USR-00002','2026-11-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00661-DOC-3-V1','EXP-00661-DOC-3',1,'USR-00002','2026-11-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00662-DOC-1-V1','EXP-00662-DOC-1',1,'USR-00002','2026-11-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00662-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00662-DOC-2-V1','EXP-00662-DOC-2',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00662-DOC-3-V1','EXP-00662-DOC-3',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00663-DOC-1-V1','EXP-00663-DOC-1',1,'USR-00002','2026-11-04',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00663-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-04
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00663-DOC-2-V1','EXP-00663-DOC-2',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00663-DOC-3-V1','EXP-00663-DOC-3',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00663-DOC-4-V1','EXP-00663-DOC-4',1,'USR-00002','2026-11-04',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00664-DOC-1-V1','EXP-00664-DOC-1',1,'USR-00002','2026-11-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00664-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00664-DOC-2-V1','EXP-00664-DOC-2',1,'USR-00002','2026-11-22','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00664-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00664-DOC-3-V1','EXP-00664-DOC-3',1,'USR-00002','2026-11-22',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00664-DOC-3
Tipo: Justificante
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00664-DOC-4-V1','EXP-00664-DOC-4',1,'USR-00002','2026-11-22',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00664-DOC-4
Tipo: Formulario
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00665-DOC-1-V1','EXP-00665-DOC-1',1,'USR-00002','2026-11-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00665-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00665-DOC-2-V1','EXP-00665-DOC-2',1,'USR-00002','2026-11-24',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00665-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00665-DOC-3-V1','EXP-00665-DOC-3',1,'USR-00002','2026-11-24',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00665-DOC-3
Tipo: Justificante
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00665-DOC-4-V1','EXP-00665-DOC-4',1,'USR-00002','2026-11-24','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00665-DOC-4
Tipo: Formulario
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00666-DOC-1-V1','EXP-00666-DOC-1',1,'USR-00002','2026-11-22',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00666-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-22
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00666-DOC-2-V1','EXP-00666-DOC-2',1,'USR-00002','2026-11-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00666-DOC-3-V1','EXP-00666-DOC-3',1,'USR-00002','2026-11-22',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00667-DOC-1-V1','EXP-00667-DOC-1',1,'USR-00002','2026-11-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00667-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00667-DOC-2-V1','EXP-00667-DOC-2',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00667-DOC-3-V1','EXP-00667-DOC-3',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00668-DOC-1-V1','EXP-00668-DOC-1',1,'USR-00002','2026-11-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00668-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00668-DOC-2-V1','EXP-00668-DOC-2',1,'USR-00002','2026-11-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00669-DOC-1-V1','EXP-00669-DOC-1',1,'USR-00002','2026-11-03','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00669-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00669-DOC-2-V1','EXP-00669-DOC-2',1,'USR-00002','2026-11-03',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00669-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00669-DOC-3-V1','EXP-00669-DOC-3',1,'USR-00002','2026-11-03',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00669-DOC-3
Tipo: Justificante
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00669-DOC-4-V1','EXP-00669-DOC-4',1,'USR-00002','2026-11-03','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00669-DOC-4
Tipo: Formulario
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00670-DOC-1-V1','EXP-00670-DOC-1',1,'USR-00002','2026-11-11',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00670-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00670-DOC-2-V1','EXP-00670-DOC-2',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00670-DOC-3-V1','EXP-00670-DOC-3',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00670-DOC-4-V1','EXP-00670-DOC-4',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00671-DOC-1-V1','EXP-00671-DOC-1',1,'USR-00002','2026-11-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00671-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00671-DOC-2-V1','EXP-00671-DOC-2',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00672-DOC-1-V1','EXP-00672-DOC-1',1,'USR-00002','2026-11-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00672-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00672-DOC-2-V1','EXP-00672-DOC-2',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00672-DOC-3-V1','EXP-00672-DOC-3',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00673-DOC-1-V1','EXP-00673-DOC-1',1,'USR-00002','2026-11-26',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00673-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00673-DOC-2-V1','EXP-00673-DOC-2',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00673-DOC-3-V1','EXP-00673-DOC-3',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00673-DOC-4-V1','EXP-00673-DOC-4',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00674-DOC-1-V1','EXP-00674-DOC-1',1,'USR-00002','2026-11-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00674-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00674-DOC-2-V1','EXP-00674-DOC-2',1,'USR-00002','2026-11-27','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00674-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00675-DOC-1-V1','EXP-00675-DOC-1',1,'USR-00002','2026-11-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00675-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00675-DOC-2-V1','EXP-00675-DOC-2',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00675-DOC-3-V1','EXP-00675-DOC-3',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00676-DOC-1-V1','EXP-00676-DOC-1',1,'USR-00002','2026-11-14',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00676-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-14
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00676-DOC-2-V1','EXP-00676-DOC-2',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00676-DOC-3-V1','EXP-00676-DOC-3',1,'USR-00002','2026-11-14',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00677-DOC-1-V1','EXP-00677-DOC-1',1,'USR-00002','2026-11-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00677-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00677-DOC-2-V1','EXP-00677-DOC-2',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00677-DOC-3-V1','EXP-00677-DOC-3',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00678-DOC-1-V1','EXP-00678-DOC-1',1,'USR-00002','2026-11-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00678-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00678-DOC-2-V1','EXP-00678-DOC-2',1,'USR-00002','2026-11-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00678-DOC-3-V1','EXP-00678-DOC-3',1,'USR-00002','2026-11-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00679-DOC-1-V1','EXP-00679-DOC-1',1,'USR-00002','2026-11-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00679-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00679-DOC-2-V1','EXP-00679-DOC-2',1,'USR-00002','2026-11-13',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00679-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00680-DOC-1-V1','EXP-00680-DOC-1',1,'USR-00002','2026-11-09','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00680-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-09
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00680-DOC-2-V1','EXP-00680-DOC-2',1,'USR-00002','2026-11-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00680-DOC-3-V1','EXP-00680-DOC-3',1,'USR-00002','2026-11-09',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00681-DOC-1-V1','EXP-00681-DOC-1',1,'USR-00002','2026-11-15','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00681-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-15
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00681-DOC-2-V1','EXP-00681-DOC-2',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00681-DOC-3-V1','EXP-00681-DOC-3',1,'USR-00002','2026-11-15',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00682-DOC-1-V1','EXP-00682-DOC-1',1,'USR-00002','2026-11-17','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00682-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00682-DOC-2-V1','EXP-00682-DOC-2',1,'USR-00002','2026-11-17',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00683-DOC-1-V1','EXP-00683-DOC-1',1,'USR-00002','2026-11-10',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00683-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-10
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00683-DOC-2-V1','EXP-00683-DOC-2',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00683-DOC-3-V1','EXP-00683-DOC-3',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00683-DOC-4-V1','EXP-00683-DOC-4',1,'USR-00002','2026-11-10',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00684-DOC-1-V1','EXP-00684-DOC-1',1,'USR-00002','2026-11-05','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00684-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00684-DOC-2-V1','EXP-00684-DOC-2',1,'USR-00002','2026-11-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00685-DOC-1-V1','EXP-00685-DOC-1',1,'USR-00002','2026-11-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00685-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00685-DOC-2-V1','EXP-00685-DOC-2',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00685-DOC-3-V1','EXP-00685-DOC-3',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00685-DOC-4-V1','EXP-00685-DOC-4',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00686-DOC-1-V1','EXP-00686-DOC-1',1,'USR-00002','2026-11-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00686-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00686-DOC-2-V1','EXP-00686-DOC-2',1,'USR-00002','2026-11-26',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00686-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00686-DOC-3-V1','EXP-00686-DOC-3',1,'USR-00002','2026-11-26',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00686-DOC-3
Tipo: Justificante
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00686-DOC-4-V1','EXP-00686-DOC-4',1,'USR-00002','2026-11-26','2027-06-30','TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00686-DOC-4
Tipo: Formulario
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00687-DOC-1-V1','EXP-00687-DOC-1',1,'USR-00002','2026-11-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00687-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00687-DOC-2-V1','EXP-00687-DOC-2',1,'USR-00002','2026-11-05',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00687-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00688-DOC-1-V1','EXP-00688-DOC-1',1,'USR-00002','2026-11-13','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00688-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00688-DOC-2-V1','EXP-00688-DOC-2',1,'USR-00002','2026-11-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00688-DOC-3-V1','EXP-00688-DOC-3',1,'USR-00002','2026-11-13',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00689-DOC-1-V1','EXP-00689-DOC-1',1,'USR-00002','2026-11-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00689-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00689-DOC-2-V1','EXP-00689-DOC-2',1,'USR-00002','2026-11-24',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00689-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00689-DOC-3-V1','EXP-00689-DOC-3',1,'USR-00002','2026-11-24',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00689-DOC-3
Tipo: Justificante
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00690-DOC-1-V1','EXP-00690-DOC-1',1,'USR-00002','2026-11-26','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00690-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-26
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00690-DOC-2-V1','EXP-00690-DOC-2',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00690-DOC-3-V1','EXP-00690-DOC-3',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00690-DOC-4-V1','EXP-00690-DOC-4',1,'USR-00002','2026-11-26',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00691-DOC-1-V1','EXP-00691-DOC-1',1,'USR-00002','2026-11-07',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00691-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00691-DOC-2-V1','EXP-00691-DOC-2',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00691-DOC-3-V1','EXP-00691-DOC-3',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00691-DOC-4-V1','EXP-00691-DOC-4',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00692-DOC-1-V1','EXP-00692-DOC-1',1,'USR-00002','2026-11-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00692-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00692-DOC-2-V1','EXP-00692-DOC-2',1,'USR-00002','2026-11-01',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00693-DOC-1-V1','EXP-00693-DOC-1',1,'USR-00002','2026-11-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00693-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00693-DOC-2-V1','EXP-00693-DOC-2',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00693-DOC-3-V1','EXP-00693-DOC-3',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00693-DOC-4-V1','EXP-00693-DOC-4',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00694-DOC-1-V1','EXP-00694-DOC-1',1,'USR-00002','2026-11-17',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00694-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00694-DOC-2-V1','EXP-00694-DOC-2',1,'USR-00002','2026-11-17','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00694-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00694-DOC-3-V1','EXP-00694-DOC-3',1,'USR-00002','2026-11-17',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00694-DOC-3
Tipo: Justificante
Fecha: 2026-11-17
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00695-DOC-1-V1','EXP-00695-DOC-1',1,'USR-00002','2026-11-13',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00695-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00695-DOC-2-V1','EXP-00695-DOC-2',1,'USR-00002','2026-11-13','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00695-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00695-DOC-3-V1','EXP-00695-DOC-3',1,'USR-00002','2026-11-13',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00695-DOC-3
Tipo: Justificante
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00695-DOC-4-V1','EXP-00695-DOC-4',1,'USR-00002','2026-11-13',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00695-DOC-4
Tipo: Formulario
Fecha: 2026-11-13
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00696-DOC-1-V1','EXP-00696-DOC-1',1,'USR-00002','2026-11-25','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00696-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00696-DOC-2-V1','EXP-00696-DOC-2',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00696-DOC-3-V1','EXP-00696-DOC-3',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00696-DOC-4-V1','EXP-00696-DOC-4',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00697-DOC-1-V1','EXP-00697-DOC-1',1,'USR-00002','2026-11-23',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00697-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-23
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00697-DOC-2-V1','EXP-00697-DOC-2',1,'USR-00002','2026-11-23',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00698-DOC-1-V1','EXP-00698-DOC-1',1,'USR-00002','2026-11-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00698-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00698-DOC-2-V1','EXP-00698-DOC-2',1,'USR-00002','2026-11-20',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00698-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00698-DOC-3-V1','EXP-00698-DOC-3',1,'USR-00002','2026-11-20',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00698-DOC-3
Tipo: Justificante
Fecha: 2026-11-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00699-DOC-1-V1','EXP-00699-DOC-1',1,'USR-00002','2026-11-24','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00699-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00699-DOC-2-V1','EXP-00699-DOC-2',1,'USR-00002','2026-11-24',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00700-DOC-1-V1','EXP-00700-DOC-1',1,'USR-00002','2026-11-24',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00700-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00700-DOC-2-V1','EXP-00700-DOC-2',1,'USR-00002','2026-11-24','2027-06-30','TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00700-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00700-DOC-3-V1','EXP-00700-DOC-3',1,'USR-00002','2026-11-24',NULL,'TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00700-DOC-3
Tipo: Justificante
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00700-DOC-4-V1','EXP-00700-DOC-4',1,'USR-00002','2026-11-24',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00700-DOC-4
Tipo: Formulario
Fecha: 2026-11-24
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00701-DOC-1-V1','EXP-00701-DOC-1',1,'USR-00002','2026-11-21','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00701-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00701-DOC-2-V1','EXP-00701-DOC-2',1,'USR-00002','2026-11-21',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00702-DOC-1-V1','EXP-00702-DOC-1',1,'USR-00002','2026-11-25',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00702-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-25
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00702-DOC-2-V1','EXP-00702-DOC-2',1,'USR-00002','2026-11-25',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00703-DOC-1-V1','EXP-00703-DOC-1',1,'USR-00002','2026-11-05',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00703-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-05
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00703-DOC-2-V1','EXP-00703-DOC-2',1,'USR-00002','2026-11-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00703-DOC-3-V1','EXP-00703-DOC-3',1,'USR-00002','2026-11-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00703-DOC-4-V1','EXP-00703-DOC-4',1,'USR-00002','2026-11-05',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00704-DOC-1-V1','EXP-00704-DOC-1',1,'USR-00002','2026-11-19',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00704-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-19
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00704-DOC-2-V1','EXP-00704-DOC-2',1,'USR-00002','2026-11-19',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00705-DOC-1-V1','EXP-00705-DOC-1',1,'USR-00002','2026-11-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00705-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00705-DOC-2-V1','EXP-00705-DOC-2',1,'USR-00002','2026-11-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00705-DOC-3-V1','EXP-00705-DOC-3',1,'USR-00002','2026-11-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00706-DOC-1-V1','EXP-00706-DOC-1',1,'USR-00002','2026-11-01',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00706-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00706-DOC-2-V1','EXP-00706-DOC-2',1,'USR-00002','2026-11-01',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00706-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-01
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00707-DOC-1-V1','EXP-00707-DOC-1',1,'USR-00002','2026-11-07','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00707-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00707-DOC-2-V1','EXP-00707-DOC-2',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00707-DOC-3-V1','EXP-00707-DOC-3',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00707-DOC-4-V1','EXP-00707-DOC-4',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00708-DOC-1-V1','EXP-00708-DOC-1',1,'USR-00002','2026-11-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00708-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00708-DOC-2-V1','EXP-00708-DOC-2',1,'USR-00002','2026-11-08',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00708-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00709-DOC-1-V1','EXP-00709-DOC-1',1,'USR-00002','2026-11-08','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00709-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00709-DOC-2-V1','EXP-00709-DOC-2',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00709-DOC-3-V1','EXP-00709-DOC-3',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00709-DOC-4-V1','EXP-00709-DOC-4',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00710-DOC-1-V1','EXP-00710-DOC-1',1,'USR-00002','2026-11-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00710-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00710-DOC-2-V1','EXP-00710-DOC-2',1,'USR-00002','2026-11-03',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00710-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00711-DOC-1-V1','EXP-00711-DOC-1',1,'USR-00002','2026-11-27','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00711-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00711-DOC-2-V1','EXP-00711-DOC-2',1,'USR-00002','2026-11-27',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00711-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00712-DOC-1-V1','EXP-00712-DOC-1',1,'USR-00002','2026-11-18',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00712-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-18
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00712-DOC-2-V1','EXP-00712-DOC-2',1,'USR-00002','2026-11-18',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00713-DOC-1-V1','EXP-00713-DOC-1',1,'USR-00002','2026-11-21',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00713-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00713-DOC-2-V1','EXP-00713-DOC-2',1,'USR-00002','2026-11-21',NULL,'TXT',233,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00713-DOC-2
Tipo: Certificación de nacimiento
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00713-DOC-3-V1','EXP-00713-DOC-3',1,'USR-00002','2026-11-21','2027-06-30','TXT',217,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00713-DOC-3
Tipo: Justificante
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00713-DOC-4-V1','EXP-00713-DOC-4',1,'USR-00002','2026-11-21',NULL,'TXT',215,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00713-DOC-4
Tipo: Formulario
Fecha: 2026-11-21
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00714-DOC-1-V1','EXP-00714-DOC-1',1,'USR-00002','2026-11-02',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00714-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-02
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00714-DOC-2-V1','EXP-00714-DOC-2',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00714-DOC-3-V1','EXP-00714-DOC-3',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00714-DOC-4-V1','EXP-00714-DOC-4',1,'USR-00002','2026-11-02',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00715-DOC-1-V1','EXP-00715-DOC-1',1,'USR-00002','2026-11-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00715-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00715-DOC-2-V1','EXP-00715-DOC-2',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00715-DOC-3-V1','EXP-00715-DOC-3',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00716-DOC-1-V1','EXP-00716-DOC-1',1,'USR-00002','2026-11-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00716-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00716-DOC-2-V1','EXP-00716-DOC-2',1,'USR-00002','2026-11-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00716-DOC-3-V1','EXP-00716-DOC-3',1,'USR-00002','2026-11-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00716-DOC-4-V1','EXP-00716-DOC-4',1,'USR-00002','2026-11-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00717-DOC-1-V1','EXP-00717-DOC-1',1,'USR-00002','2026-11-27',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00717-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-27
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00717-DOC-2-V1','EXP-00717-DOC-2',1,'USR-00002','2026-11-27',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00718-DOC-1-V1','EXP-00718-DOC-1',1,'USR-00002','2026-11-07','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00718-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-07
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00718-DOC-2-V1','EXP-00718-DOC-2',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00718-DOC-3-V1','EXP-00718-DOC-3',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00718-DOC-4-V1','EXP-00718-DOC-4',1,'USR-00002','2026-11-07',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00719-DOC-1-V1','EXP-00719-DOC-1',1,'USR-00002','2026-11-03',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00719-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-03
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00719-DOC-2-V1','EXP-00719-DOC-2',1,'USR-00002','2026-11-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00719-DOC-3-V1','EXP-00719-DOC-3',1,'USR-00002','2026-11-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00719-DOC-4-V1','EXP-00719-DOC-4',1,'USR-00002','2026-11-03',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00720-DOC-1-V1','EXP-00720-DOC-1',1,'USR-00002','2026-11-08',NULL,'TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00720-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-08
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00720-DOC-2-V1','EXP-00720-DOC-2',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00720-DOC-3-V1','EXP-00720-DOC-3',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00720-DOC-4-V1','EXP-00720-DOC-4',1,'USR-00002','2026-11-08',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00721-DOC-1-V1','EXP-00721-DOC-1',1,'USR-00002','2026-11-20','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00721-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-20
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00721-DOC-2-V1','EXP-00721-DOC-2',1,'USR-00002','2026-11-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00721-DOC-3-V1','EXP-00721-DOC-3',1,'USR-00002','2026-11-20',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00722-DOC-1-V1','EXP-00722-DOC-1',1,'USR-00002','2026-11-11','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00722-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-11
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00722-DOC-2-V1','EXP-00722-DOC-2',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00722-DOC-3-V1','EXP-00722-DOC-3',1,'USR-00002','2026-11-11',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00723-DOC-1-V1','EXP-00723-DOC-1',1,'USR-00002','2026-11-06','2027-06-30','TXT',227,'aceptado','JIVITOLA — DOCUMENTO SINTÉTICO DE DEMOSTRACIÓN
Referencia: EXP-00723-DOC-1
Tipo: Documento de identidad
Fecha: 2026-11-06
Este archivo no acredita identidad ni situación jurídica. No contiene documentos personales reales.');
INSERT INTO admin_documento_versiones VALUES('EXP-00723-DOC-2-V1','EXP-00723-DOC-2',1,'USR-00002','2026-11-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00723-DOC-3-V1','EXP-00723-DOC-3',1,'USR-00002','2026-11-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_documento_versiones VALUES('EXP-00723-DOC-4-V1','EXP-00723-DOC-4',1,'USR-00002','2026-11-06',NULL,'Sin archivo',0,'pendiente',NULL);
INSERT INTO admin_cita_detalles VALUES('CIT-00001','USR-00002',30,'Europe/Madrid','Europe/Madrid','Agenda del departamento');
INSERT INTO admin_cita_detalles VALUES('CIT-00002','USR-00002',30,'Europe/Madrid','Europe/Madrid','Agenda del departamento');
INSERT INTO admin_cita_detalles VALUES('CIT-00003','USR-00002',30,'Europe/Madrid','Europe/Madrid','Agenda del departamento');
INSERT INTO admin_cita_detalles VALUES('CIT-00004','USR-00028',30,'Europe/Madrid','Europe/Lisbon','Agenda administrativa');
INSERT INTO admin_cita_detalles VALUES('CIT-00005','USR-00056',30,'Europe/Madrid','America/Sao_Paulo','Agenda administrativa');
INSERT INTO admin_cita_detalles VALUES('CIT-00006','USR-00015',30,'Europe/Madrid','Europe/Rome','Agenda administrativa');
INSERT INTO admin_cita_detalles VALUES('CIT-00007','USR-00038',30,'Europe/Madrid','America/Argentina/Buenos_Aires','Agenda del departamento');
INSERT INTO admin_cita_detalles VALUES('CIT-00008','USR-00051',30,'Europe/Madrid','Europe/Madrid','Agenda del departamento');
INSERT INTO admin_correo_detalles VALUES('COR-00003','persona00006@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00003-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00006','persona00011@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00006-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00009','persona00021@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00009-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00012','persona00027@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00012-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00015','persona00043@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00015-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00018','persona00049@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00018-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00021','persona00057@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00021-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00024','persona00060@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00024-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00027','persona00075@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00027-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00030','persona00083@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00030-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00033','persona00090@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00033-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00036','persona00102@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00036-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00039','persona00119@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00039-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00042','persona00126@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00042-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00045','persona00136@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00045-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00048','persona00155@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00048-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00051','persona00163@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00051-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00054','persona00172@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00054-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00057','persona00177@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00057-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00060','persona00180@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00060-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00063','persona00189@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00063-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00066','persona00196@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00066-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00069','persona00201@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00069-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00072','persona00206@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00072-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00075','persona00219@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00075-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00078','persona00223@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00078-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00081','persona00227@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00081-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00084','persona00234@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00084-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00087','persona00247@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00087-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00090','persona00259@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00090-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00093','persona00265@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00093-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00096','persona00270@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00096-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00099','persona00276@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00099-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00102','persona00286@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00102-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00105','persona00296@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00105-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00108','persona00310@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00108-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00111','persona00318@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00111-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00114','persona00335@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00114-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00117','persona00341@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00117-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00120','persona00346@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00120-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00123','persona00352@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00123-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00126','persona00358@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00126-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00129','persona00368@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00129-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00132','persona00374@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00132-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00135','persona00379@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00135-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00138','persona00385@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00138-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00141','persona00393@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00141-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00144','persona00398@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00144-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00147','persona00406@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00147-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00150','persona00412@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00150-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00153','persona00419@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00153-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00156','persona00428@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00156-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00159','persona00437@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00159-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00162','persona00442@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00162-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00165','persona00464@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00165-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00168','persona00474@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00168-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00171','persona00487@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00171-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00174','persona00501@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00174-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00177','persona00509@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00177-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00180','persona00514@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00180-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00183','persona00524@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00183-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00186','persona00531@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00186-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00189','persona00539@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00189-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00192','persona00545@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00192-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00195','persona00554@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00195-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00198','persona00564@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00198-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00201','persona00574@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00201-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00204','persona00580@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00204-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00207','persona00591@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00207-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00210','persona00599@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00210-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00213','persona00611@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00213-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00216','persona00634@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00216-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00219','persona00646@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00219-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00222','persona00654@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00222-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00225','persona00658@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00225-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00228','persona00662@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00228-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00231','persona00669@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00231-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00234','persona00675@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00234-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00237','persona00680@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00237-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00240','persona00687@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00240-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00243','persona00694@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00243-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00246','persona00705@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00246-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00249','persona00716@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00249-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00252','persona00728@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00252-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00255','persona00735@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00255-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00258','persona00741@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00258-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00261','persona00750@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00261-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00264','persona00757@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00264-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00267','persona00763@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00267-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00270','persona00772@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00270-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00273','persona00779@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00273-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00276','persona00786@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00276-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00279','persona00801@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00279-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00282','persona00809@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00282-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00285','persona00816@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00285-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00288','persona00822@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00288-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00291','persona00831@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00291-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00294','persona00845@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00294-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00297','persona00851@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00297-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00300','persona00861@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00300-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00303','persona00865@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00303-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00306','persona00872@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00306-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00309','persona00893@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00309-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00312','persona00899@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00312-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00315','persona00907@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00315-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00318','persona00919@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00318-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00321','persona00942@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00321-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00324','persona00952@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00324-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00327','persona00982@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00327-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00330','persona00990@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00330-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00333','persona00999@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00333-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00336','persona01009@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00336-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00339','persona01023@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00339-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00342','persona01029@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00342-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00345','persona01045@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00345-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00348','persona01056@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00348-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00351','persona01066@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00351-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00354','persona01081@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00354-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00357','persona01092@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00357-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00360','persona01114@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00360-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00363','persona01123@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00363-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00366','persona01135@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00366-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00369','persona01140@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00369-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00372','persona01153@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00372-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00375','persona01161@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00375-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00378','persona01173@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00378-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00381','persona01185@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00381-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00384','persona01197@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00384-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00387','persona01201@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00387-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00390','persona01212@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00390-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00393','persona01220@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00393-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00396','persona01224@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00396-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00399','persona01229@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00399-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00402','persona01235@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00402-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00405','persona01243@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00405-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00408','persona01246@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00408-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00411','persona01251@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00411-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00414','persona01259@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00414-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00417','persona01265@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00417-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00420','persona01285@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00420-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00423','persona01294@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00423-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00426','persona01297@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00426-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00429','persona01305@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00429-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00432','persona01313@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00432-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00435','persona01323@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00435-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00438','persona01338@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00438-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00441','persona01342@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00441-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00444','persona01350@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00444-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00447','persona01357@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00447-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00450','persona01368@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00450-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00453','persona01380@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00453-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00456','persona01388@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00456-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00459','persona01396@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00459-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00462','persona01406@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00462-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00465','persona01414@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00465-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00468','persona01421@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00468-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00471','persona01431@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00471-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00474','persona01444@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00474-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00477','persona01449@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00477-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00480','persona01460@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00480-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00483','persona01471@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00483-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00486','persona01484@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00486-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00489','persona01488@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00489-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00492','persona01493@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00492-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00495','persona01509@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00495-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00498','persona01517@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00498-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00501','persona01521@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00501-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00504','persona01532@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00504-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00507','persona01548@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00507-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00510','persona01558@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00510-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00513','persona01569@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00513-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00516','persona01574@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00516-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00519','persona01582@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00519-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00522','persona01588@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00522-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00525','persona01596@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00525-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00528','persona01607@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00528-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00531','persona01614@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00531-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00534','persona01626@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00534-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00537','persona01634@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00537-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00540','persona01646@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00540-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00543','persona01649@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00543-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00546','persona01659@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00546-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00549','persona01667@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00549-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00552','persona01674@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00552-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00555','persona01688@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00555-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00558','persona01694@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00558-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00561','persona01700@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00561-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00564','persona01707@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00564-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00567','persona01714@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00567-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00570','persona01721@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00570-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00573','persona01726@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00573-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00576','persona01738@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00576-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00579','persona01746@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00579-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00582','persona01760@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00582-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00585','persona01768@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00585-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00588','persona01776@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00588-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00591','persona01787@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00591-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00594','persona01797@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00594-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00597','persona01806@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00597-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00600','persona01814@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00600-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00603','persona01827@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00603-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00606','persona01833@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00606-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00609','persona01836@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00609-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00612','persona01845@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00612-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00615','persona01849@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00615-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00618','persona01856@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00618-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00621','persona01862@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00621-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00624','persona01873@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00624-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00627','persona01883@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00627-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00630','persona01890@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00630-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00633','persona01893@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00633-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00636','persona01907@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00636-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00639','persona01917@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00639-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00642','persona01921@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00642-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00645','persona01937@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00645-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00648','persona01946@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00648-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00651','persona01955@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00651-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00654','persona01974@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00654-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00657','persona01983@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00657-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00660','persona01991@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00660-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00663','persona01999@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00663-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00666','persona02009@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00666-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00669','persona02018@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00669-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00672','persona02038@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00672-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00675','persona02053@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00675-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00678','persona02064@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00678-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00681','persona02072@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00681-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00684','persona02079@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00684-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00687','persona02091@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00687-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00690','persona02102@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00690-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00693','persona02111@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00693-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00696','persona02121@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00696-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00699','persona02131@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00699-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00702','persona02136@demo.example.invalid','administracion@jivitola.example.invalid','it','COR-00702-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00705','persona02144@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00705-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00708','persona02151@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00708-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00711','persona02159@demo.example.invalid','administracion@jivitola.example.invalid','es','COR-00711-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00714','persona02166@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00714-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00717','persona02178@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00717-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00720','persona02185@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00720-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_correo_detalles VALUES('COR-00723','persona02199@demo.example.invalid','administracion@jivitola.example.invalid','pt','COR-00723-H1','Mensaje sintético: quisiera consultar el estado de la documentación y los próximos pasos de mi solicitud.','entrante');
INSERT INTO admin_revision_identidad VALUES('REV-0001','PER-00002','PER-00304','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0002','PER-00002','PER-01825','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0003','PER-00011','PER-02198','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0004','PER-00016','PER-00323','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0005','PER-00016','PER-01564','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0006','PER-00023','PER-01983','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0007','PER-00025','PER-01383','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0008','PER-00027','PER-01902','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0009','PER-00028','PER-01941','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0010','PER-00031','PER-02043','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0011','PER-00031','PER-02053','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0012','PER-00036','PER-01671','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0013','PER-00043','PER-00147','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0014','PER-00043','PER-01837','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0015','PER-00044','PER-01715','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0016','PER-00049','PER-01453','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0017','PER-00051','PER-00792','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0018','PER-00053','PER-00106','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0019','PER-00061','PER-01475','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0020','PER-00072','PER-00266','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0021','PER-00074','PER-01255','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0022','PER-00080','PER-01889','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0023','PER-00081','PER-01168','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0024','PER-00084','PER-01133','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0025','PER-00085','PER-01261','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0026','PER-00087','PER-01906','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0027','PER-00092','PER-01618','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0028','PER-00093','PER-00911','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0029','PER-00094','PER-00936','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
INSERT INTO admin_revision_identidad VALUES('REV-0030','PER-00094','PER-02138','Coincidencia de nombre; identidad no acreditada','pendiente de revisión');
