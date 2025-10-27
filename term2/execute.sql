--データを抽出する

/*
1.よく見られているエピソードを知りたいです。
エピソード視聴数トップ3のエピソードタイトルと視聴数を取得してください
*/

--エピソード視聴数 = エピソードの番組枠での視聴数の合計とする
SELECT
    SUM(schedules.views) AS epi_views,
    episodes.name
FROM
    schedules
    INNER JOIN episodes ON schedules.epi_id = episodes.id
GROUP BY
    schedules.epi_id
ORDER BY
    epi_views DESC
LIMIT
    3;

/*
2.よく見られているエピソードの番組情報やシーズン情報も合わせて知りたいです。
エピソード視聴数トップ3の番組タイトル、シーズン数、エピソード数、エピソードタイトル、視聴数を取得してください
*/
SELECT
    programs.name AS prog_name,
    episodes.season,
    episodes.episode,
    episodes.name AS epi_name,
    SUM(schedules.views) AS views
FROM
    schedules
    INNER JOIN programs ON schedules.prog_id = programs.id
    INNER JOIN episodes ON schedules.epi_id = episodes.id
GROUP BY
    episodes.id
ORDER BY
    views DESC
LIMIT
    3;

/*
3.本日の番組表を表示するために、本日、どのチャンネルの、何時から、何の番組が放送されるのかを知りたいです。
本日放送される全ての番組に対して、チャンネル名、放送開始時刻(日付+時間)、放送終了時刻、シーズン数、エピソード数、エピソードタイトル、エピソード詳細を取得してください。
なお、番組の開始時刻が本日のものを本日放送される番組とみなすものとします
*/
SELECT
    channels.name AS chan_name,
    schedules.date AS start_time,
    schedules.date + INTERVAL episodes.time MINUTE AS end_time,
    episodes.season,
    episodes.episode,
    episodes.name AS epi_name,
    episodes.details AS epi_details
FROM
    schedules
    INNER JOIN channels ON schedules.chan_id = channels.id
    INNER JOIN episodes ON schedules.epi_id = episodes.id
WHERE
    DATE(schedules.date) = CURDATE();

/*
4.ドラマというチャンネルがあったとして、ドラマのチャンネルの番組表を表示するために、本日から一週間分、何日の何時から何の番組が放送されるのかを知りたいです。
ドラマのチャンネルに対して、放送開始時刻、放送終了時刻、シーズン数、エピソード数、エピソードタイトル、エピソード詳細を本日から一週間分取得してください
*/
SELECT
    schedules.date AS start_time,
    schedules.date + INTERVAL episodes.time MINUTE AS end_time,
    episodes.season,
    episodes.episode,
    episodes.name AS epi_name,
    episodes.details AS epi_details
FROM
    schedules
    INNER JOIN episodes ON schedules.epi_id = episodes.id
WHERE
    schedules.chan_id = 3
    AND DATE(schedules.date) BETWEEN CURRENT_DATE()
    AND DATE_ADD(CURRENT_DATE(), INTERVAL 6 DAY);

/*
5.(advanced) 直近一週間で最も見られた番組が知りたいです。
直近一週間に放送された番組の中で、エピソード視聴数合計トップ2の番組に対して、番組タイトル、視聴数を取得してください
*/
SELECT
    programs.name AS prog_name,
    SUM(schedules.views) AS prog_views
FROM
    schedules
    INNER JOIN programs ON schedules.prog_id = programs.id
WHERE
    DATE(schedules.date) BETWEEN DATE_SUB(CURRENT_DATE(), INTERVAL 6 DAY)
    AND CURRENT_DATE()
GROUP BY
    schedules.prog_id
ORDER BY
    prog_views DESC
LIMIT
    2;

/*
6.(advanced) ジャンルごとの番組の視聴数ランキングを知りたいです。
番組の視聴数ランキングはエピソードの平均視聴数ランキングとします。
ジャンルごとに視聴数トップの番組に対して、ジャンル名、番組タイトル、エピソード平均視聴数を取得してください。
*/
--わかりやすくするために同じジャンルの別番組を追加
INSERT INTO
    programs (name, details, genre_id)
VALUES
    ("鬼滅の刃", "いっぱい鬼倒す", 2),
    ("ナイトニュース", "今日何があったかいち早くお届け", 1);

INSERT INTO 
    episodes (name, details, season, episode, time, date, prog_id)
VALUES
    ("エピソード1　残酷", "家に帰ると家族が絶命していた", 1, 1, 23, "2019-04-06", 6),
    ("エピソード2　育手・鱗滝左近次", "いきなりビンタしてきた", 1, 2, 23, "2019-04-13", 6),
    ("今日のニュース", "政治、経済、エンタメなど幅広いニュースを今日もお届け", 2025, 9, 60, "2025-10-26", 7),
    ("今日のニュース", "政治、経済、エンタメなど幅広いニュースを今日もお届け", 2025, 10, 60, "2025-10-27", 7);

INSERT INTO
    schedules (chan_id, date, prog_id, epi_id, views)
VALUES
    (1, "2025-10-26 22:00:00", 7, 13, 50000),
    (1, "2025-10-27 22:00:00", 7, 14, 0),
    (2, "2019-04-06 23:15:00", 6, 11, 100000),
    (2, "2019-04-13 23:15:00", 6, 12, 150000);

SELECT
    genre,
    prog_name,
    ROUND(avg_views) AS avg_views
FROM (
    SELECT
        g.name AS genre,
        p.name AS prog_name,
        AVG(s.views) AS avg_views,
        ROW_NUMBER() OVER (PARTITION BY g.id ORDER BY AVG(s.views) DESC) AS ranking
    FROM genres g
    JOIN programs p ON p.genre_id = g.id
    JOIN episodes e ON e.prog_id = p.id
    JOIN schedules s ON s.epi_id = e.id
    WHERE s.date <= NOW()
    GROUP BY p.id
) sub
WHERE ranking = 1;





