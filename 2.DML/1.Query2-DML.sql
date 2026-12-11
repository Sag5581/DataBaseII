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

--Tabla Tipo Paquete
Select * from Lugar.Tipo_Paquete
Select * from TURISMO_JLLB.Lugar.Tipo_Paquete

INSERT INTO Lugar.Tipo_Paquete
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Lugar.Tipo_Paquete

--Tabla Tipo Habitacion
Select * from Hospedaje.Tipo_Habitacion
Select * from TURISMO_JLLB.Hospedaje.Tipo_Habitacion

INSERT INTO Hospedaje.Tipo_Habitacion
Select
	nombrehabitacion,
	capacidad_persona,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Hospedaje.Tipo_Habitacion

--Tabla Tipo Alojamiento
Select * from Hospedaje.Tipo_Alojamiento
Select * from TURISMO_JLLB.Hospedaje.Tipo_Alojamiento

INSERT INTO Hospedaje.Tipo_Alojamiento
Select
	nombre_tipo,
	descripcion,
	icono_url,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Hospedaje.Tipo_Alojamiento

--Tabla Categoria Proveedor
Select * from Compras.Categoria_Proveedor
Select * from TURISMO_JLLB.Compras.Categoria_Proveedor

INSERT INTO Compras.Categoria_Proveedor
Select
	nomcat_proveedor,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Compras.Categoria_Proveedor

--Tabla Estado Reserva
Select * from Ventas.Estado_Reserva
Select * from TURISMO_JLLB.Ventas.Estado_Reserva

INSERT INTO Ventas.Estado_Reserva
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Ventas.Estado_Reserva


--Tabla Lugar Turistico
Select * from lugar.Lugar_turistico
Select * from TURISMO_JLLB.lugar.Lugar_turistico

delete lugar.Lugar_turistico
dbcc checkident ("lugar.Lugar_turistico", reseed, 0)

INSERT INTO lugar.Lugar_turistico
Select
	nombre,
	descripcion,
	precio_entrada,
	horario_apertura,
	horario_cierre,
	califacion as calificacion,
	estado,
	GETDATE() as fecha_registro
from TURISMO_JLLB.lugar.Lugar_turistico

ALTER TABLE LUGAR.PAQUETE
ADD descripcion varchar(MAX) null

--Tabla Paquete 
Select * from lugar.Paquete
Select * from TURISMO_JLLB.lugar.Paquete

delete lugar.paquete
dbcc checkident ("lugar.paquete", reseed, 0)

INSERT INTO lugar.Paquete
Select
	nombre_paquete,
	idtipopaquete,
	duracion_dias,
	duracion_noches,
	precio_base,
	precio_persona_adicional,
	capacidad_min,
	capacidad_max,
	inc_hospedaje,
	inc_transporte,
	inc_alimentacion,
	inc_alimentacion,
	estado_paquete,
	GETDATE() as fecha_registro,
	descripcion
from TURISMO_JLLB.lugar.Paquete

--Tabla Paquete Lugar
Select * from lugar.Paquete_Lugar
Select * from TURISMO_JLLB.lugar.Paquete_Lugar

INSERT INTO lugar.Paquete_Lugar
Select
	idpaquete,
	idlugarturistico,
	orden_visita,
	tiempo_visita_horas,
	getdate() as fecha_registro
from TURISMO_JLLB.lugar.Paquete_Lugar

--Tabla Direccion Lugar
Select * from lugar.Direccion_LugarTuristico
Select * from TURISMO_JLLB.lugar.Direccion_LugarTuristico

INSERT INTO lugar.Direccion_LugarTuristico
Select
	idlugarturistico,
	iddireccion,
	tipo_direccion,
	Referencia as referencia,
	es_principal,
	GETDATE () as fecha_registro
from TURISMO_JLLB.lugar.Direccion_LugarTuristico


--Tabla RRHH Persona
Select * from RRHH.Persona
Select * from TURISMO_JLLB.RRHH.Persona

delete rrhh.Persona
dbcc checkident ("rrhh.Persona", reseed, 0)

INSERT INTO rrhh.Persona
Select
	tipo_persona,
	nombres,
	apaterno,
	amaterno,
	razon_social,
	nombre_comercial,
	idtipodocumento,
	numero_documento,
	telefono,
	email,
	idnacionalidad,
	estado,
	GETDATE () as fecha_registro
from TURISMO_JLLB.RRHH.Persona

--Tabla Proveedor
SELECT * FROM Compras.Proveedor
SELECT * FROM Turismo_JLLB.Compras.Proveedor

insert into compras.Proveedor
select
	idpersona,
	cod_proveedor,
	fecha_inicio_relacion,
	fecha_fin_relacion,
	sitio_web,
	requiere_contrato,
	estado_proveedor,
	observaciones,
	idcat_proveedor,
	getdate() as fecha_registro
from Turismo_JLLB.Compras.Proveedor

--Tabla Direccion Proveedor 
SELECT * FROM Compras.Direccion_Proveedor
Select  * from Turismo_JLLB.Compras.Direccion_Proveedor

insert into compras.Direccion_Proveedor
select *
from turismo_jllb.Compras.Direccion_Proveedor

--Tabla Hospedaje Alojamiento
Select * from  Hospedaje.Alojamiento
Select * from Turismo_JLLB.Hospedaje.Alojamiento

Insert into Hospedaje.Alojamiento
Select 
	idtipoalojamiento,
	nombre,
	telefono,
	correo,
	Categoria_Estrellas as categoria_estrellas,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Hospedaje.Alojamiento

--Tabla Direccion alojamiento
insert into Hospedaje.Direccion_Alojamiento
select *
from TURISMO_JLLB.Hospedaje.Direccion_Alojamiento

--Tabla Habitacion
SELECT * from Hospedaje.Habitacion
Select * from Turismo_JLLB.Hospedaje.Habitacion

delete Hospedaje.Habitacion
dbcc checkident ("Hospedaje.Habitacion", reseed, 0)

INSERT INTO Hospedaje.Habitacion
select
	idpersona,
	idalojamiento, 
	numero_habitacion,
	idtipohabitacion,
	precio_noche,
	estado,
	descripcion,
	getdate() as fecha_Registro
from Turismo_JLLB.Hospedaje.Habitacion

--Tabla Proveedor Alojamiento
SELECT * from Transporte.Vehiculo
SELECT * from Turismo_JLLB.Transporte.Vehiculo


INSERT INTO Transporte.Vehiculo
select
	idproveedor,
	placa,
	idtipotransporte,
	marca,
	modelo,
	capacidad_pasajeros,
	anio_fabricacion,
	precio_km,
	precio_hora,
	precio_dia,
	estado_vehiculo,
	GETDATE() as fecha_registro
from Turismo_JLLB.Transporte.Vehiculo

--Tabla Paquete_Hospedaje
SELECT * from Lugar.Paquete_Hospedaje
Select * from Turismo_JLLB.Lugar.Paquete_Hospedaje

INSERT INTO Lugar.Paquete_Hospedaje
select
	*
from Turismo_JLLB.Lugar.Paquete_Hospedaje

--Tabla Empleado
Select * from RRHH.Empleado
Select * from Turismo_JLLB.RRHH.Empleado

insert into RRHH.Empleado
select 
	idpersona,
	idcargo,
	cod_empleado,
	fecha_ingreso,
	fecha_cese,
	tipo_contrato,
	estado_laboral,
	fecha_registro,
	jornada_laboral,
	regimen_laboral as regimen_laborla,
	id_supervisor,
	contacto_emergencia,
	telefono_emergencia,
	observaciones
from Turismo_JLLB.RRHH.Empleado





--Tabla Direccion_Empleado
SELECT * from rrhh.Direccion_Empleado
Select * from Turismo_JLLB.RRHH.Direccion_Empleado

INSERT INTO rrhh.Direccion_Empleado
select
	idpersona,
	iddireccion,
	tipo_direccion,
	es_principal,
	estado_direccion,
	GETDATE() as fecha_registro
from Turismo_JLLB.RRHH.Direccion_Empleado

--Tabla cliente
SELECT * from ventas.Cliente
Select * from Turismo_JLLB.Ventas.Cliente

INSERT INTO ventas.Cliente
select
*
from TURISMO_JLLB.Ventas.Cliente

--Tabla Direccion_Cliente
SELECT * from ventas.Direccion_Cliente
Select * from Turismo_JLLB.Ventas.Direccion_Cliente

INSERT INTO ventas.Direccion_Cliente
select
*
from Turismo_JLLB.Ventas.Direccion_Cliente

--Tabla Reserva 

SELECT * from ventas.Reserva
Select * from Turismo_JLLB.Ventas.Reserva
SELECT idhabitacion FROM Hospedaje.Habitacion;

delete ventas.Reserva
dbcc checkident ("ventas.Reserva", reseed, 0)

INSERT INTO ventas.Reserva
select
	codigo_reserva,
	idcliente,
	idpaquete,
	idempleado,
	idalojamiento,
	idhabitacion,
	fecha_reserva,
	fecha_inicio,
	fecha_termini as fecha_termino,
	numero_persona,
	precio_total,
	idestadoreserva,
	observaciones,
	GETDATE() as fecha_registro
from Turismo_JLLB.Ventas.Reserva

--Tabla Pago
SELECT * from ventas.Pago
SELECT * from Turismo_JLLB.Ventas.Pago

INSERT INTO ventas.Pago
select
	idreserva,
	idmediopago,
	monto,
	fecha_pago,
	num_operacion,
	comprobante,
	estado_pago,
	GETDATE() as fecha_registro
from Turismo_JLLB.Ventas.Pago


--Tabla Reserva_Transporte
SELECT * from Transporte.Reserva_Transporte
Select * from Turismo_JLLB.Transporte.Reserva_Transporte

INSERT INTO Transporte.Reserva_Transporte
select
*
from Turismo_JLLB.Transporte.Reserva_Transporte

--Tabla Reserva Habitacion
SELECT * from Hospedaje.Reserva_Habitacion
Select * from Turismo_JLLB.Hospedaje.Reserva_Habitacion

INSERT INTO Hospedaje.Reserva_Habitacion
select
	idreserva,
	idhabitacion,
	fecha_checkin,
	fecha_checkout,
	precio_noche,
	getdate() as fecha_registro
from Turismo_JLLB.Hospedaje.Reserva_Habitacion