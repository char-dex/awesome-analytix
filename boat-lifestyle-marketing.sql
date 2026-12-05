/*
COMPANY: Boat Lifestyle


boAt Lifestyle is focusing on influencer marketing to build and scale their brand. They want to partner with power creators for their upcoming campaigns. The creators should satisfy below conditions to qualify:

 

1- They should have 100k+ followers on at least 2 social media platforms and
2- They should have at least 50k+ views on their latest YouTube video.
Write an SQL to get creator id and name satisfying above conditions.

 

Table: creators
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| id          | int         |
| name        | varchar(10) |
| followers   | int         |
| platform    | varchar(10) |
+-------------+-------------+
Table: youtube_videos
+--------------+-----------+
| COLUMN_NAME  | DATA_TYPE |
+--------------+-----------+
| id           | int       |
| creator_id   | int       |
| publish_date | date      |
| views        | int       |
+--------------+-----------+
*/

-- we get creators with 100k+ followers on at least 2 social media platforms
WITH creatorsWithFollowers AS
(
	SELECT
		id,
		name
	FROM creators
	WHERE followers > 100000
	GROUP BY id, name
	HAVING COUNT(DISTINCT platform) >= 2
),

-- we rank the videos based on date most recent to older
creatorVideosRanked AS
(
	SELECT
		creator_id,
		views,
		ROW_NUMBER() OVER(
			PARTITION BY 
				creator_id
			ORDER BY publish_date DESC
		) AS rnk
	FROM youtube_videos
)

SELECT
	t1.id,
	t1.name
FROM creatorsWithFollowers t1
INNER JOIN creatorVideosRanked t2
ON t1.id = t2.creator_id
WHERE 
	t2.rnk <= 1 
	AND t2.views >= 50000