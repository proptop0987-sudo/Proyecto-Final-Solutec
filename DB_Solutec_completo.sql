/* =====================================================================
   DB_Solutec - L & M Solutec (proyecto académico; datos ficticios)
   Script completo: base de datos, tablas, valores por defecto, claves
   foráneas, restricciones CHECK, vistas, procedimientos almacenados y datos.
   Motor: SQL Server 2022 o superior.
   Es re-ejecutable: elimina y vuelve a crear los objetos, pero NO elimina
   la base de datos. Al final incluye consultas de verificación.
   Se omitieron del script original los logins, el rol sysadmin, las rutas
   de archivos y los permisos propios del equipo donde se generó.
   ===================================================================== */
USE [master]
GO
IF DB_ID(N'DB_Solutec') IS NULL
    CREATE DATABASE [DB_Solutec]
GO
USE [DB_Solutec]
GO
/****** Objeto: StoredProcedure [dbo].[SP_RegistrarPagoTransaccional] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP PROCEDURE IF EXISTS [dbo].[SP_RegistrarPagoTransaccional]
GO
/****** Objeto: StoredProcedure [dbo].[SP_ConsultarPersonalProyecto] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP PROCEDURE IF EXISTS [dbo].[SP_ConsultarPersonalProyecto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Servicio]') AND type in (N'U'))
ALTER TABLE [dbo].[Servicio] DROP CONSTRAINT IF EXISTS [CH_Servicio_Costo]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ProyectoMaterial]') AND type in (N'U'))
ALTER TABLE [dbo].[ProyectoMaterial] DROP CONSTRAINT IF EXISTS [CH_ProyectoMat_Cant]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Proyecto]') AND type in (N'U'))
ALTER TABLE [dbo].[Proyecto] DROP CONSTRAINT IF EXISTS [CH_Proyecto_Presupuesto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Proyecto]') AND type in (N'U'))
ALTER TABLE [dbo].[Proyecto] DROP CONSTRAINT IF EXISTS [CH_Proyecto_Fechas]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Pago]') AND type in (N'U'))
ALTER TABLE [dbo].[Pago] DROP CONSTRAINT IF EXISTS [CH_Pago_Monto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Material]') AND type in (N'U'))
ALTER TABLE [dbo].[Material] DROP CONSTRAINT IF EXISTS [CH_Material_Stock]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Material]') AND type in (N'U'))
ALTER TABLE [dbo].[Material] DROP CONSTRAINT IF EXISTS [CH_Material_Precio]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Factura]') AND type in (N'U'))
ALTER TABLE [dbo].[Factura] DROP CONSTRAINT IF EXISTS [CH_Factura_Monto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Empleado]') AND type in (N'U'))
ALTER TABLE [dbo].[Empleado] DROP CONSTRAINT IF EXISTS [CH_Empleado_Sueldo]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DetalleCompra]') AND type in (N'U'))
ALTER TABLE [dbo].[DetalleCompra] DROP CONSTRAINT IF EXISTS [CH_DetalleCompra_Sub]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DetalleCompra]') AND type in (N'U'))
ALTER TABLE [dbo].[DetalleCompra] DROP CONSTRAINT IF EXISTS [CH_DetalleCompra_Cant]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Compra]') AND type in (N'U'))
ALTER TABLE [dbo].[Compra] DROP CONSTRAINT IF EXISTS [CH_Compra_Total]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Servicio]') AND type in (N'U'))
ALTER TABLE [dbo].[Servicio] DROP CONSTRAINT IF EXISTS [FK_Servicio_Proyecto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ProyectoMaterial]') AND type in (N'U'))
ALTER TABLE [dbo].[ProyectoMaterial] DROP CONSTRAINT IF EXISTS [FK_ProyectoMaterial_Proyecto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ProyectoMaterial]') AND type in (N'U'))
ALTER TABLE [dbo].[ProyectoMaterial] DROP CONSTRAINT IF EXISTS [FK_ProyectoMaterial_Material]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ProyectoEmpleado]') AND type in (N'U'))
ALTER TABLE [dbo].[ProyectoEmpleado] DROP CONSTRAINT IF EXISTS [FK_ProyectoEmpleado_Proyecto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ProyectoEmpleado]') AND type in (N'U'))
ALTER TABLE [dbo].[ProyectoEmpleado] DROP CONSTRAINT IF EXISTS [FK_ProyectoEmpleado_Empleado]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Proyecto]') AND type in (N'U'))
ALTER TABLE [dbo].[Proyecto] DROP CONSTRAINT IF EXISTS [FK_Proyecto_Cliente]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Pago]') AND type in (N'U'))
ALTER TABLE [dbo].[Pago] DROP CONSTRAINT IF EXISTS [FK_Pago_MetodoPago]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Pago]') AND type in (N'U'))
ALTER TABLE [dbo].[Pago] DROP CONSTRAINT IF EXISTS [FK_Pago_Factura]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Factura]') AND type in (N'U'))
ALTER TABLE [dbo].[Factura] DROP CONSTRAINT IF EXISTS [FK_Factura_Proyecto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Empleado]') AND type in (N'U'))
ALTER TABLE [dbo].[Empleado] DROP CONSTRAINT IF EXISTS [FK_Empleado_Cargo]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DetalleCompra]') AND type in (N'U'))
ALTER TABLE [dbo].[DetalleCompra] DROP CONSTRAINT IF EXISTS [FK_DetailCompra_Material]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DetalleCompra]') AND type in (N'U'))
ALTER TABLE [dbo].[DetalleCompra] DROP CONSTRAINT IF EXISTS [FK_DetailCompra_Compra]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Compra]') AND type in (N'U'))
ALTER TABLE [dbo].[Compra] DROP CONSTRAINT IF EXISTS [FK_Compra_Proveedor]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ClienteDireccion]') AND type in (N'U'))
ALTER TABLE [dbo].[ClienteDireccion] DROP CONSTRAINT IF EXISTS [FK_ClienteDireccion_Distrito]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ClienteDireccion]') AND type in (N'U'))
ALTER TABLE [dbo].[ClienteDireccion] DROP CONSTRAINT IF EXISTS [FK_ClienteDireccion_Cliente]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Servicio]') AND type in (N'U'))
ALTER TABLE [dbo].[Servicio] DROP CONSTRAINT IF EXISTS [DF_Servicio_Costo]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Proyecto]') AND type in (N'U'))
ALTER TABLE [dbo].[Proyecto] DROP CONSTRAINT IF EXISTS [DF_Proyecto_Estado]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Proyecto]') AND type in (N'U'))
ALTER TABLE [dbo].[Proyecto] DROP CONSTRAINT IF EXISTS [DF_Proyecto_Presupuesto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Proyecto]') AND type in (N'U'))
ALTER TABLE [dbo].[Proyecto] DROP CONSTRAINT IF EXISTS [DF_Proyecto_FechaInicio]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Pago]') AND type in (N'U'))
ALTER TABLE [dbo].[Pago] DROP CONSTRAINT IF EXISTS [DF_Pago_Fecha]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Material]') AND type in (N'U'))
ALTER TABLE [dbo].[Material] DROP CONSTRAINT IF EXISTS [DF_Material_Stock]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Material]') AND type in (N'U'))
ALTER TABLE [dbo].[Material] DROP CONSTRAINT IF EXISTS [DF_Material_Precio]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Factura]') AND type in (N'U'))
ALTER TABLE [dbo].[Factura] DROP CONSTRAINT IF EXISTS [DF_Factura_Monto]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Factura]') AND type in (N'U'))
ALTER TABLE [dbo].[Factura] DROP CONSTRAINT IF EXISTS [DF_Factura_Fecha]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Empleado]') AND type in (N'U'))
ALTER TABLE [dbo].[Empleado] DROP CONSTRAINT IF EXISTS [DF_Empleado_Sueldo]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Compra]') AND type in (N'U'))
ALTER TABLE [dbo].[Compra] DROP CONSTRAINT IF EXISTS [DF_Compra_Total]
GO
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Compra]') AND type in (N'U'))
ALTER TABLE [dbo].[Compra] DROP CONSTRAINT IF EXISTS [DF_Compra_Fecha]
GO
/****** Objeto: Index [UQ_Proveedor_RUC] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Proveedor]') AND type in (N'U'))
ALTER TABLE [dbo].[Proveedor] DROP CONSTRAINT IF EXISTS [UQ_Proveedor_RUC]
GO
/****** Objeto: Index [UQ_Empleado_DNI] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Empleado]') AND type in (N'U'))
ALTER TABLE [dbo].[Empleado] DROP CONSTRAINT IF EXISTS [UQ_Empleado_DNI]
GO
/****** Objeto: Index [UQ_Cliente_Doc] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Cliente]') AND type in (N'U'))
ALTER TABLE [dbo].[Cliente] DROP CONSTRAINT IF EXISTS [UQ_Cliente_Doc]
GO
/****** Objeto: Table [dbo].[Servicio] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Servicio]
GO
/****** Objeto: Table [dbo].[ProyectoMaterial] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[ProyectoMaterial]
GO
/****** Objeto: Table [dbo].[Proveedor] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Proveedor]
GO
/****** Objeto: Table [dbo].[MetodoPago] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[MetodoPago]
GO
/****** Objeto: Table [dbo].[Material] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Material]
GO
/****** Objeto: Table [dbo].[Distrito] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Distrito]
GO
/****** Objeto: Table [dbo].[DetalleCompra] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[DetalleCompra]
GO
/****** Objeto: Table [dbo].[Compra] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Compra]
GO
/****** Objeto: Table [dbo].[ClienteDireccion] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[ClienteDireccion]
GO
/****** Objeto: Table [dbo].[Cliente] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Cliente]
GO
/****** Objeto: View [dbo].[VW_AuditoriaSaldosFacturas] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP VIEW IF EXISTS [dbo].[VW_AuditoriaSaldosFacturas]
GO
/****** Objeto: Table [dbo].[Pago] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Pago]
GO
/****** Objeto: Table [dbo].[Factura] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Factura]
GO
/****** Objeto: View [dbo].[VW_WorkTeams] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP VIEW IF EXISTS [dbo].[VW_WorkTeams]
GO
/****** Objeto: Table [dbo].[ProyectoEmpleado] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[ProyectoEmpleado]
GO
/****** Objeto: Table [dbo].[Proyecto] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Proyecto]
GO
/****** Objeto: View [dbo].[VW_PlanillaCargos] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP VIEW IF EXISTS [dbo].[VW_PlanillaCargos]
GO
/****** Objeto: Table [dbo].[Empleado] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Empleado]
GO
/****** Objeto: Table [dbo].[Cargo] Fecha de script: 29/11/2026 01:47:49 p. m. ******/
DROP TABLE IF EXISTS [dbo].[Cargo]
GO
/****** Objeto: Table [dbo].[Cargo] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Cargo](
	[idCargo] [int] IDENTITY(1,1) NOT NULL,
	[cargo] [varchar](100) COLLATE Modern_Spanish_CI_AS NOT NULL,
 CONSTRAINT [PK_Cargo] PRIMARY KEY CLUSTERED 
(
	[idCargo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Table [dbo].[Empleado] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Empleado](
	[idEmpleado] [int] IDENTITY(1,1) NOT NULL,
	[dni] [varchar](8) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[nomEmpleado] [varchar](150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[telefonoEmpleado] [varchar](15) COLLATE Modern_Spanish_CI_AS NULL,
	[sueldo] [decimal](10, 2) NOT NULL,
	[idCargo] [int] NOT NULL,
 CONSTRAINT [PK_Empleado] PRIMARY KEY CLUSTERED 
(
	[idEmpleado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: View [dbo].[VW_PlanillaCargos] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[VW_PlanillaCargos] AS
SELECT E.idEmpleado, E.dni, E.nomEmpleado, C.cargo, E.sueldo
FROM dbo.Empleado E
INNER JOIN dbo.Cargo C ON E.idCargo = C.idCargo;

GO
/****** Objeto: Table [dbo].[Proyecto] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Proyecto](
	[idProyecto] [int] IDENTITY(1,1) NOT NULL,
	[nomProyecto] [varchar](150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[fechaInicio] [date] NOT NULL,
	[fechaFin] [date] NULL,
	[presupuesto] [decimal](12, 2) NOT NULL,
	[estado] [varchar](30) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[idCliente] [int] NOT NULL,
 CONSTRAINT [PK_Proyecto] PRIMARY KEY CLUSTERED 
(
	[idProyecto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Table [dbo].[ProyectoEmpleado] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProyectoEmpleado](
	[idProyecto] [int] NOT NULL,
	[idEmpleado] [int] NOT NULL,
 CONSTRAINT [PK_ProyectoEmpleado] PRIMARY KEY CLUSTERED 
(
	[idProyecto] ASC,
	[idEmpleado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: View [dbo].[VW_WorkTeams] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[VW_WorkTeams] AS
SELECT
P.nomProyecto   AS [ProjectName],
E.nomEmpleado   AS [EmployeeName],
C.cargo         AS [Position]
FROM dbo.ProyectoEmpleado PE
INNER JOIN dbo.Proyecto P ON PE.idProyecto = P.idProyecto
INNER JOIN dbo.Empleado E ON PE.idEmpleado = E.idEmpleado
INNER JOIN dbo.Cargo C    ON E.idCargo = C.idCargo;

GO
/****** Objeto: Table [dbo].[Factura] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Factura](
	[idFactura] [int] IDENTITY(1,1) NOT NULL,
	[fechaEmision] [datetime] NOT NULL,
	[montoTotal] [decimal](12, 2) NOT NULL,
	[idProyecto] [int] NOT NULL,
 CONSTRAINT [PK_Factura] PRIMARY KEY CLUSTERED 
(
	[idFactura] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Pago] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Pago](
	[idPago] [int] IDENTITY(1,1) NOT NULL,
	[fechaPago] [datetime] NOT NULL,
	[monto] [decimal](12, 2) NOT NULL,
	[idFactura] [int] NOT NULL,
	[idMetPago] [int] NOT NULL,
 CONSTRAINT [PK_Pago] PRIMARY KEY CLUSTERED 
(
	[idPago] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: View [dbo].[VW_AuditoriaSaldosFacturas] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[VW_AuditoriaSaldosFacturas] AS
SELECT F.idFactura, F.montoTotal,
ISNULL(P.TotalPagado, 0) AS TotalPagado,
(F.montoTotal - ISNULL(P.TotalPagado, 0)) AS SaldoPendiente
FROM dbo.Factura F
LEFT JOIN (
SELECT idFactura, SUM(monto) AS TotalPagado
FROM dbo.Pago
GROUP BY idFactura
) P ON F.idFactura = P.idFactura;

GO
/****** Objeto: Table [dbo].[Cliente] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Cliente](
	[idCliente] [int] IDENTITY(1,1) NOT NULL,
	[dniRuc] [varchar](11) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[razonSocial] [varchar](150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[telefono] [varchar](15) COLLATE Modern_Spanish_CI_AS NULL,
	[correo] [varchar](100) COLLATE Modern_Spanish_CI_AS NULL,
 CONSTRAINT [PK_Cliente] PRIMARY KEY CLUSTERED 
(
	[idCliente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Table [dbo].[ClienteDireccion] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[ClienteDireccion](
	[idCliente] [int] NOT NULL,
	[idDistrito] [int] NOT NULL,
	[direccion] [varchar](250) COLLATE Modern_Spanish_CI_AS NOT NULL,
 CONSTRAINT [PK_ClienteDireccion] PRIMARY KEY CLUSTERED 
(
	[idCliente] ASC,
	[idDistrito] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Table [dbo].[Compra] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Compra](
	[idCompra] [int] IDENTITY(1,1) NOT NULL,
	[fechaCompra] [datetime] NOT NULL,
	[total] [decimal](10, 2) NOT NULL,
	[idProveedor] [int] NOT NULL,
 CONSTRAINT [PK_Compra] PRIMARY KEY CLUSTERED 
(
	[idCompra] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[DetalleCompra] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DetalleCompra](
	[idCompra] [int] NOT NULL,
	[idMaterial] [int] NOT NULL,
	[amount] [int] NOT NULL,
	[subTotal] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_DetalleCompra] PRIMARY KEY CLUSTERED 
(
	[idCompra] ASC,
	[idMaterial] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Distrito] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Distrito](
	[idDistrito] [int] IDENTITY(1,1) NOT NULL,
	[nomDistrito] [varchar](100) COLLATE Modern_Spanish_CI_AS NOT NULL,
 CONSTRAINT [PK_Distrito] PRIMARY KEY CLUSTERED 
(
	[idDistrito] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Table [dbo].[Material] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Material](
	[idMaterial] [int] IDENTITY(1,1) NOT NULL,
	[nomMaterial] [varchar](100) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[unidadMedida] [varchar](30) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[precioUnitario] [decimal](10, 2) NOT NULL,
	[stock] [int] NOT NULL,
 CONSTRAINT [PK_Material] PRIMARY KEY CLUSTERED 
(
	[idMaterial] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Table [dbo].[MetodoPago] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[MetodoPago](
	[idMetPago] [int] IDENTITY(1,1) NOT NULL,
	[descMetPago] [varchar](100) COLLATE Modern_Spanish_CI_AS NOT NULL,
 CONSTRAINT [PK_MetodoPago] PRIMARY KEY CLUSTERED 
(
	[idMetPago] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Table [dbo].[Proveedor] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Proveedor](
	[idProveedor] [int] IDENTITY(1,1) NOT NULL,
	[ruc] [varchar](11) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[razonSocial] [varchar](150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[telefono] [varchar](15) COLLATE Modern_Spanish_CI_AS NULL,
 CONSTRAINT [PK_Proveedor] PRIMARY KEY CLUSTERED 
(
	[idProveedor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Table [dbo].[ProyectoMaterial] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProyectoMaterial](
	[idProyecto] [int] NOT NULL,
	[idMaterial] [int] NOT NULL,
	[cantUtilizada] [int] NOT NULL,
 CONSTRAINT [PK_ProyectoMaterial] PRIMARY KEY CLUSTERED 
(
	[idProyecto] ASC,
	[idMaterial] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Servicio] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Servicio](
	[idServicio] [int] IDENTITY(1,1) NOT NULL,
	[nomServicio] [varchar](150) COLLATE Modern_Spanish_CI_AS NOT NULL,
	[descripcion] [varchar](max) COLLATE Modern_Spanish_CI_AS NULL,
	[costoBase] [decimal](10, 2) NOT NULL,
	[idProyecto] [int] NOT NULL,
 CONSTRAINT [PK_Servicio] PRIMARY KEY CLUSTERED 
(
	[idServicio] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
SET IDENTITY_INSERT [dbo].[Cargo] ON 

INSERT [dbo].[Cargo] ([idCargo], [cargo]) VALUES (1, N'Gerente de Proyectos')
INSERT [dbo].[Cargo] ([idCargo], [cargo]) VALUES (2, N'Desarrollador Senior')
INSERT [dbo].[Cargo] ([idCargo], [cargo]) VALUES (3, N'Diseñador UX/UI')
INSERT [dbo].[Cargo] ([idCargo], [cargo]) VALUES (4, N'Analista de Sistemas')
INSERT [dbo].[Cargo] ([idCargo], [cargo]) VALUES (5, N'Soporte Técnico')
SET IDENTITY_INSERT [dbo].[Cargo] OFF
GO
SET IDENTITY_INSERT [dbo].[Cliente] ON 

INSERT [dbo].[Cliente] ([idCliente], [dniRuc], [razonSocial], [telefono], [correo]) VALUES (1, N'20456789123', N'Inversiones Almenara S.A.', N'019998888', N'contacto@almenara.pe')
INSERT [dbo].[Cliente] ([idCliente], [dniRuc], [razonSocial], [telefono], [correo]) VALUES (2, N'10457812456', N'Carlos Mendoza Ramos', N'999888777', N'carlos.mendoza@email.com')
INSERT [dbo].[Cliente] ([idCliente], [dniRuc], [razonSocial], [telefono], [correo]) VALUES (3, N'20112233445', N'Corporación Textil del Sur', N'013334444', N'logistica@textilsur.com')
SET IDENTITY_INSERT [dbo].[Cliente] OFF
GO
INSERT [dbo].[ClienteDireccion] ([idCliente], [idDistrito], [direccion]) VALUES (1, 1, N'Av. Larco 456, Of. 301')
INSERT [dbo].[ClienteDireccion] ([idCliente], [idDistrito], [direccion]) VALUES (2, 3, N'Calle Los Manzanos 123 - Urb. El Sol')
INSERT [dbo].[ClienteDireccion] ([idCliente], [idDistrito], [direccion]) VALUES (3, 2, N'Av. Javier Prado Este 1150')
GO
SET IDENTITY_INSERT [dbo].[Compra] ON 

INSERT [dbo].[Compra] ([idCompra], [fechaCompra], [total], [idProveedor]) VALUES (1, CAST(N'2026-09-02T08:00:00.000' AS DateTime), CAST(2335.00 AS Decimal(10, 2)), 1)
INSERT [dbo].[Compra] ([idCompra], [fechaCompra], [total], [idProveedor]) VALUES (2, CAST(N'2026-09-03T16:00:00.000' AS DateTime), CAST(450.00 AS Decimal(10, 2)), 2)
SET IDENTITY_INSERT [dbo].[Compra] OFF
GO
INSERT [dbo].[DetalleCompra] ([idCompra], [idMaterial], [amount], [subTotal]) VALUES (1, 1, 200, CAST(500.00 AS Decimal(10, 2)))
INSERT [dbo].[DetalleCompra] ([idCompra], [idMaterial], [amount], [subTotal]) VALUES (1, 2, 100, CAST(80.00 AS Decimal(10, 2)))
INSERT [dbo].[DetalleCompra] ([idCompra], [idMaterial], [amount], [subTotal]) VALUES (1, 4, 20, CAST(170.00 AS Decimal(10, 2)))
INSERT [dbo].[DetalleCompra] ([idCompra], [idMaterial], [amount], [subTotal]) VALUES (1, 5, 1, CAST(1200.00 AS Decimal(10, 2)))
INSERT [dbo].[DetalleCompra] ([idCompra], [idMaterial], [amount], [subTotal]) VALUES (2, 3, 1, CAST(450.00 AS Decimal(10, 2)))
GO
SET IDENTITY_INSERT [dbo].[Distrito] ON 

INSERT [dbo].[Distrito] ([idDistrito], [nomDistrito]) VALUES (1, N'Miraflores')
INSERT [dbo].[Distrito] ([idDistrito], [nomDistrito]) VALUES (2, N'San Isidro')
INSERT [dbo].[Distrito] ([idDistrito], [nomDistrito]) VALUES (3, N'Santiago de Surco')
INSERT [dbo].[Distrito] ([idDistrito], [nomDistrito]) VALUES (4, N'Magdalena del Mar')
INSERT [dbo].[Distrito] ([idDistrito], [nomDistrito]) VALUES (5, N'Lince')
SET IDENTITY_INSERT [dbo].[Distrito] OFF
GO
SET IDENTITY_INSERT [dbo].[Empleado] ON 

INSERT [dbo].[Empleado] ([idEmpleado], [dni], [nomEmpleado], [telefonoEmpleado], [sueldo], [idCargo]) VALUES (1, N'71234567', N'Juan Pérez Gómez', N'911222333', CAST(4500.00 AS Decimal(10, 2)), 1)
INSERT [dbo].[Empleado] ([idEmpleado], [dni], [nomEmpleado], [telefonoEmpleado], [sueldo], [idCargo]) VALUES (2, N'72345678', N'Ana Torres Flores', N'922333444', CAST(3800.00 AS Decimal(10, 2)), 2)
INSERT [dbo].[Empleado] ([idEmpleado], [dni], [nomEmpleado], [telefonoEmpleado], [sueldo], [idCargo]) VALUES (3, N'73456789', N'Luis Ramos Castro', N'933444555', CAST(2800.00 AS Decimal(10, 2)), 3)
INSERT [dbo].[Empleado] ([idEmpleado], [dni], [nomEmpleado], [telefonoEmpleado], [sueldo], [idCargo]) VALUES (4, N'74567890', N'Sofia Vega Ortiz', NULL, CAST(3200.00 AS Decimal(10, 2)), 4)
SET IDENTITY_INSERT [dbo].[Empleado] OFF
GO
SET IDENTITY_INSERT [dbo].[Factura] ON 

INSERT [dbo].[Factura] ([idFactura], [fechaEmision], [montoTotal], [idProyecto]) VALUES (1, CAST(N'2026-10-02T09:30:00.000' AS DateTime), CAST(5000.00 AS Decimal(12, 2)), 1)
INSERT [dbo].[Factura] ([idFactura], [fechaEmision], [montoTotal], [idProyecto]) VALUES (2, CAST(N'2026-09-05T14:15:00.000' AS DateTime), CAST(15000.00 AS Decimal(12, 2)), 3)
SET IDENTITY_INSERT [dbo].[Factura] OFF
GO
SET IDENTITY_INSERT [dbo].[Material] ON 

INSERT [dbo].[Material] ([idMaterial], [nomMaterial], [unidadMedida], [precioUnitario], [stock]) VALUES (1, N'Cable de Red Cat6', N'Metros', CAST(2.50 AS Decimal(10, 2)), 500)
INSERT [dbo].[Material] ([idMaterial], [nomMaterial], [unidadMedida], [precioUnitario], [stock]) VALUES (2, N'Conector RJ45', N'Unidades', CAST(0.80 AS Decimal(10, 2)), 200)
INSERT [dbo].[Material] ([idMaterial], [nomMaterial], [unidadMedida], [precioUnitario], [stock]) VALUES (3, N'Switch 24 Puertos Cisco', N'Unidades', CAST(450.00 AS Decimal(10, 2)), 5)
INSERT [dbo].[Material] ([idMaterial], [nomMaterial], [unidadMedida], [precioUnitario], [stock]) VALUES (4, N'Canaleta Plástica 2m', N'Unidades', CAST(8.50 AS Decimal(10, 2)), 60)
INSERT [dbo].[Material] ([idMaterial], [nomMaterial], [unidadMedida], [precioUnitario], [stock]) VALUES (5, N'Servidor NAS 4TB', N'Unidades', CAST(1200.00 AS Decimal(10, 2)), 2)
SET IDENTITY_INSERT [dbo].[Material] OFF
GO
SET IDENTITY_INSERT [dbo].[MetodoPago] ON 

INSERT [dbo].[MetodoPago] ([idMetPago], [descMetPago]) VALUES (1, N'Transferencia Bancaria')
INSERT [dbo].[MetodoPago] ([idMetPago], [descMetPago]) VALUES (2, N'Tarjeta de Crédito')
INSERT [dbo].[MetodoPago] ([idMetPago], [descMetPago]) VALUES (3, N'Efectivo')
INSERT [dbo].[MetodoPago] ([idMetPago], [descMetPago]) VALUES (4, N'Yape / Plin')
SET IDENTITY_INSERT [dbo].[MetodoPago] OFF
GO
SET IDENTITY_INSERT [dbo].[Pago] ON 

INSERT [dbo].[Pago] ([idPago], [fechaPago], [monto], [idFactura], [idMetPago]) VALUES (1, CAST(N'2026-10-03T10:00:00.000' AS DateTime), CAST(5000.00 AS Decimal(12, 2)), 1, 1)
INSERT [dbo].[Pago] ([idPago], [fechaPago], [monto], [idFactura], [idMetPago]) VALUES (2, CAST(N'2026-09-06T11:30:00.000' AS DateTime), CAST(15000.00 AS Decimal(12, 2)), 2, 1)
SET IDENTITY_INSERT [dbo].[Pago] OFF
GO
SET IDENTITY_INSERT [dbo].[Proveedor] ON 

INSERT [dbo].[Proveedor] ([idProveedor], [ruc], [razonSocial], [telefono]) VALUES (1, N'20100200301', N'Tech Supply S.A.C.', N'014445555')
INSERT [dbo].[Proveedor] ([idProveedor], [ruc], [razonSocial], [telefono]) VALUES (2, N'20555666771', N'Cisco Systems del Perú', N'012223333')
INSERT [dbo].[Proveedor] ([idProveedor], [ruc], [razonSocial], [telefono]) VALUES (3, N'20888999111', N'Comunicaciones Globales', N'017778888')
SET IDENTITY_INSERT [dbo].[Proveedor] OFF
GO
SET IDENTITY_INSERT [dbo].[Proyecto] ON 

INSERT [dbo].[Proyecto] ([idProyecto], [nomProyecto], [fechaInicio], [fechaFin], [presupuesto], [estado], [idCliente]) VALUES (1, N'Implementación ERP Contable', CAST(N'2026-10-01' AS Date), CAST(N'2026-12-20' AS Date), CAST(25000.00 AS Decimal(12, 2)), N'En Desarrollo', 1)
INSERT [dbo].[Proyecto] ([idProyecto], [nomProyecto], [fechaInicio], [fechaFin], [presupuesto], [estado], [idCliente]) VALUES (2, N'Rediseño Web Corporativa', CAST(N'2026-10-15' AS Date), NULL, CAST(8000.00 AS Decimal(12, 2)), N'Planificación', 2)
INSERT [dbo].[Proyecto] ([idProyecto], [nomProyecto], [fechaInicio], [fechaFin], [presupuesto], [estado], [idCliente]) VALUES (3, N'Instalación de Red e Infraestructura', CAST(N'2026-09-01' AS Date), CAST(N'2026-10-10' AS Date), CAST(15000.00 AS Decimal(12, 2)), N'Finalizado', 3)
SET IDENTITY_INSERT [dbo].[Proyecto] OFF
GO
INSERT [dbo].[ProyectoEmpleado] ([idProyecto], [idEmpleado]) VALUES (1, 1)
INSERT [dbo].[ProyectoEmpleado] ([idProyecto], [idEmpleado]) VALUES (1, 2)
INSERT [dbo].[ProyectoEmpleado] ([idProyecto], [idEmpleado]) VALUES (1, 4)
INSERT [dbo].[ProyectoEmpleado] ([idProyecto], [idEmpleado]) VALUES (2, 3)
INSERT [dbo].[ProyectoEmpleado] ([idProyecto], [idEmpleado]) VALUES (3, 2)
GO
INSERT [dbo].[ProyectoMaterial] ([idProyecto], [idMaterial], [cantUtilizada]) VALUES (3, 1, 150)
INSERT [dbo].[ProyectoMaterial] ([idProyecto], [idMaterial], [cantUtilizada]) VALUES (3, 2, 80)
INSERT [dbo].[ProyectoMaterial] ([idProyecto], [idMaterial], [cantUtilizada]) VALUES (3, 3, 1)
GO
SET IDENTITY_INSERT [dbo].[Servicio] ON 

INSERT [dbo].[Servicio] ([idServicio], [nomServicio], [descripcion], [costoBase], [idProyecto]) VALUES (1, N'Consultoría de Procesos', N'Análisis previo de requerimientos contables', CAST(5000.00 AS Decimal(10, 2)), 1)
INSERT [dbo].[Servicio] ([idServicio], [nomServicio], [descripcion], [costoBase], [idProyecto]) VALUES (2, N'Desarrollo de Software', N'Codificación de módulos a medida', CAST(15000.00 AS Decimal(10, 2)), 1)
INSERT [dbo].[Servicio] ([idServicio], [nomServicio], [descripcion], [costoBase], [idProyecto]) VALUES (3, N'Maquetado Frontend', N'Diseño responsive y UX de la web', CAST(4000.00 AS Decimal(10, 2)), 2)
INSERT [dbo].[Servicio] ([idServicio], [nomServicio], [descripcion], [costoBase], [idProyecto]) VALUES (4, N'Cableado Estructurado', N'Tendido de puntos de red Cat6', CAST(6000.00 AS Decimal(10, 2)), 3)
SET IDENTITY_INSERT [dbo].[Servicio] OFF
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Index [UQ_Cliente_Doc] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
ALTER TABLE [dbo].[Cliente] ADD  CONSTRAINT [UQ_Cliente_Doc] UNIQUE NONCLUSTERED 
(
	[dniRuc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Index [UQ_Empleado_DNI] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
ALTER TABLE [dbo].[Empleado] ADD  CONSTRAINT [UQ_Empleado_DNI] UNIQUE NONCLUSTERED 
(
	[dni] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto: Index [UQ_Proveedor_RUC] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
ALTER TABLE [dbo].[Proveedor] ADD  CONSTRAINT [UQ_Proveedor_RUC] UNIQUE NONCLUSTERED 
(
	[ruc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Compra] ADD  CONSTRAINT [DF_Compra_Fecha]  DEFAULT (getdate()) FOR [fechaCompra]
GO
ALTER TABLE [dbo].[Compra] ADD  CONSTRAINT [DF_Compra_Total]  DEFAULT ((0.00)) FOR [total]
GO
ALTER TABLE [dbo].[Empleado] ADD  CONSTRAINT [DF_Empleado_Sueldo]  DEFAULT ((0.00)) FOR [sueldo]
GO
ALTER TABLE [dbo].[Factura] ADD  CONSTRAINT [DF_Factura_Fecha]  DEFAULT (getdate()) FOR [fechaEmision]
GO
ALTER TABLE [dbo].[Factura] ADD  CONSTRAINT [DF_Factura_Monto]  DEFAULT ((0.00)) FOR [montoTotal]
GO
ALTER TABLE [dbo].[Material] ADD  CONSTRAINT [DF_Material_Precio]  DEFAULT ((0.00)) FOR [precioUnitario]
GO
ALTER TABLE [dbo].[Material] ADD  CONSTRAINT [DF_Material_Stock]  DEFAULT ((0)) FOR [stock]
GO
ALTER TABLE [dbo].[Pago] ADD  CONSTRAINT [DF_Pago_Fecha]  DEFAULT (getdate()) FOR [fechaPago]
GO
ALTER TABLE [dbo].[Proyecto] ADD  CONSTRAINT [DF_Proyecto_FechaInicio]  DEFAULT (CONVERT([date],getdate())) FOR [fechaInicio]
GO
ALTER TABLE [dbo].[Proyecto] ADD  CONSTRAINT [DF_Proyecto_Presupuesto]  DEFAULT ((0.00)) FOR [presupuesto]
GO
ALTER TABLE [dbo].[Proyecto] ADD  CONSTRAINT [DF_Proyecto_Estado]  DEFAULT ('Planificación') FOR [estado]
GO
ALTER TABLE [dbo].[Servicio] ADD  CONSTRAINT [DF_Servicio_Costo]  DEFAULT ((0.00)) FOR [costoBase]
GO
ALTER TABLE [dbo].[ClienteDireccion]  WITH CHECK ADD  CONSTRAINT [FK_ClienteDireccion_Cliente] FOREIGN KEY([idCliente])
REFERENCES [dbo].[Cliente] ([idCliente])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ClienteDireccion] CHECK CONSTRAINT [FK_ClienteDireccion_Cliente]
GO
ALTER TABLE [dbo].[ClienteDireccion]  WITH CHECK ADD  CONSTRAINT [FK_ClienteDireccion_Distrito] FOREIGN KEY([idDistrito])
REFERENCES [dbo].[Distrito] ([idDistrito])
GO
ALTER TABLE [dbo].[ClienteDireccion] CHECK CONSTRAINT [FK_ClienteDireccion_Distrito]
GO
ALTER TABLE [dbo].[Compra]  WITH CHECK ADD  CONSTRAINT [FK_Compra_Proveedor] FOREIGN KEY([idProveedor])
REFERENCES [dbo].[Proveedor] ([idProveedor])
GO
ALTER TABLE [dbo].[Compra] CHECK CONSTRAINT [FK_Compra_Proveedor]
GO
ALTER TABLE [dbo].[DetalleCompra]  WITH CHECK ADD  CONSTRAINT [FK_DetailCompra_Compra] FOREIGN KEY([idCompra])
REFERENCES [dbo].[Compra] ([idCompra])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[DetalleCompra] CHECK CONSTRAINT [FK_DetailCompra_Compra]
GO
ALTER TABLE [dbo].[DetalleCompra]  WITH CHECK ADD  CONSTRAINT [FK_DetailCompra_Material] FOREIGN KEY([idMaterial])
REFERENCES [dbo].[Material] ([idMaterial])
GO
ALTER TABLE [dbo].[DetalleCompra] CHECK CONSTRAINT [FK_DetailCompra_Material]
GO
ALTER TABLE [dbo].[Empleado]  WITH CHECK ADD  CONSTRAINT [FK_Empleado_Cargo] FOREIGN KEY([idCargo])
REFERENCES [dbo].[Cargo] ([idCargo])
GO
ALTER TABLE [dbo].[Empleado] CHECK CONSTRAINT [FK_Empleado_Cargo]
GO
ALTER TABLE [dbo].[Factura]  WITH CHECK ADD  CONSTRAINT [FK_Factura_Proyecto] FOREIGN KEY([idProyecto])
REFERENCES [dbo].[Proyecto] ([idProyecto])
GO
ALTER TABLE [dbo].[Factura] CHECK CONSTRAINT [FK_Factura_Proyecto]
GO
ALTER TABLE [dbo].[Pago]  WITH CHECK ADD  CONSTRAINT [FK_Pago_Factura] FOREIGN KEY([idFactura])
REFERENCES [dbo].[Factura] ([idFactura])
GO
ALTER TABLE [dbo].[Pago] CHECK CONSTRAINT [FK_Pago_Factura]
GO
ALTER TABLE [dbo].[Pago]  WITH CHECK ADD  CONSTRAINT [FK_Pago_MetodoPago] FOREIGN KEY([idMetPago])
REFERENCES [dbo].[MetodoPago] ([idMetPago])
GO
ALTER TABLE [dbo].[Pago] CHECK CONSTRAINT [FK_Pago_MetodoPago]
GO
ALTER TABLE [dbo].[Proyecto]  WITH CHECK ADD  CONSTRAINT [FK_Proyecto_Cliente] FOREIGN KEY([idCliente])
REFERENCES [dbo].[Cliente] ([idCliente])
GO
ALTER TABLE [dbo].[Proyecto] CHECK CONSTRAINT [FK_Proyecto_Cliente]
GO
ALTER TABLE [dbo].[ProyectoEmpleado]  WITH CHECK ADD  CONSTRAINT [FK_ProyectoEmpleado_Empleado] FOREIGN KEY([idEmpleado])
REFERENCES [dbo].[Empleado] ([idEmpleado])
GO
ALTER TABLE [dbo].[ProyectoEmpleado] CHECK CONSTRAINT [FK_ProyectoEmpleado_Empleado]
GO
ALTER TABLE [dbo].[ProyectoEmpleado]  WITH CHECK ADD  CONSTRAINT [FK_ProyectoEmpleado_Proyecto] FOREIGN KEY([idProyecto])
REFERENCES [dbo].[Proyecto] ([idProyecto])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ProyectoEmpleado] CHECK CONSTRAINT [FK_ProyectoEmpleado_Proyecto]
GO
ALTER TABLE [dbo].[ProyectoMaterial]  WITH CHECK ADD  CONSTRAINT [FK_ProyectoMaterial_Material] FOREIGN KEY([idMaterial])
REFERENCES [dbo].[Material] ([idMaterial])
GO
ALTER TABLE [dbo].[ProyectoMaterial] CHECK CONSTRAINT [FK_ProyectoMaterial_Material]
GO
ALTER TABLE [dbo].[ProyectoMaterial]  WITH CHECK ADD  CONSTRAINT [FK_ProyectoMaterial_Proyecto] FOREIGN KEY([idProyecto])
REFERENCES [dbo].[Proyecto] ([idProyecto])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ProyectoMaterial] CHECK CONSTRAINT [FK_ProyectoMaterial_Proyecto]
GO
ALTER TABLE [dbo].[Servicio]  WITH CHECK ADD  CONSTRAINT [FK_Servicio_Proyecto] FOREIGN KEY([idProyecto])
REFERENCES [dbo].[Proyecto] ([idProyecto])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Servicio] CHECK CONSTRAINT [FK_Servicio_Proyecto]
GO
ALTER TABLE [dbo].[Compra]  WITH CHECK ADD  CONSTRAINT [CH_Compra_Total] CHECK  (([total]>=(0)))
GO
ALTER TABLE [dbo].[Compra] CHECK CONSTRAINT [CH_Compra_Total]
GO
ALTER TABLE [dbo].[DetalleCompra]  WITH CHECK ADD  CONSTRAINT [CH_DetalleCompra_Cant] CHECK  (([amount]>(0)))
GO
ALTER TABLE [dbo].[DetalleCompra] CHECK CONSTRAINT [CH_DetalleCompra_Cant]
GO
ALTER TABLE [dbo].[DetalleCompra]  WITH CHECK ADD  CONSTRAINT [CH_DetalleCompra_Sub] CHECK  (([subTotal]>=(0)))
GO
ALTER TABLE [dbo].[DetalleCompra] CHECK CONSTRAINT [CH_DetalleCompra_Sub]
GO
ALTER TABLE [dbo].[Empleado]  WITH CHECK ADD  CONSTRAINT [CH_Empleado_Sueldo] CHECK  (([sueldo]>=(0)))
GO
ALTER TABLE [dbo].[Empleado] CHECK CONSTRAINT [CH_Empleado_Sueldo]
GO
ALTER TABLE [dbo].[Factura]  WITH CHECK ADD  CONSTRAINT [CH_Factura_Monto] CHECK  (([montoTotal]>=(0)))
GO
ALTER TABLE [dbo].[Factura] CHECK CONSTRAINT [CH_Factura_Monto]
GO
ALTER TABLE [dbo].[Material]  WITH CHECK ADD  CONSTRAINT [CH_Material_Precio] CHECK  (([precioUnitario]>=(0)))
GO
ALTER TABLE [dbo].[Material] CHECK CONSTRAINT [CH_Material_Precio]
GO
ALTER TABLE [dbo].[Material]  WITH CHECK ADD  CONSTRAINT [CH_Material_Stock] CHECK  (([stock]>=(0)))
GO
ALTER TABLE [dbo].[Material] CHECK CONSTRAINT [CH_Material_Stock]
GO
ALTER TABLE [dbo].[Pago]  WITH CHECK ADD  CONSTRAINT [CH_Pago_Monto] CHECK  (([monto]>(0)))
GO
ALTER TABLE [dbo].[Pago] CHECK CONSTRAINT [CH_Pago_Monto]
GO
ALTER TABLE [dbo].[Proyecto]  WITH CHECK ADD  CONSTRAINT [CH_Proyecto_Fechas] CHECK  (([fechaFin] IS NULL OR [fechaFin]>=[fechaInicio]))
GO
ALTER TABLE [dbo].[Proyecto] CHECK CONSTRAINT [CH_Proyecto_Fechas]
GO
ALTER TABLE [dbo].[Proyecto]  WITH CHECK ADD  CONSTRAINT [CH_Proyecto_Presupuesto] CHECK  (([presupuesto]>=(0)))
GO
ALTER TABLE [dbo].[Proyecto] CHECK CONSTRAINT [CH_Proyecto_Presupuesto]
GO
ALTER TABLE [dbo].[ProyectoMaterial]  WITH CHECK ADD  CONSTRAINT [CH_ProyectoMat_Cant] CHECK  (([cantUtilizada]>(0)))
GO
ALTER TABLE [dbo].[ProyectoMaterial] CHECK CONSTRAINT [CH_ProyectoMat_Cant]
GO
ALTER TABLE [dbo].[Servicio]  WITH CHECK ADD  CONSTRAINT [CH_Servicio_Costo] CHECK  (([costoBase]>=(0)))
GO
ALTER TABLE [dbo].[Servicio] CHECK CONSTRAINT [CH_Servicio_Costo]
GO
/****** Objeto: StoredProcedure [dbo].[SP_ConsultarPersonalProyecto] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_ConsultarPersonalProyecto]
	@IdProyecto [int]
WITH EXECUTE AS CALLER
AS
BEGIN
SET NOCOUNT ON;
SELECT E.idEmpleado, E.nomEmpleado, C.cargo
FROM dbo.ProyectoEmpleado PE
INNER JOIN dbo.Empleado E ON PE.idEmpleado = E.idEmpleado
INNER JOIN dbo.Cargo C ON E.idCargo = C.idCargo
WHERE PE.idProyecto = @IdProyecto;
END;

GO
/****** Objeto: StoredProcedure [dbo].[SP_RegistrarPagoTransaccional] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_RegistrarPagoTransaccional]
	@FechaPago [datetime],
	@Monto [decimal](12, 2),
	@IdFactura [int],
	@IdMetPago [int]
WITH EXECUTE AS CALLER
AS
BEGIN
SET NOCOUNT ON;
SET XACT_ABORT ON;
IF NOT EXISTS (SELECT 1 FROM dbo.Factura WHERE idFactura = @IdFactura)
BEGIN
RAISERROR('La factura especificada no existe.', 16, 1);
RETURN;
END
IF @Monto <= 0
BEGIN
RAISERROR('El monto del pago debe ser mayor a cero.', 16, 1);
RETURN;
END
BEGIN TRANSACTION;
BEGIN TRY
INSERT INTO dbo.Pago (fechaPago, monto, idFactura, idMetPago)
VALUES (ISNULL(@FechaPago, GETDATE()), @Monto, @IdFactura, @IdMetPago);
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
DECLARE @ErrorState INT = ERROR_STATE();
RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
END CATCH
END;

GO
/****** Objeto: Statistic [PK_Cargo] Fecha de script: 29/11/2026 01:47:50 p. m. ******/
UPDATE STATISTICS [dbo].[Cargo]([PK_Cargo]) WITH STATS_STREAM = 0x01000000010000000000000000000000455B217F000000001902000000000000D901000000000000380300003800000004000A0000000000000000000000000007000000416E7801E7B40000050000000000000005000000000000000000803FCDCC4C3E000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000030000000100000014000000000080400000A04000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000005D0000000000000065000000000000006D0000000000000018000000000000002F000000000000004600000000000000100014000000803F000000000000803F01000000040000100014000000803F0000803F0000803F03000000040000100014000000803F0000803F0000803F0500000004000005000000000000000000000000000000,ROWCOUNT = 5,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_Cliente] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Cliente]([PK_Cliente]) WITH STATS_STREAM = 0x0100000001000000000000000000000095F78B8100000000FA01000000000000BA01000000000000380300003800000004000A000000000000000000000000000700000053601800E8B40000030000000000000003000000000000000000803FABAAAA3E000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000020000000100000014000000000080400000404000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000003E0000000000000046000000000000004E0000000000000010000000000000002700000000000000100014000000803F000000000000803F01000000040000100014000000803F0000803F0000803F0300000004000003000000000000000000000000000000,ROWCOUNT = 3,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [UQ_Cliente_Doc] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Cliente]([UQ_Cliente_Doc]) WITH STATS_STREAM = 0x010000000200000000000000000000000B0BE4A90000000058000000000000000000000000000000A7030000A70000000B0000000000000028D0000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 3,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_ClienteDireccion] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[ClienteDireccion]([PK_ClienteDireccion]) WITH STATS_STREAM = 0x01000000020000000000000000000000C4EA81170000000058000000000000000000000000000000380300003800000004000A00000000000000000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 3,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_Compra] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Compra]([PK_Compra]) WITH STATS_STREAM = 0x01000000010000000000000000000000ED0358EE0000000040000000000000000000000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 2,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_DetalleCompra] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[DetalleCompra]([PK_DetalleCompra]) WITH STATS_STREAM = 0x01000000020000000000000000000000C4EA81170000000058000000000000000000000000000000380300003800000004000A00000000000000000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 5,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_Distrito] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Distrito]([PK_Distrito]) WITH STATS_STREAM = 0x010000000100000000000000000000003745BC90000000001902000000000000D901000000000000380300003800000004000A000000000000000000000000000700000055601800E8B40000050000000000000005000000000000000000803FCDCC4C3E000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000030000000100000014000000000080400000A04000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000005D0000000000000065000000000000006D0000000000000018000000000000002F000000000000004600000000000000100014000000803F000000000000803F01000000040000100014000000803F0000803F0000803F03000000040000100014000000803F0000803F0000803F0500000004000005000000000000000000000000000000,ROWCOUNT = 5,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [_WA_Sys_00000006_4AB81AF0] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
CREATE STATISTICS [_WA_Sys_00000006_4AB81AF0] ON [dbo].[Empleado]([idCargo]) WITH STATS_STREAM = 0x0100000001000000000000000000000097B3AF4B000000001902000000000000D901000000000000380300003800000004000A0000000000000000000000000007000000406E7801E7B40000040000000000000004000000000000000000803F0000803E000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000030000000100000014000000000080400000804000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000005D0000000000000065000000000000006D0000000000000018000000000000002F000000000000004600000000000000100014000000803F000000000000803F01000000040000100014000000803F0000803F0000803F03000000040000100014000000803F000000000000803F0400000004000004000000000000000000000000000000,AUTO_DROP = ON
GO
/****** Objeto: Statistic [PK_Empleado] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Empleado]([PK_Empleado]) WITH STATS_STREAM = 0x0100000001000000000000000000000097B3AF4B000000001902000000000000D901000000000000380300003800000004000A0000000000000000000000000007000000406E7801E7B40000040000000000000004000000000000000000803F0000803E000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000030000000100000014000000000080400000804000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000005D0000000000000065000000000000006D0000000000000018000000000000002F000000000000004600000000000000100014000000803F000000000000803F01000000040000100014000000803F0000803F0000803F03000000040000100014000000803F000000000000803F0400000004000004000000000000000000000000000000,ROWCOUNT = 4,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [UQ_Empleado_DNI] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Empleado]([UQ_Empleado_DNI]) WITH STATS_STREAM = 0x010000000200000000000000000000002D9BAF1500000000B6020000000000005E02000000000000A7030000A7000000080000000000000028D0000000000000380300003800000004000A0000000000000000000000000007000000426E7801E7B40000040000000000000004000000000000000000803F0000803E0000803E0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000030000000200000010000000000040410000804000000000000000410000804000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000130400000000000000000000000000007500000000000000DA00000000000000E200000000000000EA00000000000000180000000000000037000000000000005600000000000000300010000000803F000000000000803F04000001001F003731323334353637300010000000803F0000803F0000803F04000001001F003733343536373839300010000000803F000000000000803F04000001001F003734353637383930FF01000000000000000400000004000000280000002800000000000000000000001D000000373132333435363732333435363738333435363738393435363738393006000000400000000040010000008107010000810708000081070F000001071600000004000000000000000000000000000000,ROWCOUNT = 4,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_Factura] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Factura]([PK_Factura]) WITH STATS_STREAM = 0x010000000100000000000000000000005C7062EF00000000FA01000000000000BA01000000000000380300003800000004000A0000000000000000000000000007000000AB381800E8B4000002000000000000000200000000000000000000000000003F000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000020000000100000014000000000080400000004000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000003E0000000000000046000000000000004E0000000000000010000000000000002700000000000000100014000000803F000000000000803F01000000040000100014000000803F000000000000803F0200000004000002000000000000000000000000000000,ROWCOUNT = 2,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_Material] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Material]([PK_Material]) WITH STATS_STREAM = 0x01000000010000000000000000000000127CC0A2000000001902000000000000D901000000000000380300003800000004000A0000000000000000000000000007000000B5681800E8B40000050000000000000005000000000000000000803FCDCC4C3E000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000030000000100000014000000000080400000A04000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000005D0000000000000065000000000000006D0000000000000018000000000000002F000000000000004600000000000000100014000000803F000000000000803F01000000040000100014000000803F0000803F0000803F03000000040000100014000000803F0000803F0000803F0500000004000005000000000000000000000000000000,ROWCOUNT = 5,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_MetodoPago] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[MetodoPago]([PK_MetodoPago]) WITH STATS_STREAM = 0x01000000010000000000000000000000ED0358EE0000000040000000000000000000000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 4,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [_WA_Sys_00000004_693CA210] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
CREATE STATISTICS [_WA_Sys_00000004_693CA210] ON [dbo].[Pago]([idFactura]) WITH STATS_STREAM = 0x0100000001000000000000000000000067A1587800000000FA01000000000000BA01000000000000380300003800000004000A0000000000000000000000000007000000AA381800E8B4000002000000000000000200000000000000000000000000003F000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000020000000100000014000000000080400000004000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000003E0000000000000046000000000000004E0000000000000010000000000000002700000000000000100014000000803F000000000000803F01000000040000100014000000803F000000000000803F0200000004000002000000000000000000000000000000,AUTO_DROP = ON
GO
/****** Objeto: Statistic [PK_Pago] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Pago]([PK_Pago]) WITH STATS_STREAM = 0x01000000010000000000000000000000ED0358EE0000000040000000000000000000000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 2,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_Proveedor] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Proveedor]([PK_Proveedor]) WITH STATS_STREAM = 0x01000000010000000000000000000000ED0358EE0000000040000000000000000000000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 3,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [UQ_Proveedor_RUC] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Proveedor]([UQ_Proveedor_RUC]) WITH STATS_STREAM = 0x010000000200000000000000000000000B0BE4A90000000058000000000000000000000000000000A7030000A70000000B0000000000000028D0000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 3,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_Proyecto] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Proyecto]([PK_Proyecto]) WITH STATS_STREAM = 0x01000000010000000000000000000000BBE24BBE00000000FA01000000000000BA01000000000000380300003800000004000A00000000000000000000000000070000003F6E7801E7B40000030000000000000003000000000000000000803FABAAAA3E000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000020000000100000014000000000080400000404000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000003E0000000000000046000000000000004E0000000000000010000000000000002700000000000000100014000000803F000000000000803F01000000040000100014000000803F0000803F0000803F0300000004000003000000000000000000000000000000,ROWCOUNT = 3,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [_WA_Sys_00000002_5CD6CB2B] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
CREATE STATISTICS [_WA_Sys_00000002_5CD6CB2B] ON [dbo].[ProyectoEmpleado]([idEmpleado]) WITH STATS_STREAM = 0x010000000100000000000000000000009770BDB2000000001902000000000000D901000000000000380300003800000004000A00000000000000000000000000070000003F6E7801E7B40000050000000000000005000000000000000000803F0000803E000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000030000000100000014000000000080400000A04000000000000080400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000005D0000000000000065000000000000006D0000000000000018000000000000002F000000000000004600000000000000100014000000803F000000000000803F010000000400001000140000000040000000000000803F02000000040000100014000000803F0000803F0000803F0400000004000005000000000000000000000000000000,AUTO_DROP = ON
GO
/****** Objeto: Statistic [PK_ProyectoEmpleado] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[ProyectoEmpleado]([PK_ProyectoEmpleado]) WITH STATS_STREAM = 0x010000000200000000000000000000000A9A09F0000000001202000000000000BA01000000000000380300003800000004000A00000000000000000000000000380300003800000004000A00000000000000000000000000070000003E6E7801E7B40000050000000000000005000000000000000000803FABAAAA3ECDCC4C3E0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000020000000200000014000000000000410000A04000000000000080400000804000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110400000000000000000000000000003E0000000000000046000000000000004E00000000000000100000000000000027000000000000001000140000004040000000000000803F01000000040000100014000000803F0000803F0000803F0300000004000005000000000000000000000000000000,ROWCOUNT = 5,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_ProyectoMaterial] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[ProyectoMaterial]([PK_ProyectoMaterial]) WITH STATS_STREAM = 0x01000000020000000000000000000000C4EA81170000000058000000000000000000000000000000380300003800000004000A00000000000000000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 3,PAGECOUNT = 1,AUTO_DROP = OFF
GO
/****** Objeto: Statistic [PK_Servicio] Fecha de script: 29/11/2026 01:47:51 p. m. ******/
UPDATE STATISTICS [dbo].[Servicio]([PK_Servicio]) WITH STATS_STREAM = 0x01000000010000000000000000000000ED0358EE0000000040000000000000000000000000000000380300003800000004000A00000000000000000000000000,ROWCOUNT = 4,PAGECOUNT = 1,AUTO_DROP = OFF
GO

/* =====================================================================
   VERIFICACIÓN (solo lectura)
   ===================================================================== */
-- 1) Filas por tabla (total esperado: 58)
SELECT 'Cargo' AS Tabla, COUNT(*) AS Filas FROM dbo.Cargo
UNION ALL SELECT 'Cliente', COUNT(*) FROM dbo.Cliente
UNION ALL SELECT 'ClienteDireccion', COUNT(*) FROM dbo.ClienteDireccion
UNION ALL SELECT 'Compra', COUNT(*) FROM dbo.Compra
UNION ALL SELECT 'DetalleCompra', COUNT(*) FROM dbo.DetalleCompra
UNION ALL SELECT 'Distrito', COUNT(*) FROM dbo.Distrito
UNION ALL SELECT 'Empleado', COUNT(*) FROM dbo.Empleado
UNION ALL SELECT 'Factura', COUNT(*) FROM dbo.Factura
UNION ALL SELECT 'Material', COUNT(*) FROM dbo.Material
UNION ALL SELECT 'MetodoPago', COUNT(*) FROM dbo.MetodoPago
UNION ALL SELECT 'Pago', COUNT(*) FROM dbo.Pago
UNION ALL SELECT 'Proveedor', COUNT(*) FROM dbo.Proveedor
UNION ALL SELECT 'Proyecto', COUNT(*) FROM dbo.Proyecto
UNION ALL SELECT 'ProyectoEmpleado', COUNT(*) FROM dbo.ProyectoEmpleado
UNION ALL SELECT 'ProyectoMaterial', COUNT(*) FROM dbo.ProyectoMaterial
UNION ALL SELECT 'Servicio', COUNT(*) FROM dbo.Servicio;
GO
-- 2) Cuadratura cabecera vs detalle de compras (la compra 1 difiere en 385.00)
SELECT C.idCompra, C.total AS TotalCabecera,
       ISNULL(SUM(D.subTotal), 0) AS TotalDetalle,
       C.total - ISNULL(SUM(D.subTotal), 0) AS Diferencia
FROM dbo.Compra C
LEFT JOIN dbo.DetalleCompra D ON D.idCompra = C.idCompra
GROUP BY C.idCompra, C.total
ORDER BY C.idCompra;
GO
-- 3) Vistas y procedimiento de consulta
SELECT * FROM dbo.VW_AuditoriaSaldosFacturas;
SELECT * FROM dbo.VW_WorkTeams;
SELECT * FROM dbo.VW_PlanillaCargos;
EXEC dbo.SP_ConsultarPersonalProyecto @IdProyecto = 1;
GO
