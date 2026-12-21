USE TourismAgency;
GO

-- Процедура отмены бронирования
CREATE OR ALTER PROCEDURE [dbo].[sp_CancelBooking]
    @Номер_договора VARCHAR(30)
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM [dbo].[Бронирование]
        WHERE [Номер_договора] = @Номер_договора
    )
    BEGIN
        THROW 50009, N'Бронирование с указанным номером не найдено.', 1;
    END;

    IF EXISTS (
        SELECT 1
        FROM [dbo].[Бронирование]
        WHERE [Номер_договора] = @Номер_договора
          AND [Статус] = N'Отменено'
    )
    BEGIN
        THROW 50010, N'Данное бронирование уже отменено.', 1;
    END;

    UPDATE [dbo].[Бронирование]
    SET [Статус] = N'Отменено'
    WHERE [Номер_договора] = @Номер_договора;

    PRINT N'Бронирование успешно отменено.';
END;
GO

-- Процедура изменения статуса бронирования
CREATE OR ALTER PROCEDURE [dbo].[sp_ChangeBookingStatus]
    @Номер_договора VARCHAR(30),
    @Новый_статус NVARCHAR(50)
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM [dbo].[Бронирование]
        WHERE [Номер_договора] = @Номер_договора
    )
    BEGIN
        THROW 50006, N'Бронирование с указанным номером не найдено.', 1;
    END;

    IF @Новый_статус IS NULL
    BEGIN
        THROW 50012, N'Статус бронирования не может быть NULL.', 1;
    END;

    UPDATE [dbo].[Бронирование]
    SET [Статус] = @Новый_статус
    WHERE [Номер_договора] = @Номер_договора;

    PRINT N'Статус бронирования успешно изменён.';
END;
GO

-- Процедура изменения стоимости тура
CREATE OR ALTER PROCEDURE [dbo].[sp_UpdateTourPrice]
    @ID_тура INT,
    @Новая_стоимость DECIMAL(12,2)
AS
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM [dbo].[Тур]
        WHERE [ID_тура] = @ID_тура
    )
    BEGIN
        THROW 50008, N'Тур с указанным ID не найден.', 1;
    END;

    IF @Новая_стоимость IS NULL OR @Новая_стоимость < 0
    BEGIN
        THROW 50007, N'Стоимость тура не может быть отрицательной или NULL.', 1;
    END;

    UPDATE [dbo].[Тур]
    SET [Стоимость] = @Новая_стоимость
    WHERE [ID_тура] = @ID_тура;

    PRINT N'Стоимость тура успешно изменена.';
END;
GO

