/* Prepara la tabla destino del paquete Package.dtsx. */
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
GO
