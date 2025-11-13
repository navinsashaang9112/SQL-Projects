#TEMP tables in SQl are used fro creating temproary tables and they usually last as long as the session we are functioning with.
USE parks_and_recreation;

CREATE temporary table favourite_movies_list
( first_name varchar(50),
  last_name varchar(50),
  movie_name varchar(100)
);

INSERT INTO favourite_movies_list
VALUES ('Navin' , 'Sashaang' , 'The lord of the rings');

SELECT * 
FROM favourite_movies_list;

