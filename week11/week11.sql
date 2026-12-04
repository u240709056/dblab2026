SELECT * FROM denormalized;

# Disabled
LOAD DATA
INFILE "/home/student/denormalized.csv"
INTO TABLE denormalized
COLUMNS TERMINATED BY ';';

SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE "secure_file_priv";

# Disabled again :(
LOAD DATA LOCAL INFILE '/home/student/denormalized.csv'
INTO TABLE denormalized
COLUMNS TERMINATED BY ';';

SELECT * FROM denormalized;

SELECT DISTINCT movie_id, title, ranking, rating, year, votes, oscars, budget
FROM denormalized;

INSERT INTO movies
SELECT DISTINCT movie_id, title, ranking, rating, year, votes, oscars, budget
FROM denormalized;

SELECT * FROM movies;