USE TourismAgency;
GO


-- ОТМЕНА БРОНИРОВАНИЯ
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



-- ИЗМЕНЕНИЕ СТАТУСА БРОНИРОВАНИЯ
CREATE OR ALTER PROCEDURE [dbo].[sp_ChangeBookingStatus]
    @Номер_договора VARCHAR(20),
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

    UPDATE [dbo].[Бронирование]
    SET [Статус] = @Новый_статус
    WHERE [Номер_договора] = @Номер_договора;

    PRINT N'Статус бронирования успешно изменён.';
END;
GO


-- ИЗМЕНЕНИЕ СТОИМОСТИ ТУРА
CREATE OR ALTER PROCEDURE [dbo].[sp_UpdateTourPrice]
    @ID_тура INT,
    @Новая_стоимость DECIMAL(12,2)
AS
BEGIN
    IF @Новая_стоимость IS NULL OR @Новая_стоимость < 0
    BEGIN
        THROW 50007, N'Стоимость тура не может быть отрицательной или NULL.', 1;
    END;

    IF NOT EXISTS (
        SELECT 1
        FROM [dbo].[Тур]
        WHERE [ID_тура] = @ID_тура
    )
    BEGIN
        THROW 50008, N'Тур с указанным ID не найден.', 1;
    END;

    UPDATE [dbo].[Тур]
    SET [Стоимость] = @Новая_стоимость
    WHERE [ID_тура] = @ID_тура;

    PRINT N'Стоимость тура успешно изменена.';
END;
GO


USE [TourismAgency];
GO


-- 1. ПРОВЕРКА ОТМЕНЫ БРОНИРОВАНИЯ
EXEC [dbo].[sp_CancelBooking]
    @Номер_договора = 'DOG-2026-008';
GO

SELECT
    [Номер_договора],
    [Дата_бронирования],
    [Итоговая_стоимость],
    [Статус],
    [Данные_паспорта],
    [ID_сотрудника],
    [ID_тура]
FROM [dbo].[Бронирование]
WHERE [Номер_договора] = 'DOG-2026-008';
GO


-- 2. ПРОВЕРКА ИЗМЕНЕНИЯ СТАТУСА БРОНИРОВАНИЯ
EXEC [dbo].[sp_ChangeBookingStatus]
    @Номер_договора = 'TEST-2026-003',
    @Новый_статус = N'Оплачено';
GO

SELECT
    [Номер_договора],
    [Статус]
FROM [dbo].[Бронирование]
WHERE [Номер_договора] = 'TEST-2026-003';
GO

-- 3. ПРОВЕРКА ИЗМЕНЕНИЯ СТОИМОСТИ ТУРА
EXEC [dbo].[sp_UpdateTourPrice]
    @ID_тура = 1,
    @Новая_стоимость = 85000.00;
GO

SELECT
    [ID_тура],
    [Название_тура],
    [Стоимость]
FROM [dbo].[Тур]
WHERE [ID_тура] = 1;
GO
