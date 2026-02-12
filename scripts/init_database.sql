-- Create a DB "DataWarehouse"--
use master;
go

--Drop and create new DB if exists--
if exists(select 1 from sys.databases where name= 'DataWarehouse')
Begin
   Alter database Datawarehouse set single_user with rollback immediate;
   Drop database DataWarehouse;
End;
go

create database DataWarehouse;
go
use DataWarehouse;
go

Create Schema bronze;
GO
Create Schema silver;
GO
Create Schema gold;
GO
