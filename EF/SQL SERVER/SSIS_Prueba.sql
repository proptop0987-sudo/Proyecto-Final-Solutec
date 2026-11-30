/* Estado inicial de la prueba: 4 materiales, sin el 5 y con un nombre antiguo en el 2.
   Al ejecutar Package.dtsx se espera 1 insercion y 1 actualizacion. */
USE DB_Solutec_DW;
GO
DELETE FROM dbo.Dim_Material_SSIS;
INSERT dbo.Dim_Material_SSIS (idMaterial, nomMaterial, unidadMedida)
SELECT idMaterial, CASE WHEN idMaterial = 2 THEN 'NOMBRE ANTIGUO' ELSE nomMaterial END, unidadMedida
FROM DB_Solutec.dbo.Material
WHERE idMaterial <> 5;
SELECT * FROM dbo.Dim_Material_SSIS ORDER BY idMaterial;
GO
