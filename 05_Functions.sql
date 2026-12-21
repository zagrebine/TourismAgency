USE TourismAgency;
GO

-- Рассчет продолжительности тура в днях, включая дату начала и дату окончания 
CREATE FUNCTION [dbo].[fn_CalculateTourDuration] (@ID_тура INT) RETURNS INT
AS
BEGIN
    DECLARE @Продолжительность INT;

    SELECT @Продолжительность = DATEDIFF(DAY,[Дата_начала],[Дата_окончания]) + 1
    FROM [dbo].[Тур]
    WHERE [ID_тура] = @ID_тура;

    RETURN @Продолжительность;
END;
GO

-- Количество всех подтвержденных бронирований клиента
CREATE FUNCTION [dbo].[fn_GetClientBookingCount] (@Данные_паспорта VARCHAR(20)) RETURNS INT
AS
BEGIN
    DECLARE @Количество INT;

    SELECT @Количество = COUNT(*)
    FROM [dbo].[Бронирование]
    WHERE [Данные_паспорта] = @Данные_паспорта
          AND [Статус] = N'Подтверждено';

    RETURN ISNULL(@Количество, 0);
END;
GO

-- Рассчет общей стоимости всех оформленных авиабилетов клиента
CREATE FUNCTION [dbo].[fn_GetClientTotalTicketCost] (@Данные_паспорта VARCHAR(20)) RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @ОбщаяСтоимость DECIMAL(12,2);

    SELECT @ОбщаяСтоимость = SUM([Стоимость])
    FROM [dbo].[Билет]
    WHERE [Данные_паспорта] = @Данные_паспорта
        AND [Статус_билета] = N'Оформлен';

    RETURN ISNULL(@ОбщаяСтоимость, 0);
END;
GO
