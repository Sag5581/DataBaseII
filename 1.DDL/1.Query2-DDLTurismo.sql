/*
Base Datos para sector turismo 
------------------------------
Incluye  Reserva, Clientes, Empleados, Transporte, Hospedaje
Lugares Turisticos, Proveedores, etc 
*/

--USAR BASE MODELO
use master; 
go

--Validar existencia
IF DB_ID ('Turismo_JSVT') is not null
begin
	DROP DATABASE Turismo_JSVT;
	print 'Base de datos Turismo_JSVT Eliminada';
end 
go

--Crear la base de datos 
CREATE DATABASE Turismo_JSVT;
print 'Se ha creado la base de datos Turismo_JSVT';
GO

--usar la base de datos creado
use Turismo_JSVT;
print 'Usando Turismo_JSVT'
go

--Crear esquema 
if SCHEMA_ID(N'RRHH') is null
begin
	EXEC (N'Create Schema RRHH Authorization dbo;');
	print 'Esquema RRHH Creado';
end
else 
begin
	print 'Esquema RRHH existe';
end;
go

--Crear esquema 
if SCHEMA_ID(N'Compras') is null
begin
	EXEC (N'Create Schema Compras Authorization dbo;');
	print 'Esquema Compras Creado';
end
else 
begin
	print 'Esquema Compras existe';
end;
go

--Crear esquema 
if SCHEMA_ID(N'Ventas') is null
begin
	EXEC (N'Create Schema Ventas Authorization dbo;');
	print 'Esquema Ventas Creado';
end
else 
begin
	print 'Esquema Ventas existe';
end;
go

--Crear esquema 
if SCHEMA_ID(N'UNC') is null
begin
	EXEC (N'Create Schema UNC Authorization dbo;');
	print 'Esquema UNC Creado';
end
else 
begin
	print 'Esquema UNC existe';
end;
go

--Crear esquema 
if SCHEMA_ID(N'JSVT') is null
begin
	EXEC (N'Create Schema JSVT Authorization dbo;');
	print 'Esquema JSVT Creado';
end
else 
begin
	print 'Esquema JSVT existe';
end;
go

/*
Creacion de Tablas
-- Validar Existencia 
-- Crear la Tabla
*/

-- Crear la Tabla Pais
IF OBJECT_ID('jsvt.Pais', 'U') is not null
begin
	Drop Table jsvt.Pais;
	print 'La Tabla jsvt.Pais Eliminada';
end
go

CREATE TABLE jsvt.Pais  (
	--primera forma poner PK
	idpais int primary key identity(1,1),
	nombrepais varchar(40) not null, 
	codigoiso varchar(3) not null, --PER, ARG, CHL, COL
	constraint UQ_nombrepais 
	UNIQUE (nombrepais),
	constraint UQ_codigoiso
	UNIQUE (codigoiso)	
);
print 'La table jsvt.Pais creada';
go

-- Crear la Tabla Nacionalidad
IF OBJECT_ID('jsvt.Nacionalidad', 'U') is not null
begin
	Drop Table jsvt.Nacionalidad;
	print 'La Tabla jsvt.Nacionalidad Eliminada';
end
go

CREATE TABLE jsvt.Nacionalidad (
	id_nacionalidad int identity(1,1),
	nom_nacionalidad varchar(80) not null,
	idpais int not null,
	constraint PK_nacionalidad 
	primary key (id_nacionalidad),
	constraint UQ_nacionalidad
	UNIQUE (nom_nacionalidad),
	constraint FK_pais_nacionalidad
	foreign key (idpais) References jsvt.pais (idpais)
);
print 'Tabla Nacionalidad Creada';
go

--Crear tabla region (Departamento)
IF OBJECT_ID('jsvt.Region', 'U') is not null
begin
	Drop Table jsvt.Region;
	print 'La Tabla jsvt.Region Eliminada';
end
go

CREATE TABLE jsvt.Region (
	idregion int identity (1,1),
	nomregion varchar (80) not null,
	codigoubigeo varchar(3) not null, --CAJ, LIM, CUS
	idpais int not null,
	constraint PK_region primary key (idregion),
	constraint UQ_nomregion UNIQUE (nomregion),
	constraint FK_region_pais 
	foreign key (idpais) References jsvt.pais (idpais)
);
print 'Tabla Region Creada';
go


--Crear tabla subregion (Departamento)
IF OBJECT_ID('jsvt.SubRegion', 'U') is not null
begin
	Drop Table jsvt.SubRegion;
	print 'La Tabla jsvt.SubRegion Eliminada';
end
go

CREATE TABLE jsvt.SubRegion (
	idsubregion int identity(1,1),
	nomsubregion nvarchar(100) not null, 
	codigo_ubigeo varchar (4) not null,
	idregion int not null,
	constraint PK_subregion primary key (idsubregion),
	constraint FK_subregion_region
	foreign key (idregion) 
	references jsvt.region (idregion)
);
print 'Tabla SubRegion Creada';
go

--Crear tabla ciudad o distrito
IF OBJECT_ID('jsvt.ciudad', 'U') is not null
begin
	Drop Table jsvt.ciudad;
	print 'La Tabla jsvt.ciudad Eliminada';
end
go

CREATE TABLE jsvt.Ciudad (
	idciudad int identity (1,1), 
	nomciudad varchar(80) not null,
	codigo_ubigeo varchar(6),
	idsubregion int not null,
	constraint PK_ciudad primary key (idciudad),
	constraint FK_ciudad_subregion
	foreign key (idsubregion)
	References jsvt.Subregion (idsubregion)
);
print 'Tabla Ciudad creada';
go

--Crear tabla TipoDocumento
IF OBJECT_ID('RRHH.TipoDocumento', 'U') is not null
begin
	Drop Table RRHH.TipoDocumento;
	print 'La Tabla RRHH.TipoDocumento Eliminada';
end
go

CREATE TABLE RRHH.TipoDocumento (
	idtipodocumento int identity(1,1),
	nombredoc varchar (50) not null,
	abreviatura char(10) not null, 
	constraint PK_tipodocumento 
	primary key (idtipodocumento),
	constraint uq_NOMBREDOC unique (nombredoc),
	constraint UQ_abreviatura unique (abreviatura)
);
print 'Tabla TipoDocumento Creado';
go

--Crear tabla Persona
IF OBJECT_ID('RRHH.Persona', 'U') is not null
begin
	Drop Table RRHH.Persona;
	print 'La Tabla RRHH.Persona Eliminada';
end
go

CREATE TABLE RRHH.Persona (
	idpersona int identity (1,1),
	tipo_persona char(1) not null, --N: Natural, J: Juridica
	constraint CHK_tipo_persona 
	CHECK (tipo_persona in ('N', 'J')),
	nombres varchar (100),
	apaterno varchar (100),
	amaterno varchar (100),

	razon_social varchar (200) not null,
	nombre_comercial varchar (200),

	idtipodocumento int not null,
	numero_documento varchar (20) not null,
	telefono varchar (20)
	constraint CHK_numero_telefono
	CHECK (LEN(Ltrim(Rtrim(telefono))) between 12 and 20
	and telefono not like '%[^0-9+()]%'), --+51987654321, (+51) 987654321, (01) 654321
	email varchar (150),
	idnacionalidad int not null, 
	estado varchar (20) default 'activo', 
	constraint CHK_estado 
	CHECK (estado in ('activo', 'inactivo')),

	constraint PK_persona primary key (idpersona),
	constraint UQ_persona_documento
	UNIQUE (idtipodocumento, numero_documento),

	constraint FK_persona_tipodocumento
	foreign key (idtipodocumento)
	References RRHH.TipoDocumento (idtipodocumento),
	constraint FK_persona_nacionalidad 
	foreign key (idnacionalidad)
	References jsvt.Nacionalidad (id_nacionalidad)
);
print 'Tabla Persona Creada';
go

--Crear tabla Cargo (Departamento)
IF OBJECT_ID('RRHH.Cargo', 'U') is not null
begin
	Drop Table RRHH.Cargo;
	print 'La Tabla RRHH.Cargo Eliminada';
end
go

CREATE TABLE RRHH.Cargo (
	idcargo int identity(1,1),
	nomcargo varchar(50) not null,
	descripcion varchar (max),
	salario_base decimal(10,2) not null,
	constraint PK_cargo Primary key (idcargo)

 );
print 'Tabla Cargo Creada';
go