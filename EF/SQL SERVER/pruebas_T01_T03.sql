/* =====================================================================
   Pruebas T-01 a T-03 (y una prueba adicional) - DB_Solutec
   Ejecutar DESPUÉS de DB_Solutec_completo.sql.
   Cada prueba corre dentro de una transacción que se revierte: no deja
   cambios en la base. Copiar los mensajes de la pestaña "Mensajes" de SSMS
   a la tabla 5.4 del informe y tomar una captura (evidencia E-10).
   ===================================================================== */
USE [DB_Solutec]
GO
SET NOCOUNT ON;

PRINT '--- T-01: Material con stock -50 (esperado: rechazo por CH_Material_Stock) ---';
BEGIN TRY
    BEGIN TRANSACTION;
    UPDATE dbo.Material SET stock = -50 WHERE idMaterial = 1;
    PRINT 'T-01 FALLA: el motor aceptó stock negativo.';
    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    PRINT 'T-01 APROBADA. Error ' + CAST(ERROR_NUMBER() AS VARCHAR(10)) + ': ' + ERROR_MESSAGE();
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
END CATCH;
GO

PRINT '--- T-02: Pago con monto 0 en factura existente (esperado: error del procedimiento) ---';
BEGIN TRY
    EXEC dbo.SP_RegistrarPagoTransaccional
         @FechaPago = NULL, @Monto = 0, @IdFactura = 1, @IdMetPago = 1;
    PRINT 'T-02 FALLA: el procedimiento aceptó monto 0.';
END TRY
BEGIN CATCH
    PRINT 'T-02 APROBADA. Error: ' + ERROR_MESSAGE();
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
END CATCH;
GO

PRINT '--- T-03: Pago de una factura inexistente (esperado: error del procedimiento) ---';
BEGIN TRY
    EXEC dbo.SP_RegistrarPagoTransaccional
         @FechaPago = NULL, @Monto = 100, @IdFactura = 999, @IdMetPago = 1;
    PRINT 'T-03 FALLA: el procedimiento aceptó una factura inexistente.';
END TRY
BEGIN CATCH
    PRINT 'T-03 APROBADA. Error: ' + ERROR_MESSAGE();
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
END CATCH;
GO

PRINT '--- Adicional: sobrepago (la factura 1 ya está pagada; se espera que NO haya control) ---';
BEGIN TRY
    BEGIN TRANSACTION;
    EXEC dbo.SP_RegistrarPagoTransaccional
         @FechaPago = NULL, @Monto = 100, @IdFactura = 1, @IdMetPago = 1;
    SELECT idFactura, montoTotal, TotalPagado, SaldoPendiente
    FROM dbo.VW_AuditoriaSaldosFacturas WHERE idFactura = 1;   -- saldo -100 = sobrepago aceptado
    PRINT 'Adicional: el sobrepago fue aceptado (limitación documentada en 6.5).';
    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    PRINT 'Adicional: el sobrepago fue rechazado: ' + ERROR_MESSAGE();
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
END CATCH;
GO
