USE TourismAgency;
GO

CREATE VIEW [dbo].[View_Clients]
AS
SELECT
    [Данные_паспорта],
    [Фамилия],
    [Имя],
    [Отчество],
    [Телефон],
    [Электронная_почта],
    [Дата_рождения],
    [Пол]
FROM [dbo].[Клиент];
GO

USE TourismAgency;
GO

SELECT *
FROM [dbo].[View_Clients]
ORDER BY [Фамилия], [Имя];
GO


USE TourismAgency;
GO

CREATE VIEW [dbo].[View_Bookings]
AS
SELECT
    b.[Номер_договора],
    b.[Дата_бронирования],
    b.[Итоговая_стоимость],
    b.[Статус],
    c.[Фамилия] AS [Фамилия_клиента],
    c.[Имя] AS [Имя_клиента],
    s.[Фамилия] AS [Фамилия_сотрудника],
    t.[Название_тура],
    t.[Дата_начала],
    t.[Дата_окончания]
FROM [dbo].[Бронирование] AS b
JOIN [dbo].[Клиент] AS c
    ON b.[Данные_паспорта] = c.[Данные_паспорта]
JOIN [dbo].[Сотрудник] AS s
    ON b.[ID_сотрудника] = s.[ID_сотрудника]
JOIN [dbo].[Тур] AS t
    ON b.[ID_тура] = t.[ID_тура];
GO

USE TourismAgency;
GO

SELECT *
FROM [dbo].[View_Bookings]
ORDER BY [Дата_бронирования], [Номер_договора];
GO


USE TourismAgency;
GO

CREATE VIEW [dbo].[View_Tours_Hotels]
AS
SELECT
    t.[ID_тура],
    t.[Название_тура],
    t.[Дата_начала],
    t.[Дата_окончания],
    t.[Стоимость] AS [Стоимость_тура],
    d.[Страна],
    d.[Город],
    h.[Название] AS [Название_отеля],
    h.[Адрес],
    h.[Количество_звезд]
FROM [dbo].[Тур] AS t
JOIN [dbo].[Туристическое_направление] AS d
    ON t.[ID_направления] = d.[ID_направления]
JOIN [dbo].[Тур_Отель] AS th
    ON t.[ID_тура] = th.[ID_тура]
JOIN [dbo].[Отель] AS h
    ON th.[ID_отеля] = h.[ID_отеля];
GO

USE TourismAgency;
GO

SELECT *
FROM [dbo].[View_Tours_Hotels]
ORDER BY [ID_тура];
GO

-- ПРОВЕРКА СОЗДАННЫХ ПРЕДСТАВЛЕНИЙ
USE TourismAgency;
GO

SELECT
    v.[Название],
    CASE
        WHEN sv.object_id IS NOT NULL THEN N'Создано'
        ELSE N'Не создано'
    END AS [Статус],
    sv.create_date AS [Дата_создания],
    sv.modify_date AS [Дата_изменения]
FROM
(
    VALUES
        (N'View_Clients'),
        (N'View_Bookings'),
        (N'View_Tours_Hotels')
) AS v([Название])
LEFT JOIN sys.views AS sv
    ON sv.name = v.[Название]
ORDER BY v.[Название];
GO

-- ТЕСТ ОБНОВЛЕНИЯ ДАННЫХ В ПРЕДСТАВЛЕНИЯХ UPDATE
USE TourismAgency;
GO

UPDATE [dbo].[View_Clients]
SET [Телефон] = [Телефон]
WHERE [Данные_паспорта] = '4500123456';
GO

SELECT
    [Данные_паспорта],
    [Фамилия],
    [Имя],
    [Телефон]
FROM [dbo].[View_Clients]
WHERE [Данные_паспорта] = '4500123456';
GO

-- ПРОВЕРКА ДОБАВЛЕНИЯ ЗАПИСИ ЧЕРЕЗ ПРЕДСТАВЛЕНИЕ INSERT
USE TourismAgency;
GO

INSERT INTO [dbo].[View_Clients]
(
    [Данные_паспорта],
    [Фамилия],
    [Имя],
    [Отчество],
    [Телефон],
    [Электронная_почта],
    [Дата_рождения],
    [Пол]
)
VALUES
(
    '9999000001',
    N'Тестов',
    N'Тест',
    N'Тестович',
    '+79990000001',
    'test@example.com',
    '2000-01-01',
    N'Мужской'
);
GO

SELECT *
FROM [dbo].[View_Clients]
WHERE [Данные_паспорта] = '9999000001';
GO

-- ПРОВЕРКА УДАЛЕНИЯ ЗАПИСИ ЧЕРЕЗ ПРЕДСТАВЛЕНИЕ DELETE
USE TourismAgency;
GO

DELETE FROM [dbo].[View_Clients]
WHERE [Данные_паспорта] = '9999000001';
GO

SELECT *
FROM [dbo].[View_Clients]
WHERE [Данные_паспорта] = '9999000001';
GO