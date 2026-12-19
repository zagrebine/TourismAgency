USE TourismAgency;
GO

-- ПРОДОЛЖИТЕЛЬНОСТЬ ТУРА 
CREATE FUNCTION [dbo].[fn_CalculateTourDuration] (@ID_тура INT) RETURNS INT
AS
BEGIN
    DECLARE @Продолжительность INT;

    SELECT @Продолжительность = DATEDIFF(
        DAY,
        [Дата_начала],
        [Дата_окончания]
    )
    FROM [dbo].[Тур]
    WHERE [ID_тура] = @ID_тура;

    RETURN @Продолжительность;
END;
GO

-- КОЛИЧЕСТВО БРОНИРОВАНИЙ КЛИЕНТА
CREATE FUNCTION [dbo].[fn_GetClientBookingCount](@Данные_паспорта VARCHAR(20)) RETURNS INT
AS
BEGIN
    DECLARE @Количество INT;

    SELECT @Количество = COUNT(*)
    FROM [dbo].[Бронирование]
    WHERE [Данные_паспорта] = @Данные_паспорта;

    RETURN ISNULL(@Количество, 0);
END;
GO

-- ОБЩАЯ СТОИМОСТЬ АВИАБИЛЕТОВ КЛИЕНТА
CREATE FUNCTION [dbo].[fn_GetClientTotalTicketCost] (@Данные_паспорта VARCHAR(20)) RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @ОбщаяСтоимость DECIMAL(12,2);

    SELECT @ОбщаяСтоимость = SUM([Стоимость])
    FROM [dbo].[Билет]
    WHERE [Данные_паспорта] = @Данные_паспорта;

    RETURN ISNULL(@ОбщаяСтоимость, 0);
END;
GO


USE [TourismAgency];
GO

-- ПРОВЕРКА ПРОДОЛЖИТЕЛЬНОСТЬ ТУРА
SELECT
    [ID_тура],
    [Название_тура],
    [dbo].[fn_CalculateTourDuration]([ID_тура]) AS [Продолжительность_в_днях]
FROM [dbo].[Тур];
GO

-- ПРОВЕРКА КОЛИЧЕСТВО БРОНИРОВАНИЙ КЛИЕНТА
SELECT
    [Данные_паспорта],
    [Фамилия],
    [Имя],
    [dbo].[fn_GetClientBookingCount]([Данные_паспорта]) AS [Количество_бронирований]
FROM [dbo].[Клиент];
GO

-- ПРОВЕРКА ОБЩАЯ СТОИМОСТЬ АВИАБИЛЕТОВ КЛИЕНТА
SELECT
    [Данные_паспорта],
    [Фамилия],
    [Имя],
    [dbo].[fn_GetClientTotalTicketCost]([Данные_паспорта]) AS [Общая_стоимость_билетов]
FROM [dbo].[Клиент];
GO


