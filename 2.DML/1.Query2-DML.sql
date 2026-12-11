/*
	LENGUAJE DE MANIPULACION DE DATOS (DML)
*/

	USE Turismo_JSVT;
	GO

	--Insertar Datos Tabla JSVT.PAIS
	Select * from jsvt.Pais
	INSERT INTO JSVT.Pais
	Select
		nombrepais,
		codigoiso,
		GETDATE()
	from TURISMO_JLLB.JLLB.pais

	--Cargar Datos Tabla Nacionalidad
	Select * from jsvt.Nacionalidad
	select * from TURISMO_JLLB.JLLB.Nacionalidad

	INSERT INTO JSVT.Nacionalidad
	select 
		nomnacionalidad as nom_nacionalidad, --tabla de origen (as) tabla de destino
		idpais,
		GETDATE() as Fecha_registro
	from TURISMO_JLLB.JLLB.Nacionalidad

	--Cargar Datos Tabla Region
	Select * from jsvt.Region
	select * from TURISMO_JLLB.JLLB.Region

	INSERT INTO JSVT.Region
	Select 
		nomregion,
		codigoubigeo,
		idpais,
		Fecha_registro
	from TURISMO_JLLB.JLLB.region

	--Cargar Datos Tabla Subregion (Provincias)
	Select * from jsvt.Subregion
	select * from TURISMO_JLLB.JLLB.subregion

	INSERT INTO JSVT.Subregion
	Select 
		nomsubregion,
		codigo_ubigeo,
		idregion,
		GETDATE() as Fecha_registro
	from TURISMO_JLLB.JLLB.subregion

	--Cargar Datos Tabla Ciudad (Distritos)
	Select * from jsvt.ciudad
	select * from TURISMO_JLLB.JLLB.ciudad

	INSERT INTO JSVT.ciudad
	Select 
		nomciudad,
		codigo_ubigeo,
		idsubregion,
		GETDATE() as Fecha_registro
	from TURISMO_JLLB.JLLB.ciudad

	--Cargar Datos Tabla Direccion
	DELETE jsvt.Direccion
	dbcc CHECKIDENT ('JSVT.Direccion', reseed, 0)
	ALTER TABLE jsvt.direccion
	ALTER COLUMN altitud DECIMAL(10,2) NULL;

	ALTER TABLE jsvt.direccion
	ALTER COLUMN longitud DECIMAL(11,8) NULL;

	Select * from jsvt.Direccion
	select * from TURISMO_JLLB.JLLB.direccion

	INSERT INTO jsvt.direccion
	SELECT
    id_ciudad,
    -- Extraer tipo de vía
    LEFT(calle, CHARINDEX(' ', calle) - 1) AS tipo_calle,
    -- Extraer nombre de la calle
    LTRIM(
        SUBSTRING(
		calle,
		CHARINDEX(' ', calle) + 1,
        LEN(calle)
    )) AS calle,
    numero,
	    GETDATE() as fecha_registro,
    referencia,
    codigo_postal,
    latitud,
    longitud,
    altitud
FROM TURISMOPERU_JLLB.jllb.DIRECCION

where id_direccion != 66;

	--Tabla Cargo RRHH
Select * from RRHH.Cargo
Select * from TURISMO_JLLB.RRHH.cargo

INSERT INTO RRHH.Cargo
Select
	nomcargo,
	descripcion,
	salario_base,
	GETDATE() as fecha_registro
from TURISMO_JLLB.RRHH.cargo


--Tabla Tipo Documento
Select * from RRHH.TipoDocumento
Select * from TURISMO_JLLB.RRHH.TipoDocumento

INSERT INTO RRHH.TipoDocumento
Select
	nombredoc,
	abreviatura,
	GETDATE() as fecha_registro
from TURISMO_JLLB.RRHH.TipoDocumento


--Tabla Tipo Transporte
Select * from Transporte.Tipo_Transporte
Select * from TURISMO_JLLB.Transporte.Tipo_Transporte

INSERT INTO Transporte.Tipo_Transporte
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Transporte.Tipo_Transporte

--Tabla Medio_Pago
Select * from Ventas.Medio_Pago
Select * from TURISMO_JLLB.Ventas.Medio_Pago

delete Ventas.Medio_Pago
dbcc checkident("Ventas.Medio_Pago", reseed, 0)

INSERT INTO Ventas.Medio_Pago Values
('Efectivo Soles','Efectivo',0.00,'Activo','2026-12-07 19:28:19.470'),
('Efectivo Dólares','Efectivo',0.00,'Activo','2026-12-07 19:28:19.470'),
('Visa','Tarjeta',3.50,'Activo','2026-12-07 19:28:19.470'),
('Mastercard','Tarjeta',3.50,'Activo','2026-12-07 19:28:19.470'),
('American Express','Tarjeta',4.00,'Activo','2026-12-07 19:28:19.470'),
('Transferencia Bancaria','Transferencia',1.50,'Activo','2026-12-07 19:28:19.470'),
('Yape','Billetera Digital',1.00,'Activo','2026-12-07 19:28:19.470'),
('Plin','Billetera Digital',1.00,'Activo','2026-12-07 19:28:19.470'),
('PayPal','Billetera Digital',4.50,'Activo','2026-12-07 19:28:19.470'),
('Western Union','Transferencia',5.00,'Activo','2026-12-07 19:28:19.470'),
('MoneyGram','Transferencia',5.50,'Activo','2026-12-07 19:28:19.470'),
('Bitcoin','Billetera Digital',2.00,'Activo','2026-12-07 19:28:19.470'),
('Tarjeta de Débito','Tarjeta',2.50,'Activo','2026-12-07 19:28:19.470'),
('Cheque','Transferencia',2.00,'Activo','2026-12-07 19:28:19.470'),
('Depósito Bancario','Transferencia',1.00,'Activo','2026-12-07 19:28:19.470');
