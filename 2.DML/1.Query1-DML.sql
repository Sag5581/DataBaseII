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

	