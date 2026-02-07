CREATE TABLE BOLETA 
    ( 
     nro_boleta           NUMBER (10)  NOT NULL , 
     fecha_boleta         DATE  NOT NULL , 
     monto_total          NUMBER (14)  NOT NULL , 
     CLIENTE_id_cliente   NUMBER (10)  NOT NULL , 
     SUCURSAL_id_sucursal NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE BOLETA 
    ADD 
    CHECK (value >= 0) 
;

ALTER TABLE BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE BOLETA 
    ADD CONSTRAINT BOLETA_PK PRIMARY KEY ( nro_boleta ) ;

CREATE TABLE CATEGORIA 
    ( 
     id_categoria     NUMBER (6)  NOT NULL , 
     nombre_categoria VARCHAR2 (80)  NOT NULL 
    ) 
;

ALTER TABLE CATEGORIA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE CATEGORIA 
    ADD CONSTRAINT CATEGORIA_PK PRIMARY KEY ( id_categoria ) ;

ALTER TABLE CATEGORIA 
    ADD CONSTRAINT CATEGORIA_nombre_categoria_UN UNIQUE ( nombre_categoria ) ;

CREATE TABLE CLIENTE 
    ( 
     id_cliente     NUMBER (10)  NOT NULL , 
     nombre_cliente VARCHAR2 (120)  NOT NULL 
    ) 
;

ALTER TABLE CLIENTE 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE CLIENTE 
    ADD CONSTRAINT CLIENTE_PK PRIMARY KEY ( id_cliente ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna     NUMBER (5)  NOT NULL , 
     nombre_comuna VARCHAR2 (80)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_nombre_comuna_UN UNIQUE ( nombre_comuna ) ;

CREATE TABLE DETALLE_BOLETA 
    ( 
     nro_linea                                NUMBER (4)  NOT NULL , 
     cantidad                                 NUMBER (6)  NOT NULL , 
     precio_unitario_venta                    NUMBER (12)  NOT NULL , 
     BOLETA_nro_boleta                        NUMBER (10)  NOT NULL , 
--  ERROR: Column name length exceeds maximum allowed length(30) 
     INVENTARIO_SUCURSAL_SUCURSAL_id_sucursal NUMBER (6)  NOT NULL , 
--  ERROR: Column name length exceeds maximum allowed length(30) 
     INVENTARIO_SUCURSAL_PRODUCTO_id_producto NUMBER (8)  NOT NULL , 
--  ERROR: Column name length exceeds maximum allowed length(30) 
     INVENTARIO_SUCURSAL_PRODUCTO_id_modelo   NUMBER (6)  NOT NULL , 
--  ERROR: Column name length exceeds maximum allowed length(30) 
     INVENTARIO_SUCURSAL_PRODUCTO_id_marca    NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD CONSTRAINT DETALLE_BOLETA_PK PRIMARY KEY ( nro_linea, BOLETA_nro_boleta, INVENTARIO_SUCURSAL_SUCURSAL_id_sucursal, INVENTARIO_SUCURSAL_PRODUCTO_id_producto, INVENTARIO_SUCURSAL_PRODUCTO_id_modelo, INVENTARIO_SUCURSAL_PRODUCTO_id_marca ) ;

CREATE TABLE INVENTARIO_SUCURSAL 
    ( 
     stock_bodega                   NUMBER (5)  NOT NULL , 
     precio_unitario                NUMBER (12)  NOT NULL , 
     SUCURSAL_id_sucursal           NUMBER (6)  NOT NULL , 
     PRODUCTO_id_producto           NUMBER (8)  NOT NULL , 
     PRODUCTO_MODELO_id_modelo      NUMBER (6)  NOT NULL , 
     PRODUCTO_MODELO_MARCA_id_marca NUMBER (6)  NOT NULL , 
     stock_actual                   NUMBER (5) , 
     stock_minimo                   NUMBER (5) , 
     ubicacion_bodega               UNKNOWN 
--  ERROR: Datatype UNKNOWN is not allowed 
                    
    ) 
;

ALTER TABLE INVENTARIO_SUCURSAL 
    ADD 
    CHECK (value BETWEEN 0 AND 3000) 
;

ALTER TABLE INVENTARIO_SUCURSAL 
    ADD 
    CHECK (value 2000 AND 5000000) 
;

ALTER TABLE INVENTARIO_SUCURSAL 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE INVENTARIO_SUCURSAL 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE INVENTARIO_SUCURSAL 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE INVENTARIO_SUCURSAL 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE INVENTARIO_SUCURSAL 
    ADD CONSTRAINT INVENTARIO_SUCURSAL_PK PRIMARY KEY ( SUCURSAL_id_sucursal, PRODUCTO_id_producto, PRODUCTO_MODELO_id_modelo, PRODUCTO_MODELO_MARCA_id_marca ) ;

CREATE TABLE MARCA 
    ( 
     id_marca     NUMBER (6)  NOT NULL , 
     nombre_marca VARCHAR2 (80)  NOT NULL 
    ) 
;

ALTER TABLE MARCA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE MARCA 
    ADD CONSTRAINT MARCA_PK PRIMARY KEY ( id_marca ) ;

ALTER TABLE MARCA 
    ADD CONSTRAINT MARCA_nombre_marca_UN UNIQUE ( nombre_marca ) ;

CREATE TABLE MODELO 
    ( 
     id_modelo      NUMBER (6)  NOT NULL , 
     nombre_modelo  VARCHAR2 (80)  NOT NULL , 
     MARCA_id_marca NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE MODELO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE MODELO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE MODELO 
    ADD CONSTRAINT MODELO_PK PRIMARY KEY ( id_modelo, MARCA_id_marca ) ;

CREATE TABLE PRODUCTO 
    ( 
     id_producto            NUMBER (8)  NOT NULL , 
     descripcion            VARCHAR2 (200)  NOT NULL , 
     fecha_vencimiento      DATE , 
     CATEGORIA_id_categoria NUMBER (6)  NOT NULL , 
     MODELO_id_modelo       NUMBER (6)  NOT NULL , 
     MODELO_MARCA_id_marca  NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE PRODUCTO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PRODUCTO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PRODUCTO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PRODUCTO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_PK PRIMARY KEY ( id_producto, MODELO_id_modelo, MODELO_MARCA_id_marca ) ;

CREATE TABLE PROVEEDOR 
    ( 
     id_proveedor   NUMBER (10)  NOT NULL , 
     tipo_proveedor CHAR (1)  NOT NULL 
    ) 
;

ALTER TABLE PROVEEDOR 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PROVEEDOR 
    ADD CONSTRAINT CH_INH_PROVEEDOR 
    CHECK (tipo_proveedor IN ('PROVEEDOR_EMPRESA', 'PROVEEDOR_PERSONA')) 
;

ALTER TABLE PROVEEDOR 
    ADD CONSTRAINT PROVEEDOR_PK PRIMARY KEY ( id_proveedor ) ;

CREATE TABLE PROVEEDOR_EMPRESA 
    ( 
     id_proveedor NUMBER (10)  NOT NULL , 
     razon_social VARCHAR2 (120)  NOT NULL , 
     sitio_web    VARCHAR2 (200) 
    ) 
;

ALTER TABLE PROVEEDOR_EMPRESA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PROVEEDOR_EMPRESA 
    ADD CONSTRAINT PROVEEDOR_EMPRESA_PK PRIMARY KEY ( id_proveedor ) ;

ALTER TABLE PROVEEDOR_EMPRESA 
    ADD CONSTRAINT PROVEEDOR_EMPRESA_sitio_web_UN UNIQUE ( sitio_web ) ;

CREATE TABLE PROVEEDOR_PERSONA 
    ( 
     id_proveedor NUMBER (10)  NOT NULL , 
     nombres      VARCHAR2 (120)  NOT NULL , 
     apellidos    VARCHAR2 (80)  NOT NULL 
    ) 
;

ALTER TABLE PROVEEDOR_PERSONA 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PROVEEDOR_PERSONA 
    ADD CONSTRAINT PROVEEDOR_PERSONA_PK PRIMARY KEY ( id_proveedor ) ;

CREATE TABLE PROVEEDOR_PRODUCTO 
    ( 
     PROVEEDOR_id_proveedor         NUMBER (10)  NOT NULL , 
     PRODUCTO_id_producto           NUMBER (8)  NOT NULL , 
     PRODUCTO_MODELO_id_modelo      NUMBER (6)  NOT NULL , 
     PRODUCTO_MODELO_MARCA_id_marca NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE PROVEEDOR_PRODUCTO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PROVEEDOR_PRODUCTO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PROVEEDOR_PRODUCTO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PROVEEDOR_PRODUCTO 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE PROVEEDOR_PRODUCTO 
    ADD CONSTRAINT PROVEEDOR_PRODUCTO_PK PRIMARY KEY ( PROVEEDOR_id_proveedor, PRODUCTO_id_producto, PRODUCTO_MODELO_id_modelo, PRODUCTO_MODELO_MARCA_id_marca ) ;

CREATE TABLE SUCURSAL 
    ( 
     id_sucursal      NUMBER (6)  NOT NULL , 
     direccion        VARCHAR2 (150)  NOT NULL , 
     COMUNA_id_comuna NUMBER (5)  NOT NULL 
    ) 
;

ALTER TABLE SUCURSAL 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE SUCURSAL 
    ADD 
    CHECK (value >= 1) 
;

ALTER TABLE SUCURSAL 
    ADD CONSTRAINT SUCURSAL_PK PRIMARY KEY ( id_sucursal ) ;

ALTER TABLE BOLETA 
    ADD CONSTRAINT BOLETA_CLIENTE_FK FOREIGN KEY 
    ( 
     CLIENTE_id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_cliente
    ) 
;

ALTER TABLE BOLETA 
    ADD CONSTRAINT BOLETA_SUCURSAL_FK FOREIGN KEY 
    ( 
     SUCURSAL_id_sucursal
    ) 
    REFERENCES SUCURSAL 
    ( 
     id_sucursal
    ) 
;

ALTER TABLE DETALLE_BOLETA 
    ADD CONSTRAINT DETALLE_BOLETA_BOLETA_FK FOREIGN KEY 
    ( 
     BOLETA_nro_boleta
    ) 
    REFERENCES BOLETA 
    ( 
     nro_boleta
    ) 
;

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE DETALLE_BOLETA 
    ADD CONSTRAINT DETALLE_BOLETA_INVENTARIO_SUCURSAL_FK FOREIGN KEY 
    ( 
     INVENTARIO_SUCURSAL_SUCURSAL_id_sucursal,
     INVENTARIO_SUCURSAL_PRODUCTO_id_producto,
     INVENTARIO_SUCURSAL_PRODUCTO_id_modelo,
     INVENTARIO_SUCURSAL_PRODUCTO_id_marca
    ) 
    REFERENCES INVENTARIO_SUCURSAL 
    ( 
     SUCURSAL_id_sucursal,
     PRODUCTO_id_producto,
     PRODUCTO_MODELO_id_modelo,
     PRODUCTO_MODELO_MARCA_id_marca
    ) 
;

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE INVENTARIO_SUCURSAL 
    ADD CONSTRAINT INVENTARIO_SUCURSAL_PRODUCTO_FK FOREIGN KEY 
    ( 
     PRODUCTO_id_producto,
     PRODUCTO_MODELO_id_modelo,
     PRODUCTO_MODELO_MARCA_id_marca
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto,
     MODELO_id_modelo,
     MODELO_MARCA_id_marca
    ) 
;

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE INVENTARIO_SUCURSAL 
    ADD CONSTRAINT INVENTARIO_SUCURSAL_SUCURSAL_FK FOREIGN KEY 
    ( 
     SUCURSAL_id_sucursal
    ) 
    REFERENCES SUCURSAL 
    ( 
     id_sucursal
    ) 
;

ALTER TABLE MODELO 
    ADD CONSTRAINT MODELO_MARCA_FK FOREIGN KEY 
    ( 
     MARCA_id_marca
    ) 
    REFERENCES MARCA 
    ( 
     id_marca
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_CATEGORIA_FK FOREIGN KEY 
    ( 
     CATEGORIA_id_categoria
    ) 
    REFERENCES CATEGORIA 
    ( 
     id_categoria
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_MODELO_FK FOREIGN KEY 
    ( 
     MODELO_id_modelo,
     MODELO_MARCA_id_marca
    ) 
    REFERENCES MODELO 
    ( 
     id_modelo,
     MARCA_id_marca
    ) 
;

ALTER TABLE PROVEEDOR_EMPRESA 
    ADD CONSTRAINT PROVEEDOR_EMPRESA_PROVEEDOR_FK FOREIGN KEY 
    ( 
     id_proveedor
    ) 
    REFERENCES PROVEEDOR 
    ( 
     id_proveedor
    ) 
;

ALTER TABLE PROVEEDOR_PERSONA 
    ADD CONSTRAINT PROVEEDOR_PERSONA_PROVEEDOR_FK FOREIGN KEY 
    ( 
     id_proveedor
    ) 
    REFERENCES PROVEEDOR 
    ( 
     id_proveedor
    ) 
;

ALTER TABLE PROVEEDOR_PRODUCTO 
    ADD CONSTRAINT PROVEEDOR_PRODUCTO_PRODUCTO_FK FOREIGN KEY 
    ( 
     PRODUCTO_id_producto,
     PRODUCTO_MODELO_id_modelo,
     PRODUCTO_MODELO_MARCA_id_marca
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto,
     MODELO_id_modelo,
     MODELO_MARCA_id_marca
    ) 
;

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE PROVEEDOR_PRODUCTO 
    ADD CONSTRAINT PROVEEDOR_PRODUCTO_PROVEEDOR_FK FOREIGN KEY 
    ( 
     PROVEEDOR_id_proveedor
    ) 
    REFERENCES PROVEEDOR 
    ( 
     id_proveedor
    ) 
;

ALTER TABLE SUCURSAL 
    ADD CONSTRAINT SUCURSAL_COMUNA_FK FOREIGN KEY 
    ( 
     COMUNA_id_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;

CREATE OR REPLACE TRIGGER ARC_FKArc_1_PROVEEDOR_PERSONA 
BEFORE INSERT OR UPDATE OF id_proveedor 
ON PROVEEDOR_PERSONA 
FOR EACH ROW 
DECLARE 
    d CHAR (1); 
BEGIN 
    SELECT A.tipo_proveedor INTO d 
    FROM PROVEEDOR A 
    WHERE A.id_proveedor = :new.id_proveedor; 
    IF (d IS NULL OR d <> 'PROVEEDOR_PERSONA') THEN 
        raise_application_error(-20223,'FK PROVEEDOR_PERSONA_PROVEEDOR_FK in Table PROVEEDOR_PERSONA violates Arc constraint on Table PROVEEDOR - discriminator column tipo_proveedor doesn''t have value ''PROVEEDOR_PERSONA'''); 
    END IF; 
    EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        NULL; 
    WHEN OTHERS THEN 
        RAISE; 
END; 
/

CREATE OR REPLACE TRIGGER ARC_FKArc_1_PROVEEDOR_EMPRESA 
BEFORE INSERT OR UPDATE OF id_proveedor 
ON PROVEEDOR_EMPRESA 
FOR EACH ROW 
DECLARE 
    d CHAR (1); 
BEGIN 
    SELECT A.tipo_proveedor INTO d 
    FROM PROVEEDOR A 
    WHERE A.id_proveedor = :new.id_proveedor; 
    IF (d IS NULL OR d <> 'PROVEEDOR_EMPRESA') THEN 
        raise_application_error(-20223,'FK PROVEEDOR_EMPRESA_PROVEEDOR_FK in Table PROVEEDOR_EMPRESA violates Arc constraint on Table PROVEEDOR - discriminator column tipo_proveedor doesn''t have value ''PROVEEDOR_EMPRESA'''); 
    END IF; 
    EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        NULL; 
    WHEN OTHERS THEN 
        RAISE; 
END; 
/



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            14
-- CREATE INDEX                             0
-- ALTER TABLE                             69
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           2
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
-- ERRORS                                   9
-- WARNINGS                                 0
