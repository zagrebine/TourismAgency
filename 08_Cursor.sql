USE [TourismAgency];
GO


DECLARE @Результат TABLE
(
    [Номер_договора] VARCHAR(30),
    [ФИО_клиента] NVARCHAR(150),
    [Название_тура] NVARCHAR(150),
    [Итоговая_стоимость] DECIMAL(12,2),
    [Статус] NVARCHAR(50)
);

DECLARE
    @Номер_договора VARCHAR(30),
    @ФИО_клиента NVARCHAR(150),
    @Название_тура NVARCHAR(150),
    @Итоговая_стоимость DECIMAL(12,2),
    @Статус NVARCHAR(50);

DECLARE cursor_BookingReport CURSOR LOCAL FAST_FORWARD
FOR
    SELECT
        b.[Номер_договора],
        CONCAT(
            c.[Фамилия], N' ',
            c.[Имя], N' ',
            c.[Отчество]
        ) AS [ФИО_клиента],
        t.[Название_тура],
        b.[Итоговая_стоимость],
        b.[Статус]
    FROM [dbo].[Бронирование] AS b
    JOIN [dbo].[Клиент] AS c
        ON b.[Данные_паспорта] = c.[Данные_паспорта]
    JOIN [dbo].[Тур] AS t
        ON b.[ID_тура] = t.[ID_тура]
    ORDER BY b.[Номер_договора];

OPEN cursor_BookingReport;

FETCH NEXT FROM cursor_BookingReport
INTO
    @Номер_договора,
    @ФИО_клиента,
    @Название_тура,
    @Итоговая_стоимость,
    @Статус;
WHILE @@FETCH_STATUS = 0
BEGIN
    INSERT INTO @Результат
    (
        [Номер_договора],
        [ФИО_клиента],
        [Название_тура],
        [Итоговая_стоимость],
        [Статус]
    )
    VALUES
    (
        @Номер_договора,
        @ФИО_клиента,
        @Название_тура,
        @Итоговая_стоимость,
        @Статус
    );

    FETCH NEXT FROM cursor_BookingReport
    INTO
        @Номер_договора,
        @ФИО_клиента,
        @Название_тура,
        @Итоговая_стоимость,
        @Статус;
END;

CLOSE cursor_BookingReport;
DEALLOCATE cursor_BookingReport;


SELECT
    [Номер_договора],
    [ФИО_клиента],
    [Название_тура],
    [Итоговая_стоимость],
    [Статус]
FROM @Результат
ORDER BY [Номер_договора];
GO
