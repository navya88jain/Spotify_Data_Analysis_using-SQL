-- Working with Spotify Database

--Create Db
CREATE Database spotifydb;

-- create table spotify to import data set
DROP TABLE IF EXISTS spotify;
CREATE TABLE spotify (
    artist VARCHAR(255),
    track VARCHAR(255),
    album VARCHAR(255),
    album_type VARCHAR(50),
    danceability FLOAT,
    energy FLOAT,
    loudness FLOAT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    duration_min FLOAT,
    title VARCHAR(255),
    channel VARCHAR(255),
    views FLOAT,
    likes BIGINT,
    comments BIGINT,
    licensed BOOLEAN,
    official_video BOOLEAN,
    stream BIGINT,
    energy_liveness FLOAT,
    most_played_on VARCHAR(50)
);

-- Queries

--Q1. Songs with more than 1 billion streams

SELECT * FROM spotify
WHERE stream>1000000000 ;

--Q2. List all albums along with their artist

SELECT 
	DISTINCT album, artist
FROM spotify
ORDER BY album;

--Q3. Get the total number of comments for tracks where licensed = TRUE.

SELECT
	SUM(comments)
FROM spotify
WHERE licensed = 'true';

--Q4. Find all tracks that belong to the album type single.

SELECT * FROM spotify
WHERE album_type ILIKE 'single';

--Q5. Count the total number of tracks by each artist.

SELECT 
	artist, --1
	COUNT(*) AS Total_number_of_tracks FROM spotify --2
GROUP BY artist
ORDER BY 2;

--Q6. Calculate the average danceability of tracks in each album.

SELECT album, AVG(Danceability)
FROM spotify
GROUP BY album;

--Q7. Find the top 5 tracks with the highest energy values.

SELECT track, AVG(energy) FROM spotify
group by 1
ORDER BY 2 DESC
LIMIT 5;

--Q8. List all tracks along with their views and likes where official_video = TRUE.

SELECT 
	track, 
	SUM(views) as VIEWS,
	SUM(likes) as LIKES
FROM spotify
WHERE  official_video = TRUE
GROUP BY 1
ORDER BY 2 DESC;

--Q9. For each album, calculate the total views of all associated tracks.

SELECT 
	album,
	track,
	SUM(views)
FROM spotify
GROUP BY 1,2
ORDER BY 3 DESC;

--Q10. Retrieve the track names that have been streamed on Spotify more than YouTube.

SELECT * FROM
(Select
	track,
	--most_played_on,
	COALESCE(SUM(CASE WHEN most_played_on='Spotify' THEN stream END),0) as streams_on_spotify,
	COALESCE(SUM(CASE WHEN most_played_on='Youtube' THEN stream END),0) as streams_on_youtube
FROM spotify
GROUP BY 1) as T1
WHERE
	streams_on_spotify > streams_on_youtube
	AND
	streams_on_youtube<>0;


--Q11. Find the top 3 most-viewed tracks for each artist using window functions.

SELECT * FROM
(
SELECT 
	artist,
	track,
	SUM(views) AS Total_views,
	DENSE_RANK() OVER(PARTITION BY artist ORDER BY SUM(views) DESC) as rank
FROM spotify
GROUP BY 1,2
ORDER BY 1,3 DESC
)
WHERE rank <= 3;

--Q12. Write a query to find tracks where the liveness score is above the average.

Select track,artist,liveness AS Tracks_with_liveness_score_above_average
FROM spotify
WHERE liveness > (SELECT AVG(liveness) FROM spotify);


--Q13. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.

WITH energylevel
AS
(
SELECT 
	album ,
	MAX(energy) as MAX_ENERGY,
	MIN(energy) as MIN_ENERGY
FROM spotify
GROUP BY 1
)
SELECT 
	album,
	MAX_ENERGY - MIN_ENERGY AS energy_difference
FROM energylevel;
