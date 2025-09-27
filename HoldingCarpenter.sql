-- Generado por Oracle SQL Developer Data Modeler 24.3.1.347.1153
--   en:        2025-09-27 12:14:21 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE SEQUENCE seq_empresa START WITH 10 INCREMENT BY 5 NOCACHE NOCYCLE;

CREATE TABLE compania (
    id_empresa     NUMBER(10) PRIMARY KEY,
    nombre_empresa VARCHAR2(25) NOT NULL,
    calle          VARCHAR2(50) NOT NULL,
    numeracion     NUMBER(5) NOT NULL,
    renta_promedio NUMBER(10) NOT NULL,
    pct_aumento    NUMBER(4, 3),
    id_comuna      NUMBER(5) NOT NULL,
    id_region      NUMBER(2) NOT NULL
);

ALTER TABLE compania ADD CONSTRAINT compania_pk PRIMARY KEY ( id_empresa );

ALTER TABLE compania ADD CONSTRAINT compania_un_nombre UNIQUE ( nombre_empresa );

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 20, 'Praxia LTDA', 'Las Camelias', 11098, 2157000, 0.185, 399045, 2232495);

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 45, 'CAGLIARI D.', 'ALAMEDA', 206, 1857000, (null), (null), (null));

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 10, 'CCyRojas', 'Amapolas', 506, 1857000, 0.65, 1207050, 2785500);

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 40, 'J.A.HOFFMAN', 'LATINA D.32', 509, 1857000, 0.175, 324975, 1903425);

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 50, 'Rojas HNOS LTDA', 'SUCRE', 106, 957000, 0.155, 148335, 961785);

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 15, 'SenTTy', 'Los Alamos', 3490, 897000, 0.175, 156975, 919435);

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 55, 'FRIENDS P. S.A', 'SUECIA', 506, 857000, 0.165, 141405, 869855);

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 25, 'TIC spa', 'FLORES S.A.', 4357, 857000, (null), (null), (null));

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 30, 'SANTANA LTDA', 'AVDA VIC. MACKENA', 106, 757000, 0.165, 124905, 768355);

INSERT INTO compania (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, renta_aumentada, renta_sim)
VALUES (seq_empresa.NEXTVAL, 35, 'FLORES Y ASOCIADOS', 'PEDRO LATORRE', 557, 589000, 0.165, 97185, 597835);

CREATE SEQUENCE seq_comuna  START WITH 1101 INCREMENT BY 6 NOCACHE NOCYCLE;

CREATE TABLE comuna (
    id_comuna     NUMBER PRIMARY KEY,
    comuna_nombre VARCHAR2(25) NOT NULL,
    id_region     NUMBER(2) NOT NULL
);

ALTER TABLE comuna ADD CONSTRAINT comuna_pk PRIMARY KEY ( id_comuna,
                                                          id_region );
                                                          
CREATE TABLE dominio (
    id_idioma   NUMBER(3) NOT NULL,
    rut_persona NUMBER(8) NOT NULL,
    nivel       VARCHAR2(25) NOT NULL
);

ALTER TABLE dominio ADD CONSTRAINT dominio_pk PRIMARY KEY ( id_idioma,
                                                            rut_persona );

CREATE TABLE estado_civil (
    id_estado_civil       VARCHAR2(2) NOT NULL,
    descripcion_est_civil VARCHAR2(25) NOT NULL
);

ALTER TABLE estado_civil ADD CONSTRAINT estado_civil_pk PRIMARY KEY ( id_estado_civil );

CREATE TABLE genero (
    id_genero          VARCHAR2(3) NOT NULL,
    descripcion_genero VARCHAR2(25) NOT NULL
);

ALTER TABLE genero ADD CONSTRAINT genero_pk PRIMARY KEY ( id_genero );

CREATE TABLE idioma (
    id_idioma     INT IDENTITY(25, 3) PRIMARY KEY,
    nombre_idioma VARCHAR2(30) NOT NULL
);

ALTER TABLE idioma ADD CONSTRAINT idioma_pk PRIMARY KEY ( id_idioma );

CREATE TABLE personal (
    rut_persona        NUMBER(8) NOT NULL,
    dv_persona         CHAR(1) NOT NULL,
    primer_nombre      VARCHAR2(25) NOT NULL,
    segundo_nombre     VARCHAR2(25),
    primer_apellido    VARCHAR2(25) NOT NULL,
    segundo_apellido   VARCHAR2(25) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    fecha_nacimiento   DATE NOT NULL,
    email              VARCHAR2(100),
    calle              VARCHAR2(50) NOT NULL,
    numeracion         NUMBER(5) NOT NULL,
    sueldo             NUMBER(5) NOT NULL,
    id_estado_civil    VARCHAR2(2) NOT NULL,
    id_comuna          NUMBER(5) NOT NULL,
    id_region          NUMBER(2) NOT NULL,
    id_empresa         NUMBER(2) NOT NULL,
    id_genero          VARCHAR2(3) NOT NULL
);

ALTER TABLE personal ADD CONSTRAINT personal_pk PRIMARY KEY ( rut_persona );

ALTER TABLE personal ADD CONSTRAINT personal_mail UNIQUE (email);

ALTER TABLE personal ADD CONSTRAINT chk_dv_persona 
CHECK (dv_persona IN ('0','1','2','3','4','5','6','7','8','9','K'));

ALTER TABLE personal ADD CONSTRAINT sueldo_base CHECK (sueldo >= 450000);

CREATE TABLE region (
    id_region     INT IDENTITY(7, 2) PRIMARY KEY,
    nombre_region VARCHAR2(25) NOT NULL
);

ALTER TABLE region ADD CONSTRAINT region_pk PRIMARY KEY ( id_region );

CREATE TABLE titulacion (
    id_titulo        VARCHAR2(3) NOT NULL,
    rut_persona      NUMBER(8) NOT NULL,
    fecha_titulacion DATE NOT NULL
);

ALTER TABLE titulacion ADD CONSTRAINT titulacion_pk PRIMARY KEY ( id_titulo,
                                                                  rut_persona );

CREATE TABLE titulo (
    id_titulo          VARCHAR2(3) NOT NULL,
    descripcion_titulo VARCHAR2(60) NOT NULL
);

ALTER TABLE titulo ADD CONSTRAINT titulo_pk PRIMARY KEY ( id_titulo );

ALTER TABLE compania
    ADD CONSTRAINT compania_comuna_fk
        FOREIGN KEY ( id_comuna,
                      id_region )
            REFERENCES comuna ( id_comuna,
                                id_region );
                                
ALTER TABLE comuna
    ADD CONSTRAINT comuna_fk_region FOREIGN KEY ( id_region )
        REFERENCES region ( id_region );

ALTER TABLE dominio
    ADD CONSTRAINT dominio_idioma_fk FOREIGN KEY ( id_idioma )
        REFERENCES idioma ( id_idioma );

ALTER TABLE dominio
    ADD CONSTRAINT dominio_personal_fk FOREIGN KEY ( rut_persona )
        REFERENCES personal ( rut_persona );

ALTER TABLE personal
    ADD CONSTRAINT personal_compania_fk FOREIGN KEY ( id_empresa )
        REFERENCES compania ( id_empresa );

ALTER TABLE personal
    ADD CONSTRAINT personal_comuna_fk
        FOREIGN KEY ( id_comuna,
                      id_region )
            REFERENCES comuna ( id_comuna,
                                id_region );

ALTER TABLE personal
    ADD CONSTRAINT personal_estado_civil_fk FOREIGN KEY ( id_estado_civil )
        REFERENCES estado_civil ( id_estado_civil );

ALTER TABLE personal
    ADD CONSTRAINT personal_genero_fk FOREIGN KEY ( id_genero )
        REFERENCES genero ( id_genero );

ALTER TABLE titulacion
    ADD CONSTRAINT titulacion_personal_fk FOREIGN KEY ( rut_persona )
        REFERENCES personal ( rut_persona );

ALTER TABLE titulacion
    ADD CONSTRAINT titulacion_titulo_fk FOREIGN KEY ( id_titulo )
        REFERENCES titulo ( id_titulo );

SELECT 
    nombre_empresa AS nombre_empresa,
    calle || ' ' || numeracion AS direccion_completa,
    renta_promedio AS renta_promedio,
    renta_simulada AS renta_sim
FROM compania
WHERE nombre_empresa LIKE 'Holding Carpenter'
ORDER BY renta_promedio DESC, nombre_empresa ASC;

SELECT
    id_empresa AS id_empresa,
    nombre_empresa AS nombre_empresa,
    renta_promedio AS renta_promedio,
    pct_aumento + 0.15 AS porcentaje_incrementado,
    renta_sim * (1 + 0.15) AS renta_incremento
FROM compania
WHERE nombre_empresa LIKE 'Holding Carpenter'
ORDER BY renta_promedio DESC, nombre_empresa ASC;

-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            10
-- CREATE INDEX                             0
-- ALTER TABLE                             21
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
