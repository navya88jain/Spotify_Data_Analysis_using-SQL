**Spotify Data Analysis using PostgreSQL**

This project contains SQL queries to explore and analyze a Spotify dataset.  
The dataset includes track-level information such as artist, album, streams, views, likes, danceability, energy, and other audio features.

---

## Setup Instructions
1. **Create Database**
   ```sql
   CREATE DATABASE spotifydb;
2. Create Table
Run the provided script to create the spotify table.

3. Import Data
Load your dataset into the spotify table (CSV or other supported format).


## Table Schema

The `spotify` table contains the following columns:

| Column Name        | Data Type     | Description |
|--------------------|--------------|-------------|
| artist             | VARCHAR(255) | Name of the artist |
| track              | VARCHAR(255) | Name of the track |
| album              | VARCHAR(255) | Name of the album |
| album_type         | VARCHAR(50)  | Type of album (single, album, compilation, etc.) |
| danceability       | FLOAT        | How suitable a track is for dancing (0.0–1.0) |
| energy             | FLOAT        | Energy level of the track (0.0–1.0) |
| loudness           | FLOAT        | Loudness in decibels (dB) |
| speechiness        | FLOAT        | Presence of spoken words (0.0–1.0) |
| acousticness       | FLOAT        | Probability the track is acoustic (0.0–1.0) |
| instrumentalness   | FLOAT        | Likelihood of track being instrumental (0.0–1.0) |
| liveness           | FLOAT        | Measure of audience presence (0.0–1.0) |
| valence            | FLOAT        | Positivity of the track (0.0–1.0) |
| tempo              | FLOAT        | Tempo (BPM) |
| duration_min       | FLOAT        | Track duration in minutes |
| title              | VARCHAR(255) | Video title (e.g., YouTube video title) |
| channel            | VARCHAR(255) | Channel where the track was uploaded |
| views              | FLOAT        | Number of views (YouTube) |
| likes              | BIGINT       | Number of likes (YouTube) |
| comments           | BIGINT       | Number of comments (YouTube) |
| licensed           | BOOLEAN      | Whether the track is licensed |
| official_video     | BOOLEAN      | Whether it is an official video |
| stream             | BIGINT       | Number of streams (Spotify/YouTube) |
| energy_liveness    | FLOAT        | Derived metric (energy × liveness or provided in dataset) |
| most_played_on     | VARCHAR(50)  | Platform where the track was most played (Spotify/YouTube) |


## Queries Included

The SQL file includes the following analyses:

1.Songs with more than 1 billion streams

2.List all albums along with their artists

3.Total comments for licensed tracks

4.Tracks from album type = single

5.Count total number of tracks per artist

6.Average danceability per album

7.Top 5 tracks with highest energy

8.Tracks with views & likes where official video = TRUE

9.Total views per album

10.Tracks streamed more on Spotify than YouTube

11.Top 3 most-viewed tracks per artist (window function)

12.Tracks with liveness score above average

13.Difference between highest & lowest energy in each album (using CTE)


## How to Use

1.Clone or download this repository

2.Open the Spotify Queries.sql file in pgAdmin / SQL client

3.Run queries step by step after creating the database and table and importing data from attached CSV file


## Future Improvements

1.Add visualizations using Power BI / Tableau

2.Automate data import with Python/ETL scripts

3.Expand dataset with more metadata (genres, release dates, etc.)
   

