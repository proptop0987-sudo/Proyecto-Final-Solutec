/* =====================================================================
   ETL_Solutec_DW.sql
   Proyecto: L & M Solutec - Base de Datos Avanzadas y Big Data (2026-2)
   Origen  : DB_Solutec (SQL Server, ya cargada con DB_Solutec_completo.sql)
   Destino : DB_Solutec_DW (data mart en estrella, dimensiones tipo 1)
   Se ejecuta completo, las veces que se quiera (carga total idempotente).
   ===================================================================== */
SET NOCOUNT ON;
GO

IF DB_ID(N'DB_Solutec') IS NULL
    RAISERROR(N'No existe DB_Solutec. Ejecute primero DB_Solutec_completo.sql', 16, 1);
GO

IF DB_ID(N'DB_Solutec_DW') IS NULL
    CREATE DATABASE DB_Solutec_DW;
GO
USE DB_Solutec_DW;
GO

IF SCHEMA_ID(N'etl') IS NULL EXEC (N'CREATE SCHEMA etl');
GO

/* ---------- 1. Objetos del data mart ---------- */
IF OBJECT_ID(N'dbo.Fact_Compra')       IS NOT NULL DROP TABLE dbo.Fact_Compra;
IF OBJECT_ID(N'dbo.Fact_Facturacion')  IS NOT NULL DROP TABLE dbo.Fact_Facturacion;
IF OBJECT_ID(N'dbo.Dim_Tiempo')        IS NOT NULL DROP TABLE dbo.Dim_Tiempo;
IF OBJECT_ID(N'dbo.Dim_Proveedor')     IS NOT NULL DROP TABLE dbo.Dim_Proveedor;
IF OBJECT_ID(N'dbo.Dim_Material')      IS NOT NULL DROP TABLE dbo.Dim_Material;
IF OBJECT_ID(N'dbo.Dim_Proyecto')      IS NOT NULL DROP TABLE dbo.Dim_Proyecto;
IF OBJECT_ID(N'dbo.Dim_Cliente')       IS NOT NULL DROP TABLE dbo.Dim_Cliente;
GO

CREATE TABLE dbo.Dim_Tiempo (
    sk_tiempo   INT          NOT NULL PRIMARY KEY,          -- aaaammdd
    fecha       DATE         NOT NULL,
    anio        SMALLINT     NOT NULL,
    trimestre   TINYINT      NOT NULL,
    mes         TINYINT      NOT NULL,
    nombreMes   VARCHAR(20)  NOT NULL
);
CREATE TABLE dbo.Dim_Proveedor (
    sk_proveedor INT IDENTITY(1,1) PRIMARY KEY,
    idProveedor  INT          NOT NULL UNIQUE,
    ruc          VARCHAR(11)  NOT NULL,
    razonSocial  VARCHAR(150) NOT NULL
);
CREATE TABLE dbo.Dim_Material (
    sk_material  INT IDENTITY(1,1) PRIMARY KEY,
    idMaterial   INT          NOT NULL UNIQUE,
    nomMaterial  VARCHAR(100) NOT NULL,
    unidadMedida VARCHAR(30)  NOT NULL
);
CREATE TABLE dbo.Dim_Proyecto (
    sk_proyecto  INT IDENTITY(1,1) PRIMARY KEY,
    idProyecto   INT           NOT NULL UNIQUE,
    nomProyecto  VARCHAR(150)  NOT NULL,
    estado       VARCHAR(30)   NOT NULL,
    presupuesto  DECIMAL(12,2) NOT NULL
);
CREATE TABLE dbo.Dim_Cliente (
    sk_cliente   INT IDENTITY(1,1) PRIMARY KEY,
    idCliente    INT          NOT NULL UNIQUE,
    dniRuc       VARCHAR(11)  NOT NULL,
    razonSocial  VARCHAR(150) NOT NULL
);

CREATE TABLE dbo.Fact_Compra (          -- granularidad: material por compra
    idCompra     INT           NOT NULL,
    sk_material  INT           NOT NULL REFERENCES dbo.Dim_Material(sk_material),
    sk_tiempo    INT           NOT NULL REFERENCES dbo.Dim_Tiempo(sk_tiempo),
    sk_proveedor INT           NOT NULL REFERENCES dbo.Dim_Proveedor(sk_proveedor),
    cantidad     INT           NOT NULL,
    subTotal     DECIMAL(10,2) NOT NULL,
    CONSTRAINT PK_Fact_Compra PRIMARY KEY (idCompra, sk_material)
);
CREATE TABLE dbo.Fact_Facturacion (     -- granularidad: factura
    idFactura    INT           NOT NULL PRIMARY KEY,
    sk_tiempo    INT           NOT NULL REFERENCES dbo.Dim_Tiempo(sk_tiempo),
    sk_proyecto  INT           NOT NULL REFERENCES dbo.Dim_Proyecto(sk_proyecto),
    sk_cliente   INT           NOT NULL REFERENCES dbo.Dim_Cliente(sk_cliente),
    montoTotal   DECIMAL(12,2) NOT NULL,
    montoPagado  DECIMAL(12,2) NOT NULL,
    saldo        DECIMAL(12,2) NOT NULL
);
GO

IF OBJECT_ID(N'etl.RegistroCalidad') IS NULL
CREATE TABLE etl.RegistroCalidad (
    idRegistro      INT IDENTITY(1,1) PRIMARY KEY,
    fechaEjecucion  DATETIME2     NOT NULL DEFAULT SYSDATETIME(),
    regla           VARCHAR(40)   NOT NULL,
    entidad         VARCHAR(30)   NOT NULL,
    idOrigen        INT           NULL,
    detalle         VARCHAR(300)  NOT NULL
);
IF OBJECT_ID(N'etl.BitacoraCarga') IS NULL
CREATE TABLE etl.BitacoraCarga (
    idCarga      INT IDENTITY(1,1) PRIMARY KEY,
    fechaInicio  DATETIME2    NOT NULL,
    fechaFin     DATETIME2    NULL,
    estado       VARCHAR(10)  NOT NULL,
    filasDims    INT          NULL,
    filasHechos  INT          NULL,
    mensaje      VARCHAR(400) NULL
);
GO

/* ---------- 2. Procedimiento ETL (extraer, validar, transformar, cargar) ---------- */
CREATE OR ALTER PROCEDURE etl.SP_CargarDW
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @ini DATETIME2 = SYSDATETIME();
    DECLARE @filasDims INT, @filasHechos INT;

    BEGIN TRY
        BEGIN TRAN;

        /* --- limpiar destino (hechos primero) --- */
        DELETE FROM dbo.Fact_Compra;
        DELETE FROM dbo.Fact_Facturacion;
        DELETE FROM dbo.Dim_Tiempo;
        DELETE FROM dbo.Dim_Proveedor;  DBCC CHECKIDENT (N'dbo.Dim_Proveedor', RESEED, 0) WITH NO_INFOMSGS;
        DELETE FROM dbo.Dim_Material;   DBCC CHECKIDENT (N'dbo.Dim_Material',  RESEED, 0) WITH NO_INFOMSGS;
        DELETE FROM dbo.Dim_Proyecto;   DBCC CHECKIDENT (N'dbo.Dim_Proyecto',  RESEED, 0) WITH NO_INFOMSGS;
        DELETE FROM dbo.Dim_Cliente;    DBCC CHECKIDENT (N'dbo.Dim_Cliente',   RESEED, 0) WITH NO_INFOMSGS;

        /* --- VALIDAR: reglas de calidad sobre el origen (no detienen la carga) --- */
        -- R1: cabecera de compra distinta de la suma de su detalle
        INSERT etl.RegistroCalidad (regla, entidad, idOrigen, detalle)
        SELECT 'CUADRATURA_COMPRA', 'Compra', c.idCompra,
               CONCAT('Cabecera S/ ', CAST(c.total AS VARCHAR(20)), ' vs detalle S/ ', CAST(s.suma AS VARCHAR(20)),
                      '; diferencia S/ ', CAST(c.total - s.suma AS VARCHAR(20)))
        FROM DB_Solutec.dbo.Compra c
        JOIN (SELECT idCompra, SUM(subTotal) AS suma FROM DB_Solutec.dbo.DetalleCompra GROUP BY idCompra) s
          ON s.idCompra = c.idCompra
        WHERE c.total <> s.suma;

        -- R2: subtotal distinto de cantidad x precio de lista
        INSERT etl.RegistroCalidad (regla, entidad, idOrigen, detalle)
        SELECT 'SUBTOTAL_VS_PRECIO', 'DetalleCompra', d.idCompra,
               CONCAT('Material ', d.idMaterial, ': subtotal ', CAST(d.subTotal AS VARCHAR(20)),
                      ' vs ', CAST(d.amount * m.precioUnitario AS VARCHAR(20)))
        FROM DB_Solutec.dbo.DetalleCompra d
        JOIN DB_Solutec.dbo.Material m ON m.idMaterial = d.idMaterial
        WHERE d.subTotal <> d.amount * m.precioUnitario;

        -- R3: pagos acumulados mayores al monto de la factura (sobrepago)
        INSERT etl.RegistroCalidad (regla, entidad, idOrigen, detalle)
        SELECT 'SOBREPAGO_FACTURA', 'Factura', f.idFactura,
               CONCAT('Facturado S/ ', CAST(f.montoTotal AS VARCHAR(20)), ' vs pagado S/ ', CAST(p.pagado AS VARCHAR(20)))
        FROM DB_Solutec.dbo.Factura f
        JOIN (SELECT idFactura, SUM(monto) AS pagado FROM DB_Solutec.dbo.Pago GROUP BY idFactura) p
          ON p.idFactura = f.idFactura
        WHERE p.pagado > f.montoTotal;

        /* --- TRANSFORMAR y CARGAR dimensiones --- */
        DECLARE @d1 DATE, @d2 DATE;
        SELECT @d1 = DATEFROMPARTS(YEAR(MIN(x)), 1, 1), @d2 = DATEFROMPARTS(YEAR(MAX(x)), 12, 31)
        FROM (SELECT fechaCompra AS x FROM DB_Solutec.dbo.Compra
              UNION ALL SELECT fechaEmision FROM DB_Solutec.dbo.Factura
              UNION ALL SELECT fechaPago FROM DB_Solutec.dbo.Pago) t;

        ;WITH f AS (
            SELECT @d1 AS fecha
            UNION ALL
            SELECT DATEADD(DAY, 1, fecha) FROM f WHERE fecha < @d2)
        INSERT dbo.Dim_Tiempo (sk_tiempo, fecha, anio, trimestre, mes, nombreMes)
        SELECT CONVERT(INT, CONVERT(CHAR(8), fecha, 112)), fecha, YEAR(fecha),
               DATEPART(QUARTER, fecha), MONTH(fecha), DATENAME(MONTH, fecha)
        FROM f OPTION (MAXRECURSION 0);

        INSERT dbo.Dim_Proveedor (idProveedor, ruc, razonSocial)
        SELECT idProveedor, ruc, razonSocial FROM DB_Solutec.dbo.Proveedor;

        INSERT dbo.Dim_Material (idMaterial, nomMaterial, unidadMedida)
        SELECT idMaterial, nomMaterial, unidadMedida FROM DB_Solutec.dbo.Material;

        INSERT dbo.Dim_Proyecto (idProyecto, nomProyecto, estado, presupuesto)
        SELECT idProyecto, nomProyecto, estado, presupuesto FROM DB_Solutec.dbo.Proyecto;

        INSERT dbo.Dim_Cliente (idCliente, dniRuc, razonSocial)
        SELECT idCliente, dniRuc, razonSocial FROM DB_Solutec.dbo.Cliente;

        /* --- CARGAR hechos --- */
        INSERT dbo.Fact_Compra (idCompra, sk_material, sk_tiempo, sk_proveedor, cantidad, subTotal)
        SELECT d.idCompra, dm.sk_material,
               CONVERT(INT, CONVERT(CHAR(8), c.fechaCompra, 112)),
               dp.sk_proveedor, d.amount, d.subTotal
        FROM DB_Solutec.dbo.DetalleCompra d
        JOIN DB_Solutec.dbo.Compra c ON c.idCompra = d.idCompra
        JOIN dbo.Dim_Proveedor dp ON dp.idProveedor = c.idProveedor
        JOIN dbo.Dim_Material  dm ON dm.idMaterial  = d.idMaterial;

        INSERT dbo.Fact_Facturacion (idFactura, sk_tiempo, sk_proyecto, sk_cliente, montoTotal, montoPagado, saldo)
        SELECT f.idFactura,
               CONVERT(INT, CONVERT(CHAR(8), f.fechaEmision, 112)),
               dpr.sk_proyecto, dc.sk_cliente, f.montoTotal,
               ISNULL(p.pagado, 0), f.montoTotal - ISNULL(p.pagado, 0)
        FROM DB_Solutec.dbo.Factura f
        JOIN DB_Solutec.dbo.Proyecto pr ON pr.idProyecto = f.idProyecto
        JOIN dbo.Dim_Proyecto dpr ON dpr.idProyecto = pr.idProyecto
        JOIN dbo.Dim_Cliente  dc  ON dc.idCliente   = pr.idCliente
        LEFT JOIN (SELECT idFactura, SUM(monto) AS pagado FROM DB_Solutec.dbo.Pago GROUP BY idFactura) p
               ON p.idFactura = f.idFactura;

        /* --- CONTROL de carga: el destino debe cuadrar con el origen --- */
        IF (SELECT COUNT(*) FROM dbo.Fact_Compra) <> (SELECT COUNT(*) FROM DB_Solutec.dbo.DetalleCompra)
            THROW 50001, 'Fact_Compra no conserva las filas de DetalleCompra.', 1;
        IF (SELECT ISNULL(SUM(subTotal),0) FROM dbo.Fact_Compra) <> (SELECT ISNULL(SUM(subTotal),0) FROM DB_Solutec.dbo.DetalleCompra)
            THROW 50002, 'La suma de subTotal no cuadra con el origen.', 1;
        IF (SELECT COUNT(*) FROM dbo.Fact_Facturacion) <> (SELECT COUNT(*) FROM DB_Solutec.dbo.Factura)
            THROW 50003, 'Fact_Facturacion no conserva las facturas.', 1;
        IF (SELECT ISNULL(SUM(montoTotal),0) FROM dbo.Fact_Facturacion) <> (SELECT ISNULL(SUM(montoTotal),0) FROM DB_Solutec.dbo.Factura)
            THROW 50004, 'El monto facturado no cuadra con el origen.', 1;

        SELECT @filasDims = (SELECT COUNT(*) FROM dbo.Dim_Tiempo) + (SELECT COUNT(*) FROM dbo.Dim_Proveedor)
                          + (SELECT COUNT(*) FROM dbo.Dim_Material) + (SELECT COUNT(*) FROM dbo.Dim_Proyecto)
                          + (SELECT COUNT(*) FROM dbo.Dim_Cliente),
               @filasHechos = (SELECT COUNT(*) FROM dbo.Fact_Compra) + (SELECT COUNT(*) FROM dbo.Fact_Facturacion);

        INSERT etl.BitacoraCarga (fechaInicio, fechaFin, estado, filasDims, filasHechos, mensaje)
        VALUES (@ini, SYSDATETIME(), 'OK', @filasDims, @filasHechos, 'Carga completa y cuadrada con el origen');
        COMMIT;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        INSERT etl.BitacoraCarga (fechaInicio, fechaFin, estado, mensaje)
        VALUES (@ini, SYSDATETIME(), 'ERROR', LEFT(ERROR_MESSAGE(), 400));
        THROW;
    END CATCH
END;
GO

/* ---------- 3. Ejecutar el ETL ---------- */
EXEC etl.SP_CargarDW;
GO

/* ---------- 4. Verificacion (tomar capturas de estos resultados) ---------- */
-- 4.1 Bitacora de la carga
SELECT TOP (1) idCarga, fechaInicio, fechaFin, estado, filasDims, filasHechos, mensaje
FROM etl.BitacoraCarga ORDER BY idCarga DESC;

-- 4.2 Filas por tabla del data mart
SELECT 'Dim_Tiempo' AS tabla, COUNT(*) AS filas FROM dbo.Dim_Tiempo
UNION ALL SELECT 'Dim_Proveedor', COUNT(*) FROM dbo.Dim_Proveedor
UNION ALL SELECT 'Dim_Material',  COUNT(*) FROM dbo.Dim_Material
UNION ALL SELECT 'Dim_Proyecto',  COUNT(*) FROM dbo.Dim_Proyecto
UNION ALL SELECT 'Dim_Cliente',   COUNT(*) FROM dbo.Dim_Cliente
UNION ALL SELECT 'Fact_Compra',   COUNT(*) FROM dbo.Fact_Compra
UNION ALL SELECT 'Fact_Facturacion', COUNT(*) FROM dbo.Fact_Facturacion;

-- 4.3 Problemas de calidad detectados (esperado: compra 1 con S/ 385 de diferencia)
SELECT regla, entidad, idOrigen, detalle
FROM etl.RegistroCalidad
WHERE fechaEjecucion >= (SELECT TOP (1) fechaInicio FROM etl.BitacoraCarga ORDER BY idCarga DESC);

-- 4.4 KPI: gasto por proveedor y mes (suma del detalle)
SELECT p.razonSocial AS proveedor, t.anio, t.mes, SUM(f.subTotal) AS gasto
FROM dbo.Fact_Compra f
JOIN dbo.Dim_Proveedor p ON p.sk_proveedor = f.sk_proveedor
JOIN dbo.Dim_Tiempo t    ON t.sk_tiempo    = f.sk_tiempo
GROUP BY p.razonSocial, t.anio, t.mes
ORDER BY t.anio, t.mes, p.razonSocial;

-- 4.5 KPI: facturado, pagado, saldo y avance de facturacion por proyecto
SELECT pr.nomProyecto AS proyecto, pr.presupuesto,
       ISNULL(SUM(f.montoTotal), 0)  AS facturado,
       ISNULL(SUM(f.montoPagado), 0) AS pagado,
       ISNULL(SUM(f.saldo), 0)       AS saldo,
       CAST(100.0 * ISNULL(SUM(f.montoTotal), 0) / pr.presupuesto AS DECIMAL(6,1)) AS avance_facturacion_pct
FROM dbo.Dim_Proyecto pr
LEFT JOIN dbo.Fact_Facturacion f ON f.sk_proyecto = pr.sk_proyecto
GROUP BY pr.nomProyecto, pr.presupuesto
ORDER BY pr.nomProyecto;
GO



USE DB_Solutec_DW;
GO
DROP TABLE IF EXISTS dbo.Dim_Material_SSIS;
CREATE TABLE dbo.Dim_Material_SSIS (
    sk_material        INT IDENTITY(1,1) PRIMARY KEY,
    idMaterial         INT          NOT NULL UNIQUE,
    nomMaterial        VARCHAR(100) NOT NULL,
    unidadMedida       VARCHAR(30)  NOT NULL,
    fecha_modificacion DATETIME     NULL
);

USE DB_Solutec_DW;
EXEC sp_help 'dbo.Dim_Material_SSIS';