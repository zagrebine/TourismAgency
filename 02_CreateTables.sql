USE TourismAgency;
GO

-- Клиент
CREATE TABLE [Клиент] (
    [Данные_паспорта] VARCHAR(20) NOT NULL,
    [Фамилия] NVARCHAR(100),
    [Имя] NVARCHAR(100),
    [Отчество] NVARCHAR(100),
    [Телефон] VARCHAR(20),
    [Электронная_почта] VARCHAR(254),
    [Дата_рождения] DATE,
    [Пол] NVARCHAR(20),

    CONSTRAINT [PK_Клиент]
        PRIMARY KEY ([Данные_паспорта])
);
GO

-- Сотрудник
CREATE TABLE [Сотрудник] (
    [ID_сотрудника] INT NOT NULL,
    [Фамилия] NVARCHAR(100) NOT NULL,
    [Имя] NVARCHAR(100) NOT NULL,
    [Отчество] NVARCHAR(100),
    [Должность] NVARCHAR(100) NOT NULL,
    [Телефон] VARCHAR(20),
    [Электронная_почта] VARCHAR(254),

    CONSTRAINT [PK_Сотрудник]
        PRIMARY KEY ([ID_сотрудника])
);
GO

-- Туристическое направление
CREATE TABLE [Туристическое_направление] (
    [ID_направления] INT NOT NULL,
    [Страна] NVARCHAR(100),
    [Город] NVARCHAR(100),
    [Описание] NVARCHAR(MAX),
    [Климат] NVARCHAR(100),

    CONSTRAINT [PK_Туристическое_направление]
        PRIMARY KEY ([ID_направления])
);
GO

-- Аэропорт
CREATE TABLE [Аэропорт] (
    [Код_IATA] VARCHAR(3) NOT NULL,
    [Название] NVARCHAR(200) NOT NULL,
    [Город] NVARCHAR(100) NOT NULL,
    [Страна] NVARCHAR(100) NOT NULL,

    CONSTRAINT [PK_Аэропорт]
        PRIMARY KEY ([Код_IATA])
);
GO

-- Тур
CREATE TABLE [Тур] (
    [ID_тура] INT NOT NULL,
    [Название_тура] NVARCHAR(200) NOT NULL,
    [Дата_начала] DATE NOT NULL,
    [Дата_окончания] DATE NOT NULL,
    [Стоимость] DECIMAL(12,2) NOT NULL,
    [Тип_питания] NVARCHAR(50) NOT NULL,
    [Описание] NVARCHAR(MAX),
    [ID_направления] INT NOT NULL,

    CONSTRAINT [PK_Тур]
        PRIMARY KEY ([ID_тура]),

    CONSTRAINT [CK_Тур_Стоимость]
        CHECK ([Стоимость] >= 0),

    CONSTRAINT [CK_Тур_Даты]
        CHECK ([Дата_окончания] > [Дата_начала]),

    CONSTRAINT [FK_Тур_Туристическое_направление]
        FOREIGN KEY ([ID_направления])
        REFERENCES [Туристическое_направление] ([ID_направления])
);
GO

-- Отель
CREATE TABLE [Отель] (
    [ID_отеля] INT NOT NULL,
    [Название] NVARCHAR(200) NOT NULL,
    [Адрес] NVARCHAR(300) NOT NULL,
    [Количество_звезд] INT NOT NULL,
    [Телефон] VARCHAR(20),
    [Описание] NVARCHAR(MAX),
    [ID_направления] INT NOT NULL,

    CONSTRAINT [PK_Отель]
        PRIMARY KEY ([ID_отеля]),

    CONSTRAINT [CK_Отель_Количество_звезд]
        CHECK ([Количество_звезд] BETWEEN 1 AND 5),

    CONSTRAINT [FK_Отель_Туристическое_направление]
        FOREIGN KEY ([ID_направления])
        REFERENCES [Туристическое_направление] ([ID_направления])
);
GO

-- Номер отеля
CREATE TABLE [Номер_отеля] (
    [ID_отеля] INT NOT NULL,
    [Тип_номера] NVARCHAR(100) NOT NULL,
    [Вместимость] INT NOT NULL,
    [Количество_комнат] INT NOT NULL,
    [Стоимость_за_сутки] DECIMAL(12,2) NOT NULL,
    [Описание] NVARCHAR(MAX),

    CONSTRAINT [PK_Номер_отеля]
        PRIMARY KEY ([ID_отеля], [Тип_номера]),

    CONSTRAINT [CK_Номер_отеля_Вместимость]
        CHECK ([Вместимость] > 0),

    CONSTRAINT [CK_Номер_отеля_Количество_комнат]
        CHECK ([Количество_комнат] > 0),

    CONSTRAINT [CK_Номер_отеля_Стоимость]
        CHECK ([Стоимость_за_сутки] >= 0),

    CONSTRAINT [FK_Номер_отеля_Отель]
        FOREIGN KEY ([ID_отеля])
        REFERENCES [Отель] ([ID_отеля])
);
GO

-- Авиарейс
CREATE TABLE [Авиарейс] (
    [ID_рейса] INT NOT NULL,
    [Номер_вылета] VARCHAR(20) NOT NULL,
    [Дата_вылета] DATE NOT NULL,
    [Время_вылета] TIME,
    [Дата_прибытия] DATE,
    [Время_прибытия] TIME,
    [Статус_рейса] NVARCHAR(50),
    [Код_IATA_аэропорта_отправления] VARCHAR(3) NOT NULL,
    [Код_IATA_аэропорта_прибытия] VARCHAR(3) NOT NULL,

    CONSTRAINT [PK_Авиарейс]
        PRIMARY KEY ([ID_рейса]),

    CONSTRAINT [FK_Авиарейс_Аэропорт_Отправления]
        FOREIGN KEY ([Код_IATA_аэропорта_отправления])
        REFERENCES [Аэропорт] ([Код_IATA]),

    CONSTRAINT [FK_Авиарейс_Аэропорт_Прибытия]
        FOREIGN KEY ([Код_IATA_аэропорта_прибытия])
        REFERENCES [Аэропорт] ([Код_IATA])
);
GO

-- Билет
CREATE TABLE [Билет] (
    [Номер_билета] VARCHAR(30) NOT NULL,
    [Дата_оформления] DATE NOT NULL,
    [Класс_обслуживания] NVARCHAR(50) NOT NULL,
    [Стоимость] DECIMAL(12,2) NOT NULL,
    [Статус_билета] NVARCHAR(50) NOT NULL,
    [Данные_паспорта] VARCHAR(20) NOT NULL,
    [ID_рейса] INT NOT NULL,

    CONSTRAINT [PK_Билет]
        PRIMARY KEY ([Номер_билета]),

    CONSTRAINT [CK_Билет_Стоимость]
        CHECK ([Стоимость] >= 0),

    CONSTRAINT [FK_Билет_Клиент]
        FOREIGN KEY ([Данные_паспорта])
        REFERENCES [Клиент] ([Данные_паспорта]),

    CONSTRAINT [FK_Билет_Авиарейс]
        FOREIGN KEY ([ID_рейса])
        REFERENCES [Авиарейс] ([ID_рейса])
);
GO

-- Бронирование
CREATE TABLE [Бронирование] (
    [Номер_договора] VARCHAR(30) NOT NULL,
    [Дата_бронирования] DATE NOT NULL,
    [Итоговая_стоимость] DECIMAL(12,2) NOT NULL,
    [Статус] NVARCHAR(50) NOT NULL,
    [Данные_паспорта] VARCHAR(20) NOT NULL,
    [ID_сотрудника] INT NOT NULL,
    [ID_тура] INT NOT NULL,

    CONSTRAINT [PK_Бронирование]
        PRIMARY KEY ([Номер_договора]),

    CONSTRAINT [CK_Бронирование_Стоимость]
        CHECK ([Итоговая_стоимость] >= 0),

    CONSTRAINT [FK_Бронирование_Клиент]
        FOREIGN KEY ([Данные_паспорта])
        REFERENCES [Клиент] ([Данные_паспорта]),

    CONSTRAINT [FK_Бронирование_Сотрудник]
        FOREIGN KEY ([ID_сотрудника])
        REFERENCES [Сотрудник] ([ID_сотрудника]),

    CONSTRAINT [FK_Бронирование_Тур]
        FOREIGN KEY ([ID_тура])
        REFERENCES [Тур] ([ID_тура])
);
GO

-- Состав бронирования
CREATE TABLE [Состав_бронирования] (
    [Номер_договора] VARCHAR(30) NOT NULL,
    [Данные_паспорта] VARCHAR(20) NOT NULL,

    CONSTRAINT [PK_Состав_бронирования]
        PRIMARY KEY ([Номер_договора], [Данные_паспорта]),

    CONSTRAINT [FK_Состав_бронирования_Бронирование]
        FOREIGN KEY ([Номер_договора])
        REFERENCES [Бронирование] ([Номер_договора]),

    CONSTRAINT [FK_Состав_бронирования_Клиент]
        FOREIGN KEY ([Данные_паспорта])
        REFERENCES [Клиент] ([Данные_паспорта])
);
GO

-- Тур-Отель
CREATE TABLE [Тур_Отель] (
    [ID_тура] INT NOT NULL,
    [ID_отеля] INT NOT NULL,

    CONSTRAINT [PK_Тур_Отель]
        PRIMARY KEY ([ID_тура], [ID_отеля]),

    CONSTRAINT [FK_Тур_Отель_Тур]
        FOREIGN KEY ([ID_тура])
        REFERENCES [Тур] ([ID_тура]),

    CONSTRAINT [FK_Тур_Отель_Отель]
        FOREIGN KEY ([ID_отеля])
        REFERENCES [Отель] ([ID_отеля])
);
GO

-- Тур-Авиарейс
CREATE TABLE [Тур_Авиарейс] (
    [ID_тура] INT NOT NULL,
    [ID_рейса] INT NOT NULL,

    CONSTRAINT [PK_Тур_Авиарейс]
        PRIMARY KEY ([ID_тура], [ID_рейса]),

    CONSTRAINT [FK_Тур_Авиарейс_Тур]
        FOREIGN KEY ([ID_тура])
        REFERENCES [Тур] ([ID_тура]),

    CONSTRAINT [FK_Тур_Авиарейс_Авиарейс]
        FOREIGN KEY ([ID_рейса])
        REFERENCES [Авиарейс] ([ID_рейса])
);
GO
