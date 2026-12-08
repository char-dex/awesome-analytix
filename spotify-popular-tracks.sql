/*
COMPANY: Spotify


Suppose you are a data analyst working for Spotify (a music streaming service company) . Your company is interested in analyzing user engagement with playlists and wants to identify the most popular tracks among all the playlists.

Write an SQL query to find the top 2 most popular tracks based on number of playlists they are part of. 

Your query should return the top 2 track ID along with total number of playlist they are part of , sorted by the same and  track id in descending order , Please consider only those playlists which were played by at least 2 distinct users.

 

Table: playlists
+---------------+--------------+
| COLUMN_NAME   | DATA_TYPE    |
+---------------+--------------+
| playlist_id   | int          |
| playlist_name | varchar(15) |
+---------------+--------------+
Table: playlist_tracks
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| playlist_id | int       |
| track_id    | int       |
+-------------+-----------+
Table: playlist_plays
+-------------+------------+
| COLUMN_NAME | DATA_TYPE  |
+-------------+------------+
| playlist_id | int        |
| user_id     | varchar(2) |
+-------------+------------+
*/

-- we filter playlist that were played by at least 2 distinct users
WITH playlistWithAtLeastTwoUsers AS
(
	SELECT
		playlist_id
	FROM playlist_plays
	GROUP BY playlist_id
	HAVING COUNT(DISTINCT user_id) >= 2
)

-- we get popular tracks
SELECT
	t2.track_id,
	COUNT(DISTINCT t2.playlist_id) AS no_of_playlist
FROM playlistWithAtLeastTwoUsers t1
INNER JOIN playlist_tracks t2
ON t1.playlist_id = t2.playlist_id
GROUP BY t2.track_id
ORDER BY no_of_playlist DESC
LIMIT 2;