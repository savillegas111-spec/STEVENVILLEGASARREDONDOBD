CREATE DATABASE audiovisual_mediapro;

USE audiovisual_mediapro;

CREATE TABLE PERSONAL(
    id_personal INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    codigo INT NOT NULL,
    nombres VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    experiencia_previa VARCHAR(50) NOT NULL,
    portafolio VARCHAR(50) NOT NULL,
    disponibilidad VARCHAR(50),
    tarifa_diaria DECIMAL(10,2) NOT NULL,
    tarifa_semanal DECIMAL(10,2) NOT NULL,
    contacto VARCHAR(15) NOT NULL
);



CREATE TABLE ESPECIALIDAD(
    id_especialidad INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    direccion VARCHAR(50) NOT NULL,
    fotografia VARCHAR(50)NOT NULL,
    sonido VARCHAR(50)NOT NULL,
    edicion VARCHAR(50)NOT NULL,
    arte VARCHAR(50) NOT NULL
    );



CREATE TABLE CATEGORIA(
    id_categoria INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    camara VARCHAR(50) NOT NULL,
    iluminacion VARCHAR(50) NOT NULL,
    sonido VARCHAR(50) NOT NULL,
    grip VARCHAR(50) NOT NULL
    );



CREATE TABLE TIPO_PRODUCCION(
    id_tipo_produccion INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    serie VARCHAR(50) NOT NULL,
    documental VARCHAR(50) NOT NULL,
    comercial VARCHAR(50) NOT NULL,
    videoclip VARCHAR(50) NOT NULL,
    pelicula VARCHAR(50) NOT NULL
    );


CREATE TABLE plataforma(
    id_plataforma INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    tipo_plataforma ENUM('TV','Streaming','Cine')
);



CREATE TABLE ACUERD_ECONO(
    id_acuerd_econo INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    royalties DECIMAL(10,2)NOT NULL,
    streaming DECIMAL(10,2)NOT NULL
    );



CREATE TABLE TIPO_POSTPRODUCCION(
    id_tipo_postproduccion INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    montaje VARCHAR(50)NOT NULL,
    etalonaje VARCHAR(50)NOT NULL,
    VFX VARCHAR(50)NOT NULL,
    sonorizacion VARCHAR(50)NOT NULL
    );



CREATE TABLE CALIF_MAT_GRAB(
    id_calificacion INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    descartada VARCHAR(50)NOT NULL,
    buena VARCHAR(50)NOT NULL,
    optima VARCHAR(50)NOT NULL
    );
   

    
CREATE TABLE estado_escena(
    id_estado_escena INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    pendiente VARCHAR(50)NOT NULL,
    rodada VARCHAR(50)NOT NULL,
    aprobada VARCHAR(50)NOT NULL
    );



CREATE TABLE horario_rodaje(
    id_horario_roda INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    inicio DATETIME NOT NULL,
    fin DATETIME NOT NULL   
    );



CREATE TABLE tipo_locasion(
    id_tipo_locasion INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    interior VARCHAR(50)NOT NULL,
    exterior VARCHAR(50)NOT NULL,
    estudio VARCHAR(50)NOT NULL
    );
    

    
CREATE TABLE necesidades_especiales(
    id_nece_especia INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    stunts VARCHAR(50)NOT NULL,
    efectos VARCHAR(50)NOT NULL
    );    
    
   
    
CREATE TABLE timcode(
    id_timcode INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    inicio DATETIME NOT NULL,
    fin DATETIME NOT NULL
    );    
    
   
	     
CREATE TABLE equipo_tecnico(
    id_equipo_tec INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    numero_inven INT NOT NULL,
    marca VARCHAR(50)NOT NULL,
    modelo VARCHAR(50)NOT NULL,
    caracteristicas_tecnicas VARCHAR(90)NOT NULL,
    portafolio VARCHAR(50)NOT NULL,
    disponibilidad VARCHAR(35)NOT NULL,
    fecha_adquision DATE NOT NULL,
    valor DECIMAL(10,2)NOT NULL,
    estado VARCHAR(50)NOT NULL,
    seguro VARCHAR(50)NOT NULL,
    manteni_programado VARCHAR(50)NOT NULL,
    id_categoria INT NOT NULL,
	 id_especialidad INT NOT NULL,
	 id_acuerd_econo INT NOT NULL,
	 FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria) ON DELETE CASCADE,
    FOREIGN KEY (id_especialidad) REFERENCES especialidad(id_especialidad) ON DELETE CASCADE,
    FOREIGN KEY (id_acuerd_econo) REFERENCES ACUERD_ECONO(id_acuerd_econo) ON DELETE CASCADE
    );



CREATE TABLE distribucion_exhibicion(
    id_distri_exhi INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    codigo INT NOT NULL,
    produccion VARCHAR(50)NOT NULL,
    fechas DATE NOT NULL,
    mercado_objetivo VARCHAR(90)NOT NULL,
    material_promo VARCHAR(50)NOT NULL,
    presupuesto DECIMAL(10,2)NOT NULL,
    marketing VARCHAR(50)NOT NULL,
    distribuidor VARCHAR(10)NOT NULL,
    territorio VARCHAR(50)NOT NULL,
    id_acuerd_econo INT NOT NULL,
	 FOREIGN KEY (id_acuerd_econo) REFERENCES ACUERD_ECONO(id_acuerd_econo) ON DELETE CASCADE
	 );



CREATE TABLE postproduccion(
    id_postproduccion INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    codigo_proceso INT NOT NULL,
    responsable VARCHAR(50)NOT NULL,
    estado VARCHAR(50)NOT NULL,
    material_utilizado VARCHAR(90)NOT NULL,
    porcentaje_compl DECIMAL(10,2)NOT NULL,
    versiones_gene VARCHAR(50)NOT NULL,
    software VARCHAR(50)NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    aprobaciones_necesarias VARCHAR(50)NOT NULL,
    produccion VARCHAR(50)NOT NULL,
    id_tipo_produccion INT NOT NULL,
	 FOREIGN KEY (id_tipo_produccion) REFERENCES tipo_produccion(id_tipo_produccion) ON DELETE CASCADE
	 );
   
   

CREATE TABLE material_grabado(
    id_material_grabado INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    codigo_mater INT NOT NULL,
    produccion VARCHAR(50)NOT NULL,
    dia_rodaje DATE NOT NULL,
    escena VARCHAR(50)NOT NULL,
    toma INT NOT NULL,
    audio_asociado VARCHAR(50)NOT NULL,
    obsevaciones_director TEXT NOT NULL,
    resolucion VARCHAR(30)NOT NULL,
    camara_utilizada VARCHAR(50)NOT NULL,
    tarjeta_disco VARCHAR(50)NOT NULL,
    formato VARCHAR(50)NOT NULL,
    duracion INT NOT NULL,
    id_timcode INT NOT NULL,
    id_calificacion INT NOT NULL,
    	 FOREIGN KEY (id_timcode) REFERENCES timcode(id_timcode) ON DELETE CASCADE,
		 FOREIGN KEY (id_calificacion) REFERENCES CALIF_MAT_GRAB(id_calificacion) ON DELETE CASCADE

	 );


	 
CREATE TABLE actores_talentos(
    id_actores_talentos INT  NOT NULL PRIMARY KEY AUTO_INCREMENT,
    codigo_actor INT NOT NULL,
    nombres VARCHAR(50)NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    documento_id VARCHAR(15)NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    representante VARCHAR(50)NOT NULL,
    caracteristicas_fisicas TEXT NOT NULL,
    personajes_interpretados TEXT NOT NULL,
    categoria_sindical VARCHAR(50)NOT NULL,
    disponibilidad VARCHAR(50)NOT NULL,
    trabajos_previos TEXT NOT NULL,
    habilidades_especiales TEXT NOT NULL,
    id_personal INT NOT NULL,
	 id_acuerd_econo INT NOT NULL,    
    	 FOREIGN KEY (id_personal) REFERENCES personal(id_personal) ON DELETE CASCADE,
		 FOREIGN KEY (id_acuerd_econo) REFERENCES ACUERD_ECONO(id_acuerd_econo) ON DELETE CASCADE
   	 );



CREATE TABLE plan_rodaje(
    id_plan_rodaje INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    codigo_actor INT NOT NULL,
    localizacion VARCHAR(50)NOT NULL,
    escenas_programadas INT NOT NULL,
    plan_contingencia TEXT NOT NULL,
    requeriminetos_especiales TEXT NOT NULL,
    equipamento_necesario TEXT NOT NULL,
    equipo_tecnico_asignado TEXT NOT NULL,
    personajes_requeridos TEXT NOT NULL,
    fecha DATE NOT NULL,
    dia_rodaje DATE NOT NULL,    
    id_horario_roda INT NOT NULL,    
    	 FOREIGN KEY (id_horario_roda) REFERENCES horario_rodaje(id_horario_roda) ON DELETE CASCADE  
	 );
 

 
CREATE TABLE localizaciones(
    id_localizaciones INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    codigo_locali INT NOT NULL,
    permisos_necesarios TEXT NOT NULL,
    limitaciones_uso TEXT NOT NULL,
    producciones_previas TEXT NOT NULL,
    facilidades_disponibles TEXT NOT NULL,
    costos DECIMAL(10,2) NOT NULL,
    caracteristicas_relevantes TEXT NOT NULL,
    propietario VARCHAR(30)NOT NULL,
    coordenadas VARCHAR(50)NOT NULL,
    direccion VARCHAR(50)NOT NULL,
    nombre VARCHAR(50)NOT NULL,
    accesibilidad TEXT NOT NULL,
    id_tipo_locasion INT NOT NULL,
	 id_acuerd_econo INT NOT NULL,   
    	 FOREIGN KEY (id_tipo_locasion) REFERENCES tipo_locasion(id_tipo_locasion) ON DELETE CASCADE,
		 FOREIGN KEY (id_acuerd_econo) REFERENCES ACUERD_ECONO(id_acuerd_econo) ON DELETE CASCADE   	 
	 );



CREATE TABLE escenas(
    id_escenas INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    numero_escena INT NOT NULL,
    produccion VARCHAR(50)NOT NULL,
    tiempo_estimado_rodaje DATE NOT NULL,
    localizacion TEXT NOT NULL,
    complejidad_tecnica TEXT NOT NULL,
    personajes_involucrados TEXT NOT NULL,
    descripcion TEXT NOT NULL,
    guion_asociado TEXT NOT NULL,
    id_nece_especia INT NOT NULL,
    id_estado_escena INT NOT NULL,
    id_localizaciones INT NOT NULL,
    id_horario_roda INT NOT NULL,
    id_calificacion INT NOT NULL,
    id_material_grabado INT NOT NULL,        
    	 FOREIGN KEY (id_nece_especia) REFERENCES necesidades_especiales(id_nece_especia) ON DELETE CASCADE,
		 FOREIGN KEY (id_estado_escena) REFERENCES estado_escena(id_estado_escena) ON DELETE CASCADE,
		 FOREIGN KEY (id_localizaciones) REFERENCES localizaciones(id_localizaciones) ON DELETE CASCADE,
		 FOREIGN KEY (id_horario_roda) REFERENCES horario_rodaje(id_horario_roda) ON DELETE CASCADE,
		 FOREIGN KEY (id_calificacion) REFERENCES CALIF_MAT_GRAB(id_calificacion) ON DELETE CASCADE,
		 FOREIGN KEY (id_material_grabado) REFERENCES material_grabado(id_material_grabado) ON DELETE CASCADE    	 
	    );	 
	 

	 
CREATE TABLE producciones(
    id_producciones INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    codigo_produccion INT NOT NULL,
    productor_ejecutivo VARCHAR(50)NOT NULL,
    director VARCHAR(50) NOT NULL,
    fecha_inicio DATE NOT NULL,
    duracion_estimada VARCHAR (50) NOT NULL,
    etapa_actual VARCHAR(50) NOT NULL,
    financiador VARCHAR(50)NOT NULL,
    genero VARCHAR(50)NOT NULL,
    presupuesto_asignado DECIMAL(10,2)NOT NULL,
    estado VARCHAR(50)NOT NULL,
    titulo VARCHAR(50)NOT NULL,
    id_tipo_produccion INT NOT NULL,
    id_actores_talentos INT NOT NULL,
    id_escenas INT NOT NULL, 
	 id_personal INT NOT NULL,
	 id_distri_exhi INT NOT NULL, 
	 id_acuerd_econo INT NOT NULL,      
    	 FOREIGN KEY (id_tipo_produccion) REFERENCES tipo_produccion(id_tipo_produccion) ON DELETE CASCADE,
		 FOREIGN KEY (id_actores_talentos) REFERENCES actores_talentos(id_actores_talentos) ON DELETE CASCADE,
		 FOREIGN KEY (id_escenas) REFERENCES escenas(id_escenas) ON DELETE CASCADE,
		 FOREIGN KEY (id_personal) REFERENCES personal(id_personal) ON DELETE CASCADE,
		 FOREIGN KEY (id_distri_exhi) REFERENCES distribucion_exhibicion(id_distri_exhi) ON DELETE CASCADE,
		 FOREIGN KEY (id_acuerd_econo) REFERENCES ACUERD_ECONO(id_acuerd_econo) ON DELETE CASCADE
	     	 
	    );	 


INSERT INTO ACUERD_ECONO(royalties, streaming) VALUES
(2098.57,342.52),
(1187.57,679.46),
(2341.18,1450.39),
(2730.45,447.8),
(1554.8,350.66),
(1046.59,1159.1),
(566.34,638.02),
(2124.71,1226.4),
(1051.1,1301.75),
(2523.58,311.05),
(2514.55,1486.84),
(1350.63,564.32),
(2893.03,872.21),
(731.86,464.42),
(2618.74,1326.33),
(2517.82,1540.54),
(1840.57,1954.3),
(1446.34,1238.47),
(2573.51,1351.48),
(2654.27,1281.5);

-- CATEGORIA
INSERT INTO CATEGORIA (camara, iluminacion, sonido, grip) VALUES
('FX6 Pro','Aputure 600D','Zoom H6','GripMaster 200'),
('Komodo','Nanlite Forza','Zoom H6','GripFlex 500'),
('FS7 Pro','Godox VL150','Rode NTG3','GripPro 100'),
('FX6','Aputure 600D','DPA 4017','GripLite 300'),
('BM6K','Godox VL150','Rode NTG4','GripX 250'),
('Komodo','ARRI SkyPanel S60','Rode NTG3','GripMaster 200'),
('FS7','ARRI SkyPanel S60','Rode NTG3','GripX 250'),
('FS7 Pro','Nanlite Forza','Tascam DR-60','GripFlex 500'),
('BM6K Pro','Aputure 600D','Rode NTG4','GripX 250'),
('RedV-Raptor Pro','Aputure 300D','Tascam DR-60','GripX 250'),
('UrsaMini','Aputure 600D','DPA 4017','GripFlex 500'),
('FX6','ARRI SkyPanel S60','Rode NTG3','GripLite 300'),
('UrsaMini','Nanlite Forza','Tascam DR-60','GripX 250'),
('AlexaMini','Aputure 300D','Sennheiser MKH416','GripMaster 200'),
('RedV-Raptor','Nanlite 720B','Zoom H6','GripMaster 200'),
('A7SIII','Nanlite Forza','Sennheiser MKH416','GripPro 100'),
('RedV-Raptor','Aputure 300D','Sennheiser MKH416','GripPro 100'),
('RedV-Raptor','Aputure 600D','Zoom H6','GripLite 300'),
('RedV-Raptor','Aputure 300D','Sennheiser MKH416','GripX 250'),
('FS7','ARRI SkyPanel S60','Zoom H6','GripPro 100');

-- ESPECIALIDAD
INSERT INTO ESPECIALIDAD (direccion, fotografia, sonido, edicion, arte) VALUES
('Edición','Básica','Intermedio','Lineal','Escenografía'),
('VFX','Básica','Intermedio','No Lineal','Maquillaje'),
('Iluminación','Intermedia','Avanzado','Básica','Diseño'),
('Iluminación','Intermedia','Avanzado','Básica','Vestuario'),
('VFX','Profesional','Básico','No Lineal','Diseño'),
('Fotografía','Avanzada','Básico','No Lineal','Diseño'),
('Dirección','Básica','Básico','No Lineal','Escenografía'),
('Dirección','Avanzada','Básico','No Lineal','Vestuario'),
('VFX','Intermedia','Intermedio','Básica','Diseño'),
('VFX','Profesional','Intermedio','Lineal','Escenografía'),
('Montaje','Avanzada','Profesional','Básica','Maquillaje'),
('Dirección','Básica','Básico','Básica','Vestuario'),
('Fotografía','Intermedia','Intermedio','No Lineal','Maquillaje'),
('Sonido','Profesional','Intermedio','Avanzada','Maquillaje'),
('Edición','Básica','Profesional','Lineal','Escenografía'),
('Iluminación','Básica','Básico','No Lineal','Diseño'),
('Montaje','Profesional','Profesional','No Lineal','Maquillaje'),
('Dirección','Intermedia','Profesional','Lineal','Maquillaje'),
('Arte','Profesional','Avanzado','Básica','Maquillaje'),
('Sonido','Intermedia','Avanzado','No Lineal','Escenografía');

-- TIPO_PRODUCCION
INSERT INTO TIPO_PRODUCCION (serie, documental, comercial, videoclip, pelicula) VALUES
('Drama','Cultura','Publicidad','Pop','Documental'),
('Comedia','Naturaleza','Publicidad','Rock','Cine independiente'),
('Drama','Historia','Brand','Pop','Cine comercial'),
('Drama','Naturaleza','Brand','Indie','Festival'),
('Comedia','Cultura','Institucional','Indie','Documental'),
('Comedia','Cultura','Brand','Indie','Cine independiente'),
('Drama','Ciencia','Publicidad','Pop','Cine comercial'),
('Sci-Fi','Historia','Promocional','Pop','Cine comercial'),
('Sci-Fi','Cultura','Institucional','Electrónica','Festival'),
('Drama','Cultura','Publicidad','Rock','Festival'),
('Drama','Naturaleza','Institucional','Indie','Festival'),
('Comedia','Cultura','Institucional','Indie','Documental'),
('Sci-Fi','Naturaleza','Publicidad','Electrónica','Festival'),
('Drama','Naturaleza','Promocional','Rock','Festival'),
('Comedia','Ciencia','Brand','Pop','Cine independiente'),
('Drama','Historia','Publicidad','Indie','Cine comercial'),
('Thriller','Historia','Publicidad','Indie','Festival'),
('Drama','Cultura','Institucional','Rock','Cine independiente'),
('Sci-Fi','Ciencia','Institucional','Rock','Cine comercial'),
('Comedia','Ciencia','Publicidad','Rock','Festival');

-- plataforma
INSERT INTO plataforma (tipo_plataforma) VALUES
('Streaming'),
('Cine'),
('Cine'),
('TV'),
('Streaming'),
('TV'),
('Cine'),
('TV'),
('Streaming'),
('TV'),
('Streaming'),
('TV'),
('TV'),
('Streaming'),
('Streaming'),
('Streaming'),
('TV'),
('TV'),
('TV'),
('Cine');

-- TIPO_POSTPRODUCCION
INSERT INTO TIPO_POSTPRODUCCION (montaje, etalonaje, VFX, sonorizacion) VALUES
('Montaje lineal','Avanzado','Intermedio','Foley'),
('Montaje lineal','Avanzado','Intermedio','Ambiente'),
('Montaje avanzado','Avanzado','Avanzado','Ambiente'),
('Montaje no lineal','Básico','Básico','Foley'),
('Montaje lineal','Profesional','Intermedio','Diálogo'),
('Montaje lineal','Profesional','Intermedio','Foley'),
('Montaje avanzado','Avanzado','Intermedio','Ambiente'),
('Montaje avanzado','Básico','Intermedio','Ambiente'),
('Montaje lineal','Avanzado','Básico','Ambiente'),
('Montaje no lineal','Básico','Avanzado','Ambiente'),
('Montaje avanzado','Profesional','Avanzado','Ambiente'),
('Montaje avanzado','Básico','Intermedio','Foley'),
('Montaje lineal','Profesional','Intermedio','Ambiente'),
('Montaje no lineal','Profesional','Básico','Ambiente'),
('Montaje no lineal','Profesional','Intermedio','Ambiente'),
('Montaje no lineal','Avanzado','Intermedio','Ambiente'),
('Montaje no lineal','Profesional','Básico','Diálogo'),
('Montaje no lineal','Profesional','Intermedio','Ambiente'),
('Montaje avanzado','Básico','Avanzado','Ambiente'),
('Montaje no lineal','Avanzado','Avanzado','Diálogo');

-- CALIF_MAT_GRAB
INSERT INTO CALIF_MAT_GRAB (descartada, buena, optima) VALUES
('Desenfoque','Buena con corrección','Óptima'),
('Desenfoque','Buena','Listo para entrega'),
('Corrupción','Buena con corrección','Excelente'),
('Desenfoque','Buena con corrección','Listo para entrega'),
('Ruido','Buena','Excelente'),
('Corrupción','Aceptable','Listo para entrega'),
('Ruido','Buena con corrección','Listo para entrega'),
('Corrupción','Buena','Listo para entrega'),
('Desenfoque','Aceptable','Óptima'),
('Corrupción','Buena con corrección','Óptima'),
('Ruido','Aceptable','Óptima'),
('Ruido','Aceptable','Excelente'),
('Corrupción','Aceptable','Excelente'),
('Desenfoque','Buena','Listo para entrega'),
('Ruido','Buena','Listo para entrega'),
('Desenfoque','Buena con corrección','Excelente'),
('Ruido','Aceptable','Listo para entrega'),
('Corrupción','Aceptable','Óptima'),
('Desenfoque','Aceptable','Óptima'),
('Corrupción','Buena','Excelente');

-- estado_escena
INSERT INTO estado_escena (pendiente, rodada, aprobada) VALUES
('Por rodar','Rodada','No aprobada'),
('Por rodar','Rodada parcialmente','No aprobada'),
('Pendiente confirmación','Rodada','Aprobada'),
('Reprogramada','Rodada','Aprobada con retoques'),
('Pendiente confirmación','Rodada','Aprobada'),
('Reprogramada','Rodada parcialmente','Aprobada'),
('Pendiente confirmación','En rodaje','Aprobada'),
('Pendiente confirmación','Rodada parcialmente','Aprobada con retoques'),
('Por rodar','Rodada','Aprobada con retoques'),
('Reprogramada','Rodada parcialmente','Aprobada'),
('Por rodar','Rodada parcialmente','Aprobada con retoques'),
('Por rodar','Rodada','Aprobada con retoques'),
('Por rodar','Rodada parcialmente','Aprobada con retoques'),
('Pendiente confirmación','Rodada','No aprobada'),
('Por rodar','En rodaje','No aprobada'),
('Pendiente confirmación','Rodada','No aprobada'),
('Reprogramada','En rodaje','No aprobada'),
('Pendiente confirmación','Rodada parcialmente','Aprobada con retoques'),
('Reprogramada','Rodada parcialmente','Aprobada con retoques'),
('Por rodar','En rodaje','Aprobada con retoques');

-- horario_rodaje
INSERT INTO horario_rodaje (inicio, fin) VALUES
('2025-10-01 16:00:00','2025-10-02 02:00:00'),
('2025-10-02 13:00:00','2025-10-02 23:00:00'),
('2025-10-03 16:00:00','2025-10-04 01:00:00'),
('2025-10-04 13:00:00','2025-10-04 21:00:00'),
('2025-10-05 15:00:00','2025-10-06 00:00:00'),
('2025-10-06 16:00:00','2025-10-07 02:00:00'),
('2025-10-07 17:00:00','2025-10-08 03:00:00'),
('2025-10-08 14:00:00','2025-10-08 23:00:00'),
('2025-10-09 14:00:00','2025-10-09 22:00:00'),
('2025-10-10 16:00:00','2025-10-11 01:00:00'),
('2025-10-01 13:00:00','2025-10-01 22:00:00'),
('2025-10-02 15:00:00','2025-10-03 00:00:00'),
('2025-10-03 14:00:00','2025-10-03 23:00:00'),
('2025-10-04 14:00:00','2025-10-05 00:00:00'),
('2025-10-05 17:00:00','2025-10-05 23:00:00'),
('2025-10-06 16:00:00','2025-10-07 02:00:00'),
('2025-10-07 17:00:00','2025-10-07 23:00:00'),
('2025-10-08 13:00:00','2025-10-08 22:00:00'),
('2025-10-09 14:00:00','2025-10-09 23:00:00'),
('2025-10-10 14:00:00','2025-10-10 20:00:00');

-- tipo_locasion
INSERT INTO tipo_locasion (interior, exterior, estudio) VALUES
('Set A','Calle principal','Estudio 1'),
('Apartamento','Calle principal','Estudio 1'),
('Set A','Calle principal','Estudio 1'),
('Casa antigua','Plaza','Set A'),
('Casa antigua','Parque','Set A'),
('Set A','Playa','Set A'),
('Oficina','Parque','Set B'),
('Apartamento','Parque','Set B'),
('Apartamento','Playa','Estudio 2'),
('Oficina','Playa','Estudio 2'),
('Set A','Plaza','Set B'),
('Oficina','Playa','Estudio 1'),
('Oficina','Parque','Estudio 1'),
('Casa antigua','Calle principal','Set B'),
('Oficina','Playa','Set A'),
('Set A','Parque','Set A'),
('Set A','Calle principal','Estudio 1'),
('Oficina','Plaza','Set A'),
('Casa antigua','Calle principal','Set A'),
('Casa antigua','Plaza','Estudio 2');

-- necesidades_especiales
INSERT INTO necesidades_especiales (stunts, efectos) VALUES
('Acrobacia','Pirotecnia simulada'),
('Stunt de lucha','Pirotecnia simulada'),
('Acrobacia','Efecto de humo'),
('Acrobacia','Lluvia artificial'),
('Acrobacia','Efecto de humo'),
('Stunt de lucha','Lluvia artificial'),
('Stunt de lucha','Efecto de humo'),
('Acrobacia','Lluvia artificial'),
('Stunt de lucha','Pirotecnia simulada'),
('Caída controlada','Lluvia artificial'),
('Stunt de lucha','Pirotecnia simulada'),
('Stunt de lucha','Efecto de humo'),
('Acrobacia','Efecto de humo'),
('Stunt de lucha','Lluvia artificial'),
('Caída controlada','Lluvia artificial'),
('Stunt de lucha','Pirotecnia simulada'),
('Stunt de lucha','Pirotecnia simulada'),
('Stunt de lucha','Lluvia artificial'),
('Stunt de lucha','Lluvia artificial'),
('Acrobacia','Efecto de humo');

-- timcode
INSERT INTO timcode (inicio, fin) VALUES
('2025-10-01 07:00:00','2025-10-01 07:05:00'),
('2025-10-01 07:06:00','2025-10-01 07:11:00'),
('2025-10-01 07:12:00','2025-10-01 07:17:00'),
('2025-10-01 07:18:00','2025-10-01 07:23:00'),
('2025-10-01 07:24:00','2025-10-01 07:29:00'),
('2025-10-01 07:30:00','2025-10-01 07:35:00'),
('2025-10-01 07:36:00','2025-10-01 07:41:00'),
('2025-10-01 07:42:00','2025-10-01 07:47:00'),
('2025-10-01 07:48:00','2025-10-01 07:53:00'),
('2025-10-01 07:54:00','2025-10-01 07:59:00'),
('2025-10-01 08:00:00','2025-10-01 08:05:00'),
('2025-10-01 08:06:00','2025-10-01 08:11:00'),
('2025-10-01 08:12:00','2025-10-01 08:17:00'),
('2025-10-01 08:18:00','2025-10-01 08:23:00'),
('2025-10-01 08:24:00','2025-10-01 08:29:00'),
('2025-10-01 08:30:00','2025-10-01 08:35:00'),
('2025-10-01 08:36:00','2025-10-01 08:41:00'),
('2025-10-01 08:42:00','2025-10-01 08:47:00'),
('2025-10-01 08:48:00','2025-10-01 08:53:00'),
('2025-10-01 08:54:00','2025-10-01 08:59:00');

-- PERSONAL
INSERT INTO PERSONAL (codigo, nombres, apellidos, experiencia_previa, portafolio, disponibilidad, tarifa_diaria, tarifa_semanal, contacto) VALUES
(1000,'Diego','Suárez','1 años en producción','diego_suárez_port.pdf','vacaciones',335.98,1737.43,'3675575808'),
(1001,'Isabela','Ramírez','12 años en producción','isabela_ramírez_port.pdf','ocupado',254.39,1521.67,'3022489409'),
(1002,'Valentina','Ramírez','7 años en producción','valentina_ramírez_port.pdf','vacaciones',145.69,921.91,'3573519947'),
(1003,'Isabela','Cano','6 años en producción','isabela_cano_port.pdf','ocupado',349.09,2129.72,'3570900658'),
(1004,'Diego','Torres','5 años en producción','diego_torres_port.pdf','disponible',112.58,606.26,'3181922443'),
(1005,'Sofía','Díaz','4 años en producción','sofía_díaz_port.pdf','vacaciones',210.73,1359.03,'3890099897'),
(1006,'Valentina','Martínez','14 años en producción','valentina_martínez_port.pdf','disponible',159.99,915.42,'3411898961'),
(1007,'Isabela','Rodríguez','5 años en producción','isabela_rodríguez_port.pdf','disponible',343.06,2094.97,'3295613415'),
(1008,'Natalia','Martínez','14 años en producción','natalia_martínez_port.pdf','disponible',235.0,1395.62,'3755728776'),
(1009,'Sofía','Gómez','5 años en producción','sofía_gómez_port.pdf','ocupado',110.8,568.48,'3719943140'),
(1010,'Óscar','Gómez','3 años en producción','óscar_gómez_port.pdf','disponible',299.01,2062.65,'3143311626'),
(1011,'Laura','Suárez','13 años en producción','laura_suárez_port.pdf','ocupado',243.71,1603.97,'3380138498'),
(1012,'Luis','Alvarez','15 años en producción','luis_alvarez_port.pdf','ocupado',160.29,990.12,'3650987442'),
(1013,'Óscar','Molina','1 años en producción','óscar_molina_port.pdf','vacaciones',339.23,1763.48,'3393955206'),
(1014,'Miguel','Vargas','11 años en producción','miguel_vargas_port.pdf','disponible',122.41,654.6,'3131009452'),
(1015,'Juan','Herrera','8 años en producción','juan_herrera_port.pdf','vacaciones',240.33,1341.65,'3348668783'),
(1016,'Valentina','Alvarez','2 años en producción','valentina_alvarez_port.pdf','vacaciones',143.02,790.77,'3998742485'),
(1017,'Miguel','Herrera','2 años en producción','miguel_herrera_port.pdf','vacaciones',140.7,745.43,'3429090631'),
(1018,'Carlos','Gómez','3 años en producción','carlos_gómez_port.pdf','ocupado',240.66,1600.02,'3468942178'),
(1019,'Laura','Alvarez','12 años en producción','laura_alvarez_port.pdf','ocupado',268.93,1851.68,'3882475098');

-- equipo_tecnico
INSERT INTO equipo_tecnico (numero_inven, marca, modelo, caracteristicas_tecnicas, portafolio, disponibilidad, fecha_adquision, valor, estado, seguro, manteni_programado, id_categoria, id_especialidad, id_acuerd_econo) VALUES
(100,'FrameHouse','AlexaMini','4K RAW','framehouse_specs.pdf','disponible','2022-06-03',36939.07,'Fuera de servicio','No','Anual',3,8,19),
(101,'PostArte','C300','6K','postarte_specs.pdf','disponible','2020-12-24',23948.64,'Fuera de servicio','No','Cada 6 meses',6,19,14),
(102,'FrameHouse','FX6','3-axis stabilization','framehouse_specs.pdf','ocupado','2022-04-16',17198.77,'Fuera de servicio','Sí','Anual',11,14,16),
(103,'VisualLab','UrsaMini','Wireless','visuallab_specs.pdf','disponible','2022-07-20',5132.54,'Revisión','No','Anual',13,17,1),
(104,'Luz y Sombra','AlexaMini','3-axis stabilization','luz_y_sombra_specs.pdf','disponible','2021-01-19',26307.22,'Fuera de servicio','No','Cada 3 meses',15,2,7),
(105,'VisualLab','RedV-Raptor','FullFrame','visuallab_specs.pdf','ocupado','2022-06-16',44137.65,'Revisión','Sí','Anual',20,8,6),
(106,'VisualLab','RedV-Raptor','4K RAW','visuallab_specs.pdf','ocupado','2020-07-09',11855.27,'Activo','No','Anual',5,16,10),
(107,'Luz y Sombra','A7SIII','3-axis stabilization','luz_y_sombra_specs.pdf','ocupado','2022-08-25',12791.56,'Fuera de servicio','Sí','Cada 6 meses',7,20,17),
(108,'FilmCraft','FX6','6K','filmcraft_specs.pdf','ocupado','2021-11-27',46765.02,'Fuera de servicio','No','Anual',10,10,19),
(109,'PostArte','AlexaMini','FullFrame','postarte_specs.pdf','ocupado','2023-01-08',24629.6,'Revisión','No','Cada 6 meses',11,7,8),
(110,'PostArte','UrsaMini','FullFrame','postarte_specs.pdf','ocupado','2020-03-30',16454.28,'Revisión','No','Cada 6 meses',5,16,2),
(111,'FilmCraft','RedV-Raptor','Wireless','filmcraft_specs.pdf','ocupado','2020-07-24',43810.17,'Revisión','Sí','Cada 3 meses',15,1,5),
(112,'CámaraPro','BM6K','4K RAW','cámarapro_specs.pdf','ocupado','2021-06-26',17457.21,'Fuera de servicio','No','Cada 3 meses',3,11,18),
(113,'CámaraPro','FS7','3-axis stabilization','cámarapro_specs.pdf','disponible','2023-06-18',4166.3,'Fuera de servicio','No','Anual',3,14,4),
(114,'StudioOne','AlexaMini','FullFrame','studioone_specs.pdf','ocupado','2020-02-29',3062.76,'Activo','No','Cada 6 meses',12,14,5),
(115,'ProduccionesLatam','RedV-Raptor','3-axis stabilization','produccioneslatam_specs.pdf','disponible','2020-12-14',9413.41,'Fuera de servicio','No','Cada 3 meses',8,16,19),
(116,'FilmCraft','Komodo','3-axis stabilization','filmcraft_specs.pdf','ocupado','2022-07-30',13362.07,'Activo','No','Cada 6 meses',18,6,3),
(117,'FrameHouse','FS7','Wireless','framehouse_specs.pdf','ocupado','2023-08-01',48131.83,'Fuera de servicio','No','Cada 6 meses',10,7,13),
(118,'FrameHouse','FX6','FullFrame','framehouse_specs.pdf','ocupado','2023-03-17',18460.79,'Revisión','No','Anual',13,9,1),
(119,'PostArte','C300','Wireless','postarte_specs.pdf','ocupado','2021-08-09',38966.46,'Activo','No','Anual',7,20,9);

-- distribucion_exhibicion
INSERT INTO distribucion_exhibicion (codigo, produccion, fechas, mercado_objetivo, material_promo, presupuesto, marketing, distribuidor, territorio, id_acuerd_econo) VALUES
(5000,'Videoclip Q','2025-03-12','LatAm','promo_0.jpg',181163.72,'Mixto','CineCol','Argentina',15),
(5001,'Corto A','2025-10-24','Colombia','promo_1.jpg',147810.15,'Digital','VisualLab','Argentina',14),
(5002,'Corto B','2025-04-13','Internacional','promo_2.jpg',158370.0,'Tradicional','Luz y Somb','Perú',9),
(5003,'Corto B','2025-05-12','Europa','promo_3.jpg',193639.89,'Tradicional','MediaWorks','Colombia',15),
(5004,'Corto A','2025-03-14','Internacional','promo_4.jpg',172727.42,'Mixto','CámaraPro','Perú',12),
(5005,'Corto A','2025-07-22','LatAm','promo_5.jpg',56569.42,'Digital','FrameHouse','Argentina',9),
(5006,'Comercial Z','2025-07-15','Colombia','promo_6.jpg',26127.49,'Digital','FrameHouse','Colombia',20),
(5007,'Comercial Z','2025-06-17','Norteamérica','promo_7.jpg',48166.6,'Digital','FrameHouse','España',10),
(5008,'Videoclip Q','2025-07-29','LatAm','promo_8.jpg',32256.52,'Digital','VisualLab','Chile',4),
(5009,'Corto A','2025-05-01','Norteamérica','promo_9.jpg',31454.49,'Tradicional','MediaWorks','España',18),
(5010,'Documental Y','2025-10-28','Internacional','promo_10.jpg',177655.69,'Mixto','StudioOne','Chile',20),
(5011,'Documental Y','2025-05-24','LatAm','promo_11.jpg',139604.73,'Digital','FrameHouse','Chile',8),
(5012,'Serie X','2025-02-20','Colombia','promo_12.jpg',111170.84,'Mixto','MediaWorks','Colombia',13),
(5013,'Serie X','2025-04-08','LatAm','promo_13.jpg',190057.1,'Tradicional','StudioOne','España',7),
(5014,'Videoclip Q','2025-01-11','LatAm','promo_14.jpg',158424.95,'Digital','FilmCraft','Perú',7),
(5015,'Corto A','2025-10-11','Internacional','promo_15.jpg',119344.7,'Digital','MediaWorks','México',20),
(5016,'Corto A','2025-05-22','Internacional','promo_16.jpg',197567.82,'Mixto','VisualLab','México',4),
(5017,'Videoclip Q','2025-01-14','Internacional','promo_17.jpg',7897.76,'Digital','PostArte','Argentina',1),
(5018,'Corto B','2025-05-16','LatAm','promo_18.jpg',29717.92,'Tradicional','Luz y Somb','Colombia',3),
(5019,'Documental Y','2025-08-18','Colombia','promo_19.jpg',105081.4,'Digital','FrameHouse','Perú',8);

-- material_grabado
INSERT INTO material_grabado (codigo_mater, produccion, dia_rodaje, escena, toma, audio_asociado, obsevaciones_director, resolucion, camara_utilizada, tarjeta_disco, formato, duracion, id_timcode, id_calificacion) VALUES
(7000,'Comercial Z','2025-10-02','E24',9,'audio_0.wav','Plena luz natural','2K','C300','SD_8','MOV',441,14,4),
(7001,'Documental Y','2025-10-23','E30',8,'audio_1.wav','Buena toma','4K','FS7','SD_78','MP4',97,5,9),
(7002,'Comercial Z','2025-10-21','E19',9,'audio_2.wav','Plena luz natural','2K','FX9','SD_68','MOV',494,17,20),
(7003,'Documental Y','2025-10-04','E26',2,'audio_3.wav','Ruido en algunos segundos','2K','AlexaMini','SD_30','MOV',377,15,13),
(7004,'Documental Y','2025-10-24','E4',6,'audio_4.wav','Necesita color correction','2K','A7SIII','SD_48','MP4',515,3,3),
(7005,'Corto A','2025-10-03','E14',2,'audio_5.wav','Plena luz natural','4K','RedV-Raptor','SD_8','RAW',367,4,14),
(7006,'Serie X','2025-10-28','E22',7,'audio_6.wav','Buena toma','2K','FX9','SD_40','MOV',136,19,17),
(7007,'Corto B','2025-10-05','E22',8,'audio_7.wav','Ruido en algunos segundos','4K','FS7','SD_72','MOV',147,9,19),
(7008,'Corto B','2025-10-26','E14',9,'audio_8.wav','Buena toma','FullHD','A7SIII','SD_4','MP4',309,10,11),
(7009,'Serie X','2025-10-01','E6',3,'audio_9.wav','Necesita color correction','4K','BM6K','SD_95','RAW',61,3,17),
(7010,'Corto B','2025-10-13','E14',8,'audio_10.wav','Plena luz natural','4K','FS7','SD_40','RAW',362,19,20),
(7011,'Corto A','2025-10-29','E2',3,'audio_11.wav','Ruido en algunos segundos','FullHD','C300','SD_87','MP4',308,15,14),
(7012,'Documental Y','2025-10-20','E15',7,'audio_12.wav','Plena luz natural','4K','RedV-Raptor','SD_15','MOV',470,4,10),
(7013,'Videoclip Q','2025-10-22','E19',8,'audio_13.wav','Plena luz natural','4K','Komodo','SD_51','RAW',86,1,7),
(7014,'Serie X','2025-10-31','E7',3,'audio_14.wav','Plena luz natural','2K','FS7','SD_16','MP4',539,14,6),
(7015,'Corto B','2025-10-13','E18',4,'audio_15.wav','Plena luz natural','4K','UrsaMini','SD_95','MP4',476,1,15),
(7016,'Corto A','2025-10-28','E11',10,'audio_16.wav','Necesita color correction','FullHD','UrsaMini','SD_91','RAW',457,10,4),
(7017,'Documental Y','2025-10-01','E11',3,'audio_17.wav','Necesita color correction','FullHD','FS7','SD_12','MOV',138,8,14),
(7018,'Comercial Z','2025-10-13','E17',2,'audio_18.wav','Necesita color correction','2K','FS7','SD_29','MOV',202,3,17),
(7019,'Videoclip Q','2025-10-04','E17',9,'audio_19.wav','Ruido en algunos segundos','2K','FS7','SD_94','RAW',181,8,4);

-- localizaciones
INSERT INTO localizaciones (codigo_locali, permisos_necesarios, limitaciones_uso, producciones_previas, facilidades_disponibles, costos, caracteristicas_relevantes, propietario, coordenadas, direccion, nombre, accesibilidad, id_tipo_locasion, id_acuerd_econo) VALUES
(8000,'Permiso Alcaldía','Restricción ruido','Comercial Y','Baños, electricidad',4898.71,'Espacio cerrado','Carlos Sánchez','10.831,-73.7205','Calle 119 #194-73','Edificio Colonial','Baja',19,20),
(8001,'Sin permisos','Horario limitado','Ninguna','Baños, electricidad',3630.15,'Acceso fácil','Pedro Torres','7.1119,-74.0858','Calle 91 #130-10','Finca Los Álamos','Media',15,2),
(8002,'Permiso Alcaldía','Restricción ruido','Ninguna','Baños, electricidad',5228.4,'Vista panorámica','Marta Molina','0.1696,-75.3729','Calle 142 #190-6','Edificio Colonial','Baja',7,11),
(8003,'Permiso privado','Restricción ruido','Comercial Y','Baños, electricidad',3714.08,'Acceso fácil','Carlos Cano','3.5071,-79.6086','Calle 182 #113-57','Casa Solar','Media',12,10),
(8004,'Sin permisos','Restricción ruido','Ninguna','Cocina, vestuarios',4863.51,'Espacio cerrado','Ricardo López','-4.0874,-74.4204','Calle 99 #73-33','Casa Solar','Media',3,19),
(8005,'Permiso privado','Sin limitaciones','Ninguna','Estacionamiento, acceso',7748.03,'Espacio cerrado','Luis Rodríguez','2.281,-70.62','Calle 80 #144-49','Finca Los Álamos','Alta',17,3),
(8006,'Permiso privado','Horario limitado','Serie Z','Cocina, vestuarios',3022.26,'Acceso fácil','Valentina Sánchez','10.8281,-76.5827','Calle 197 #125-25','Casa Solar','Alta',5,3),
(8007,'Sin permisos','Sin limitaciones','Corto X','Cocina, vestuarios',2826.76,'Espacio cerrado','Andrés Molina','-2.9587,-78.3775','Calle 178 #198-80','Casa Solar','Baja',15,2),
(8008,'Sin permisos','Restricción ruido','Comercial Y','Estacionamiento, acceso',4962.64,'Espacio cerrado','Pedro Ramírez','0.8163,-76.9053','Calle 121 #50-48','Edificio Colonial','Media',10,13),
(8009,'Permiso privado','Horario limitado','Serie Z','Baños, electricidad',6571.75,'Espacio cerrado','Andrés Vargas','-10.7477,-75.1941','Calle 96 #142-14','Parque Central','Media',3,6),
(8010,'Sin permisos','Restricción ruido','Comercial Y','Estacionamiento, acceso',915.37,'Vista panorámica','Pedro Castro','10.3313,-75.851','Calle 102 #129-48','Casa Solar','Media',3,12),
(8011,'Permiso Alcaldía','Sin limitaciones','Ninguna','Baños, electricidad',6745.58,'Espacio cerrado','Ricardo Rodríguez','-8.6976,-77.1312','Calle 121 #179-18','Edificio Colonial','Media',20,1),
(8012,'Permiso Alcaldía','Sin limitaciones','Ninguna','Baños, electricidad',6712.71,'Espacio cerrado','Marta Cano','-1.8419,-72.2383','Calle 61 #78-16','Parque Central','Alta',14,20),
(8013,'Sin permisos','Sin limitaciones','Corto X','Estacionamiento, acceso',4854.56,'Vista panorámica','Fernando Ortiz','-6.1935,-78.5642','Calle 110 #1-79','Finca Los Álamos','Alta',19,14),
(8014,'Permiso Alcaldía','Horario limitado','Corto X','Cocina, vestuarios',7802.31,'Vista panorámica','Fernando Suárez','0.1759,-70.1167','Calle 142 #6-50','Edificio Colonial','Alta',13,12),
(8015,'Sin permisos','Horario limitado','Corto X','Estacionamiento, acceso',6350.46,'Acceso fácil','Paola Martínez','6.516,-72.6481','Calle 86 #35-6','Finca Los Álamos','Baja',11,6),
(8016,'Permiso privado','Restricción ruido','Serie Z','Cocina, vestuarios',1621.77,'Vista panorámica','Carlos Alvarez','-11.1124,-77.9841','Calle 52 #11-41','Finca Los Álamos','Baja',13,18),
(8017,'Sin permisos','Restricción ruido','Corto X','Cocina, vestuarios',1690.61,'Acceso fácil','María Morales','-5.4428,-72.0066','Calle 112 #103-96','Edificio Colonial','Media',11,6),
(8018,'Sin permisos','Horario limitado','Serie Z','Estacionamiento, acceso',7409.62,'Espacio cerrado','Diego López','5.45,-79.2107','Calle 155 #47-70','Finca Los Álamos','Media',4,3),
(8019,'Sin permisos','Horario limitado','Ninguna','Estacionamiento, acceso',3678.14,'Espacio cerrado','Julia Sánchez','4.5544,-76.4845','Calle 11 #187-46','Edificio Colonial','Media',2,3);

-- actores_talentos
INSERT INTO actores_talentos (codigo_actor, nombres, apellidos, documento_id, fecha_nacimiento, representante, caracteristicas_fisicas, personajes_interpretados, categoria_sindical, disponibilidad, trabajos_previos, habilidades_especiales, id_personal, id_acuerd_econo) VALUES
(3000,'Luis','Castro','78865239','2022-05-19','Sofía Pérez','Altura 1.70m, cabello castaño','Reparto','Figuración','ocupado','TV Nacional','Canto, baile',3,8),
(3001,'Camila','Castro','61385847','2017-05-07','María Molina','Altura 1.70m, cabello castaño','Reparto','Actriz','ocupado','Comerciales','Equitación',3,19),
(3002,'Andrés','Cano','59251188','2009-10-04','Ricardo Vargas','Altura 1.70m, cabello castaño','Protagonista','Actor','vacaciones','TV Nacional','Equitación',17,13),
(3003,'Isabela','Martínez','45135070','2003-07-31','Pedro Díaz','Complexión delgada','Antagonista','Figuración','ocupado','TV Nacional','Canto, baile',5,3),
(3004,'Pedro','Sánchez','69741812','1995-11-04','Ricardo Castro','Complexión delgada','Protagonista','Figuración','vacaciones','Comerciales','Equitación',6,6),
(3005,'Camila','Cano','40097200','1997-05-07','Miguel Rodríguez','Altura 1.70m, cabello castaño','Antagonista','Actor','ocupado','Teatro','Stunt básico',12,15),
(3006,'Isabela','Rodríguez','92134318','1995-10-09','Carlos Torres','Ojos verdes, contextura atlética','Reparto','Figuración','ocupado','Teatro','Equitación',14,19),
(3007,'Carlos','Rodríguez','52550733','2020-09-19','Carlos Alvarez','Ojos verdes, contextura atlética','Reparto','Figuración','ocupado','TV Nacional','Stunt básico',19,6),
(3008,'Andrés','Herrera','77493234','1994-05-22','Laura Cano','Altura 1.70m, cabello castaño','Antagonista','Actor','disponible','Comerciales','Stunt básico',8,12),
(3009,'Fernando','Torres','20584397','2003-02-22','Miguel Suárez','Ojos verdes, contextura atlética','Protagonista','Figuración','ocupado','Teatro','Stunt básico',3,17),
(3010,'Sofía','Ortiz','87933054','1998-10-27','Sofía Molina','Complexión delgada','Reparto','Actriz','vacaciones','TV Nacional','Canto, baile',3,2),
(3011,'Óscar','Vargas','97393186','2001-05-11','Óscar Herrera','Complexión delgada','Reparto','Actor','ocupado','Teatro','Stunt básico',10,10),
(3012,'Natalia','Ramírez','64504816','2005-03-31','Pedro López','Complexión delgada','Protagonista','Actor','ocupado','Comerciales','Equitación',15,7),
(3013,'Ricardo','Molina','29282885','2005-12-04','Ricardo Castro','Ojos verdes, contextura atlética','Protagonista','Actriz','vacaciones','Teatro','Canto, baile',11,8),
(3014,'Pedro','Martínez','45899440','2012-01-27','Paola Rodríguez','Altura 1.70m, cabello castaño','Protagonista','Actriz','ocupado','Teatro','Equitación',8,6),
(3015,'Ricardo','Ortiz','51971886','2000-06-02','Sofía Gil','Complexión delgada','Antagonista','Actriz','ocupado','Comerciales','Canto, baile',3,13),
(3016,'Fernando','Alvarez','42310051','2001-07-21','Óscar Castro','Altura 1.70m, cabello castaño','Protagonista','Actriz','ocupado','Teatro','Stunt básico',16,10),
(3017,'Isabela','Pérez','24428014','2011-03-27','Andrés Vargas','Complexión delgada','Antagonista','Actriz','ocupado','TV Nacional','Equitación',2,19),
(3018,'Isabela','Díaz','58657117','2016-09-20','Valentina López','Ojos verdes, contextura atlética','Reparto','Actriz','vacaciones','Comerciales','Stunt básico',20,4),
(3019,'Andrés','Martínez','62868861','2008-08-23','Ricardo Suárez','Ojos verdes, contextura atlética','Protagonista','Actor','vacaciones','Teatro','Equitación',17,2);

-- plan_rodaje
INSERT INTO plan_rodaje (codigo_actor, localizacion, escenas_programadas, plan_contingencia, requeriminetos_especiales, equipamento_necesario, equipo_tecnico_asignado, personajes_requeridos, fecha, dia_rodaje, id_horario_roda) VALUES
(3001,'Parque Central',2,'Plan B listo','Stunt leve','Micrófonos, boom','Equipo C','Reparto','2025-09-20','2025-11-08',17),
(3004,'Casa Solar',5,'Cambio de equipo','Efectos lluvia','Micrófonos, boom','Equipo C','Figuración','2025-12-17','2025-10-20',19),
(3010,'Finca Los Álamos',6,'Plan B listo','Stunt leve','Micrófonos, boom','Equipo A','Reparto','2025-10-13','2025-11-13',4),
(3013,'Casa Solar',6,'Plan B listo','Sin requerimientos','Cámaras, luces','Equipo C','Reparto','2025-10-04','2025-11-11',19),
(3018,'Set A',6,'Clima lluvioso','Sin requerimientos','Micrófonos, boom','Equipo A','Figuración','2025-11-20','2025-11-16',20),
(3012,'Set A',6,'Clima lluvioso','Efectos lluvia','Grúa','Equipo C','Protagonista','2025-09-25','2025-10-02',15),
(3010,'Finca Los Álamos',2,'Cambio de equipo','Sin requerimientos','Cámaras, luces','Equipo B','Figuración','2025-12-09','2025-11-09',16),
(3001,'Set A',5,'Clima lluvioso','Sin requerimientos','Micrófonos, boom','Equipo C','Reparto','2025-11-07','2025-10-25',11),
(3005,'Finca Los Álamos',5,'Cambio de equipo','Sin requerimientos','Micrófonos, boom','Equipo C','Figuración','2025-11-27','2025-11-11',9),
(3019,'Finca Los Álamos',2,'Clima lluvioso','Stunt leve','Grúa','Equipo B','Protagonista','2025-12-30','2025-10-20',10),
(3006,'Finca Los Álamos',3,'Cambio de equipo','Stunt leve','Grúa','Equipo C','Reparto','2025-10-07','2025-10-08',19),
(3017,'Finca Los Álamos',4,'Cambio de equipo','Efectos lluvia','Micrófonos, boom','Equipo A','Reparto','2025-12-01','2025-10-06',12),
(3014,'Casa Solar',6,'Cambio de equipo','Efectos lluvia','Cámaras, luces','Equipo C','Reparto','2025-12-29','2025-11-05',9),
(3004,'Parque Central',5,'Plan B listo','Sin requerimientos','Cámaras, luces','Equipo A','Protagonista','2025-11-25','2025-11-27',17),
(3007,'Set A',1,'Clima lluvioso','Stunt leve','Micrófonos, boom','Equipo C','Reparto','2025-09-13','2025-11-13',5),
(3000,'Set A',4,'Plan B listo','Stunt leve','Micrófonos, boom','Equipo C','Protagonista','2025-12-06','2025-10-19',11),
(3009,'Parque Central',1,'Plan B listo','Sin requerimientos','Cámaras, luces','Equipo C','Figuración','2025-12-02','2025-11-24',2),
(3005,'Finca Los Álamos',2,'Clima lluvioso','Stunt leve','Micrófonos, boom','Equipo A','Figuración','2025-12-21','2025-11-29',10),
(3001,'Parque Central',3,'Plan B listo','Sin requerimientos','Cámaras, luces','Equipo B','Reparto','2025-10-29','2025-11-11',18),
(3016,'Finca Los Álamos',2,'Plan B listo','Stunt leve','Micrófonos, boom','Equipo A','Protagonista','2025-10-13','2025-10-11',15);

-- escenas
INSERT INTO escenas (numero_escena, produccion, tiempo_estimado_rodaje, localizacion, complejidad_tecnica, personajes_involucrados, descripcion, guion_asociado, id_nece_especia, id_estado_escena, id_localizaciones, id_horario_roda, id_calificacion, id_material_grabado) VALUES
(1,'Videoclip Q','2025-10-17','Casa Solar','Baja','Figuración','Escena de acción breve','guion_0.pdf',10,19,7,6,20,13),
(2,'Documental Y','2025-11-02','Finca Los Álamos','Baja','Reparto','Escena emotiva final','guion_1.pdf',4,6,5,16,11,8),
(3,'Corto A','2025-10-17','Set A','Baja','Reparto','Escena de acción breve','guion_2.pdf',11,10,19,19,1,9),
(4,'Videoclip Q','2025-10-24','Casa Solar','Baja','Figuración','Escena inicial, diálogo','guion_3.pdf',15,10,6,13,17,10),
(5,'Videoclip Q','2025-10-08','Finca Los Álamos','Media','Figuración','Escena inicial, diálogo','guion_4.pdf',8,5,16,5,15,20),
(6,'Serie X','2025-10-27','Set A','Alta','Figuración','Escena inicial, diálogo','guion_5.pdf',8,20,3,17,15,17),
(7,'Videoclip Q','2025-10-24','Parque Central','Alta','Protagonista, Reparto','Escena inicial, diálogo','guion_6.pdf',18,17,7,19,18,5),
(8,'Corto B','2025-10-21','Set A','Baja','Figuración','Escena inicial, diálogo','guion_7.pdf',19,16,3,17,15,2),
(9,'Documental Y','2025-10-09','Set A','Media','Figuración','Escena inicial, diálogo','guion_8.pdf',18,15,10,1,13,9),
(10,'Corto A','2025-11-17','Casa Solar','Alta','Protagonista, Reparto','Escena inicial, diálogo','guion_9.pdf',14,12,3,18,2,3),
(11,'Documental Y','2025-10-03','Finca Los Álamos','Media','Protagonista, Reparto','Escena inicial, diálogo','guion_10.pdf',14,12,13,15,13,13),
(12,'Corto A','2025-11-13','Casa Solar','Alta','Reparto','Escena inicial, diálogo','guion_11.pdf',6,18,13,17,5,8),
(13,'Corto A','2025-11-18','Parque Central','Media','Reparto','Escena emotiva final','guion_12.pdf',18,14,18,13,8,8),
(14,'Documental Y','2025-10-23','Casa Solar','Media','Protagonista, Reparto','Escena emotiva final','guion_13.pdf',4,2,14,20,1,8),
(15,'Corto B','2025-10-05','Parque Central','Alta','Protagonista, Reparto','Escena de acción breve','guion_14.pdf',20,2,8,2,13,15),
(16,'Corto B','2025-11-04','Casa Solar','Baja','Protagonista, Reparto','Escena emotiva final','guion_15.pdf',10,8,19,11,19,20),
(17,'Videoclip Q','2025-11-22','Finca Los Álamos','Baja','Reparto','Escena inicial, diálogo','guion_16.pdf',17,8,14,10,9,2),
(18,'Comercial Z','2025-11-30','Casa Solar','Alta','Figuración','Escena de acción breve','guion_17.pdf',18,16,2,12,13,17),
(19,'Serie X','2025-11-14','Set A','Media','Protagonista, Reparto','Escena de acción breve','guion_18.pdf',13,6,18,16,8,8),
(20,'Serie X','2025-11-24','Casa Solar','Media','Protagonista, Reparto','Escena emotiva final','guion_19.pdf',14,14,18,17,5,13);

-- producciones
INSERT INTO producciones (codigo_produccion, productor_ejecutivo, director, fecha_inicio, duracion_estimada, etapa_actual, financiador, genero, presupuesto_asignado, estado, titulo, id_tipo_produccion, id_actores_talentos, id_escenas, id_personal, id_distri_exhi, id_acuerd_econo) VALUES
(10000,'Paola Vargas','Miguel Morales','2025-02-10','6 meses','Postproducción','StudioOne','Comedia',30510.63,'Finalizado','Cielo de Arena 0',20,20,2,3,7,19),
(10001,'Isabela Díaz','Natalia Díaz','2025-06-20','3 meses','Preproducción','ProduccionesLatam','Comedia',481228.39,'Activo','Cielo de Arena 1',16,8,20,7,13,8),
(10002,'Isabela Morales','Valentina Rojas','2025-08-27','3 meses','Postproducción','VisualLab','Documental',258844.19,'Finalizado','Ecos 2',4,16,11,7,12,11),
(10003,'Julia Gómez','Óscar Ramírez','2025-03-16','1 mes','Postproducción','Luz y Sombra','Acción',151120.18,'Activo','Luz en Abril 3',8,13,19,8,16,18),
(10004,'Ricardo Vargas','Natalia Gil','2025-08-24','2 meses','Postproducción','FilmCraft','Comedia',361555.2,'Finalizado','Sombras 4',18,2,17,2,3,2),
(10005,'Juan Herrera','Andrés Ramírez','2025-02-04','2 meses','Preproducción','ProduccionesLatam','Acción',189734.34,'En pausa','Cielo de Arena 5',20,16,16,1,1,18),
(10006,'Isabela Herrera','Juan Pérez','2025-09-29','3 meses','Postproducción','CineCol','Acción',404053.01,'Activo','La Última Toma 6',4,17,5,8,7,20),
(10007,'Fernando Vargas','Camila Vargas','2025-07-23','1 mes','Postproducción','CámaraPro','Acción',284676.08,'En pausa','Sombras 7',10,3,2,3,13,13),
(10008,'Luis Suárez','Natalia Gómez','2025-01-05','2 meses','Preproducción','FrameHouse','Acción',324229.08,'Finalizado','Ritmo Urbano 8',4,17,2,8,7,19),
(10009,'Natalia Vargas','María López','2025-05-24','1 mes','Rodaje','MediaWorks','Drama',480927.25,'En pausa','Sombras 9',13,3,10,6,19,8),
(10010,'Óscar Rojas','Isabela Morales','2025-07-16','2 meses','Preproducción','Luz y Sombra','Documental',31579.73,'Finalizado','Sombras 10',3,11,20,20,20,13),
(10011,'Ricardo Pérez','Diego Alvarez','2025-09-09','2 meses','Postproducción','Luz y Sombra','Acción',218764.73,'En pausa','Ritmo Urbano 11',13,3,20,10,8,3),
(10012,'Carlos Vargas','Andrés Rojas','2025-03-20','6 meses','Postproducción','MediaWorks','Drama',50302.61,'Finalizado','Ecos 12',12,9,4,5,3,6),
(10013,'Julia Alvarez','Isabela Suárez','2025-09-20','6 meses','Preproducción','CineCol','Drama',180187.57,'Activo','Ritmo Urbano 13',20,11,13,1,10,14),
(10014,'Luis López','Isabela Ramírez','2025-10-20','2 meses','Distribución','FilmCraft','Comedia',138114.89,'Finalizado','Ecos 14',5,3,6,14,9,14),
(10015,'Valentina Gil','Carlos Castro','2025-05-09','2 meses','Distribución','PostArte','Comedia',231641.51,'Activo','Luz en Abril 15',1,13,11,20,13,11),
(10016,'Pedro Morales','Julia Molina','2025-03-11','3 meses','Postproducción','PostArte','Comedia',242109.82,'Activo','Ecos 16',11,10,16,19,8,11),
(10017,'Luis Vargas','Luis Castro','2025-02-28','2 meses','Rodaje','Luz y Sombra','Drama',476737.28,'Finalizado','Cielo de Arena 17',7,15,10,3,14,16),
(10018,'Andrés Torres','Paola Vargas','2025-03-20','6 meses','Distribución','StudioOne','Acción',495396.8,'Finalizado','Ritmo Urbano 18',13,18,17,14,18,2),
(10019,'Camila Suárez','Marta López','2025-02-25','2 meses','Postproducción','FilmCraft','Drama',283794.04,'En pausa','Cielo de Arena 19',13,11,14,4,1,4);




	 





  










