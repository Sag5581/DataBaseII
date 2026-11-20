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
