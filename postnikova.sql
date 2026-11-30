
DROP TABLE IF EXISTS zanistost_puti CASCADE;
DROP TABLE IF EXISTS puti CASCADE;

-- 1. Создаем главную таблицу "Пути" (puti)
CREATE TABLE puti (
    depot_number INTEGER NOT NULL,           -- номер депо
    track_number INTEGER NOT NULL,           -- номер пути
    purpose TEXT NOT NULL,                   -- назначение
    track_length NUMERIC NOT NULL,           -- длина пути (дробное число)
    track_clear BOOLEAN NOT NULL,            -- путь свободен
    track_electrified BOOLEAN NOT NULL,      -- путь электрифицирован
    PRIMARY KEY (depot_number, track_number) -- составной первичный ключ
);

-- 2. Создаем зависимую таблицу "Занятость путей" (zanistost_puti)
CREATE TABLE zanistost_puti (
    depot INTEGER NOT NULL,                  -- номер депо (как у вас в конструкторе)
    track_number INTEGER NOT NULL,           -- номер пути
    date_time_arrival TIMESTAMP WITH TIME ZONE NOT NULL, -- дата и время заезда
    date_time_exit TIMESTAMP WITH TIME ZONE NOT NULL,    -- дата и время выезда
    number_tram TEXT NOT NULL,               -- номер трамвая
    dop_inf TEXT,                            -- дополнительная информация
    PRIMARY KEY (depot, track_number, date_time_arrival),
    
    -- Настройка ссылочной целостности (внешний ключ) с каскадами:
    CONSTRAINT fk_zanistost_puti 
        FOREIGN KEY (depot, track_number) 
        REFERENCES puti (depot_number, track_number) 
        ON UPDATE CASCADE 
        ON DELETE CASCADE
);

-- 3. Заполняем таблицу "Пути" (10 записей)
INSERT INTO puti (depot_number, track_number, purpose, track_length, track_clear, track_electrified) VALUES
(1, 1, 'Пассажирский', 150.5, true, true),
(1, 2, 'Грузовой', 200.0, false, true),
(1, 3, 'Отстой', 100.0, true, false),
(1, 4, 'Ремонтный', 120.0, true, true),
(1, 5, 'Пассажирский', 150.0, false, true),
(2, 1, 'Пассажирский', 160.0, true, true),
(2, 2, 'Грузовой', 210.0, true, false),
(2, 3, 'Отстой', 90.0, false, false),
(2, 4, 'Ремонтный', 130.0, true, true),
(2, 5, 'Пассажирский', 140.0, true, true);

-- 4. Заполняем таблицу "Занятость путей" (10 записей)
INSERT INTO zanistost_puti (depot, track_number, date_time_arrival, date_time_exit, number_tram, dop_inf) VALUES
(1, 1, '2023-10-01 08:00:00+03', '2023-10-01 10:00:00+03', '1001', 'Плановый выход'),
(1, 2, '2023-10-01 09:00:00+03', '2023-10-01 11:30:00+03', '1002', 'Груз'),
(1, 3, '2023-10-01 07:00:00+03', '2023-10-01 18:00:00+03', '1003', 'Отстой'),
(1, 4, '2023-10-01 12:00:00+03', '2023-10-01 14:00:00+03', '1004', 'Ремонт'),
(1, 5, '2023-10-01 13:00:00+03', '2023-10-01 15:00:00+03', '1005', 'Пассажиры'),
(2, 1, '2023-10-02 08:00:00+03', '2023-10-02 10:00:00+03', '2001', 'Плановый выход'),
(2, 2, '2023-10-02 09:00:00+03', '2023-10-02 11:00:00+03', '2002', 'Груз'),
(2, 3, '2023-10-02 07:00:00+03', '2023-10-02 19:00:00+03', '2003', 'Отстой'),
(2, 4, '2023-10-02 12:00:00+03', '2023-10-02 14:00:00+03', '2004', 'Ремонт'),
(2, 5, '2023-10-02 13:00:00+03', '2023-10-02 15:00:00+03', '2005', 'Пассажиры');