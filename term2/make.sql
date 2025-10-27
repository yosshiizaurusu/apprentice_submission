--step2.テーブル構築→データ入力
--データベース作成
CREATE DATABASE internet_tv;

USE internet_tv;

--テーブル作成
CREATE TABLE channels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE genres (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE programs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    details VARCHAR(255),
    genre_id INT,
    FOREIGN KEY (genre_id) REFERENCES genres(id)
);

CREATE TABLE episodes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    details VARCHAR(255),
    season INT,
    episode INT,
    time INT,
    date DATE,
    prog_id INT,
    FOREIGN KEY (prog_id) REFERENCES programs(id)
);

CREATE TABLE schedules (
    chan_id INT,
    date TIMESTAMP,
    prog_id INT,
    epi_id INT,
    views INT DEFAULT 0,
    PRIMARY KEY (chan_id, date),
    FOREIGN KEY (chan_id) REFERENCES channels(id),
    FOREIGN KEY (prog_id) REFERENCES programs(id),
    FOREIGN KEY (epi_id) REFERENCES episodes(id)
);

--データを登録
INSERT INTO
    channels (name)
VALUES
    ('ニュース24'),
    ('アニメステーション'),
    ('ドラマセレクト'),
    ('バラエティチャンネル'),
    ('スポーツライブ');

INSERT INTO
    genres (name)
VALUES
    ('ニュース'),
    ('アニメ'),
    ('ドラマ'),
    ('バラエティ'),
    ('スポーツ');



INSERT INTO
    programs (name, details, genre_id)
VALUES
    ('モーニングニュース', '朝の最新ニュースをお届けします。', 1),
    ('アニメ：ネコ探偵ミケ', '街の事件を解決する猫の探偵アニメ。', 2),
    ('恋するカフェ', '喫茶店を舞台にした恋愛ドラマ。', 3),
    ('お笑いバトル2025', '人気芸人たちが週替わりでバトル！', 4),
    ('世界のサッカーライブ', 'ヨーロッパリーグを生中継。', 5);

INSERT INTO
    episodes (name, details, season, episode, time, date, prog_id)
VALUES
-- モーニングニュース
('最新ニュース・朝刊特集', '国内外の主要ニュースをピックアップ。', 2025, 1, 30, '2025-10-25', 1),
('天気＆交通情報', '気象庁と交通情報センターから最新情報。', 2025, 2, 30, '2025-10-26', 1),

-- アニメ：ネコ探偵ミケ
('第1話　消えた魚屋の金魚', 'ミケが初めての事件に挑む！', 1, 1, 24, '2025-10-20', 2),
('第2話　夜の市場の影', '謎の足跡の正体は！？', 1, 2, 24, '2025-10-26', 2),

-- 恋するカフェ
('第1話　出会いはカフェで', 'カフェ「ルミエール」での偶然の出会い。', 1, 1, 45, '2025-10-15', 3),
('第2話　彼の隠された想い', '常連客の彼に意外な過去が…。', 1, 2, 45, '2025-10-22', 3),

-- お笑いバトル2025
('第1週　ツッコミ王決定戦', '人気芸人が集結！爆笑ステージ。', 1, 1, 60, '2025-10-18', 4),
('第2週　新星コンビ登場', '新人芸人のネタに注目。', 1, 2, 60, '2025-10-25', 4),

-- 世界のサッカーライブ
('欧州リーグ第10節', 'バルセロナ vs ミラノの激戦！', 2025, 10, 120, '2025-10-24', 5),
('欧州リーグ第11節', 'ロンドン vs パリの試合をお届け。', 2025, 11, 120, '2025-10-26', 5);


INSERT INTO schedules (chan_id, date, prog_id, epi_id, views) VALUES
(1, '2025-10-25 07:00:00', 1, 1, 18000),
(1, '2025-10-26 07:00:00', 1, 2, 25000),
(2, '2025-10-21 19:00:00', 2, 3, 27000),   -- 初回放送
(2, '2025-10-28 19:00:00', 2, 3, 0);       -- 再放送予定（未来）
(2, '2025-10-26 19:00:00', 2, 4, 34000),
(3, '2025-10-15 21:00:00', 3, 5, 19000),   -- 初回放送
(3, '2025-10-27 13:00:00', 3, 5, 0),       -- 再放送予定（未来）
(3, '2025-10-26 21:00:00', 3, 6, 22000),
(4, '2025-10-18 22:00:00', 4, 7, 24000),   -- 初回放送
(4, '2025-10-29 22:00:00', 4, 7, 0),       -- 再放送予定（未来）
(4, '2025-10-26 22:00:00', 4, 8, 15000),
(5, '2025-10-24 03:00:00', 5, 9, 37000),
(5, '2025-10-26 03:00:00', 5, 10, 41000);


