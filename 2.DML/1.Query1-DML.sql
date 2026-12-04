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
