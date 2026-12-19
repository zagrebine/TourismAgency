USE TourismAgency;
GO

-- ТРИГГЕР ПРОВЕРКА ДАТЫ БРОНИРОВАНИЯ
CREATE TRIGGER [dbo].[trg_CheckBookingDate]
ON [dbo].[Бронирование]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted AS i
        JOIN [dbo].[Тур] AS t
            ON i.[ID_тура] = t.[ID_тура]
        WHERE i.[Дата_бронирования] > t.[Дата_начала]
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50009, N'Дата бронирования не может быть позже даты начала тура.', 1;
    END;
END;
GO

-- ТРИГГЕР ПРОВЕРКА ДАТЫ ПРИБЫТИЯ АВИАРЕЙСА
CREATE TRIGGER [dbo].[trg_CheckFlightDates]
ON [dbo].[Авиарейс]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted AS i
        WHERE i.[Дата_прибытия] < i.[Дата_вылета]
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50010, N'Дата прибытия не может быть раньше даты вылета.', 1;
    END;
END;
GO

-- ТРИГГЕР ПРОВЕРКА ДАТЫ ОФОРМЛЕНИЯ БИЛЕТА
CREATE TRIGGER [dbo].[trg_CheckTicketDate]
ON [dbo].[Билет]
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted AS i
        JOIN [dbo].[Авиарейс] AS a
            ON i.[ID_рейса] = a.[ID_рейса]
        WHERE a.[Дата_вылета] < CONVERT(date, GETDATE())
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50011, N'Нельзя оформить билет на рейс, дата вылета которого уже прошла.', 1;
    END;
END;
GO

--- ПРОВЕРКА СОЗДАНИЯ ТРИГГЕРОВ
USE TourismAgency;
GO

SELECT
    tr.[name] AS [Название_триггера],
    OBJECT_NAME(tr.[parent_id]) AS [Таблица],
    tr.[is_disabled] AS [Отключен],
    tr.[create_date] AS [Дата_создания]
FROM sys.triggers AS tr
WHERE tr.[name] IN (
    N'trg_CheckBookingDate',
    N'trg_CheckFlightDates',
    N'trg_CheckTicketDate'
)
ORDER BY tr.[name];
GO


