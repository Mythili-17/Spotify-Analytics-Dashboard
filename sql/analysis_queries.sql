SHOW DATABASES;
CREATE DATABASE spotify_analytics;
USE spotify_analytics;
USE spotify_analytics;

SELECT COUNT(*) AS total_tracks
FROM spotify_tracks;

SELECT *
FROM spotify_tracks
LIMIT 5;

select track_name , popularity from spotify_tracks order by popularity desc limit 10;

select avg(popularity) as avg_popularity from spotify_tracks;

select track_genre , round(avg(popularity) ,2) as avg_popularity from spotify_tracks group by track_genre order by avg_popularity desc limit 10;

select explicit , round(avg(popularity) ,4) as avg_popularity from spotify_tracks group by explicit 	;

select track_genre , count(*) as total_songs from spotify_tracks group by track_genre having count(*) > 1000 order by total_songs ;


SELECT
    CASE
        WHEN popularity < 40 THEN 'Low'
        WHEN popularity < 70 THEN 'Medium'
        ELSE 'High'
    END AS popularity_group,
    COUNT(*) AS total_songs
FROM spotify_tracks
GROUP BY
    CASE
        WHEN popularity < 40 THEN 'Low'
        WHEN popularity < 70 THEN 'Medium'
        ELSE 'High'
    END;
    
    
select max(popularity) as max_popularity , min(popularity) as min_popularity from spotify_tracks;

SELECT
    track_name,
    artists,
    popularity,
    explicit
FROM spotify_tracks
WHERE popularity > 80
AND explicit = 1
LIMIT 20;

SELECT
    artists,
    ROUND(AVG(popularity),2) AS avg_popularity,
    COUNT(*) AS total_songs
FROM spotify_tracks
GROUP BY artists
HAVING COUNT(*) >= 5
ORDER BY avg_popularity  DESC
LIMIT 10;

select track_genre , avg(popularity) as avg_popularity from spotify_tracks 
group by track_genre 
order by avg_popularity desc limit 10;

select track_genre , count(*) as total_songs from spotify_tracks group by track_genre order by total_songs desc limit 10;

SELECT
    explicit,
    ROUND(AVG(popularity),2) AS avg_popularity
FROM spotify_tracks
GROUP BY explicit;

