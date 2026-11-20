/*
Base Datós para sector turismo 
------------------------------
Incluye  Reserva, Clientes, Empleados, Transporte, Hospedaje
Lugares Turisticos, Proveedores, etc 
*/

--USAR BASE MODELO
use master; 
go

--Validar existencia
IF DB_ID ('Turismo_JSVT') is null
begin
DROP DATABASE Turismo_JSVT;
print 'Base de datos Turismo_JSVT Eliminada';
end 
go

--Crear la base de datos 
CREATE DATABASE Turismo_JSVT;
print 'Se ha creado la base de datos Turismo_JSVT';
GO

--Crear esquema 
if SCHEMA_ID(N'RRHH') is null
exec (N'Create Schema RRHH Autorization dbo;');
go
print 'Se ha creado el esquema RRHH';
go

--Crear esquema 
if SCHEMA_ID(N'Compras') is null
exec (N'Create Schema Compras Autorization dbo;');
go
print 'Se ha creado el esquema Compras';
go

--Crear esquema 
if SCHEMA_ID(N'Ventas') is null
exec (N'Create Schema Ventas Autorization dbo;');
go
print 'Se ha creado el esquema Ventas';
go

--Crear esquema 
if SCHEMA_ID(N'unc') is null
exec (N'Create Schema unc Autorization dbo;');
go
print 'Se ha creado el esquema unc';
go

--Crear esquema 
if SCHEMA_ID(N'JSVT') is null
exec (N'Create Schema JSVT Autorization dbo;');
go
print 'Se ha creado el esquema JSVT';
go

