------- module 9.5 ----

-- Active: 1754713590050@@127.0.0.1@5432@ph
CREATE Table "user"(
    id SERIAL PRIMARY Key,
    username VARCHAR(25) NOT NULL
)

CREATE TABLE post(
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    user_id INTEGER REFERENCES "user"(id)
)

---- on delete CASCADE --- type -1 delete 
-- CREATE TABLE post(
--     id SERIAL PRIMARY KEY,
--     title TEXT NOT NULL,
--     user_id INTEGER REFERENCES "user"(id) on delete CASCADE
-- )

---- on delete set null --- type -2 null
-- CREATE TABLE post(
--     id SERIAL PRIMARY KEY,
--     title TEXT NOT NULL,
--     user_id INTEGER REFERENCES "user"(id) on delete set NULL
-- )

---- on delete set null --- type -2 default
-- CREATE TABLE post(
--     id SERIAL PRIMARY KEY,
--     title TEXT NOT NULL,
--     user_id INTEGER REFERENCES "user"(id) on delete set DEFAULT DEFAULT 2
-- )


ALTER TABLE post alter COLUMN user_id set NOT NULL

INSERT INTO "user" (username) VALUES ('akash'), ('batash'), ('sagor'), ('nodi')

INSERT INTO post(title, user_id) VALUES ('Enjoying a sunny day with Akash!', 2),('Batash jush shared an amazing recipe!', 1), ('Exploring adventures with sagor!', 4),('Nodi s wisdom always leaves me inspired!', 4) 



SELECT * FROM "user";

-- DROP TABLE "user";

SELECT * FROM post 

-- DROP TABLE post 

-- INSERT INTO post (title, user_id) VALUES ('test', NULL)


--- inserting a post with a valid user ID
--- Attempting to insert a post without specifying a user ID

-- DELETE FROM "user" WHERE id = 4


--- Deletion constraint on DELETE user
--- Cascading Deletion -> ON DELETE CASCADE
--- Setting NULL -> ON DELETE SET NULL
--- Restrict Deletion -> ON DELETE RESTRICT / ON DELETE NO ACTION (default)
--- Set Default value -> ON DELETE SET DEFAULT



--------- module 9.6 ------

SELECT * FROM post
JOIN "user" ON post.user_id = "user".id

SELECT title, username FROM post
JOIN "user" ON post.user_id = "user".id

---- short hand post->p and "user"->u
SELECT * FROM post p
JOIN "user" u ON p.user_id = u.id;

--- alternative - as
SELECT * FROM post as p
JOIN "user" as u ON p.user_id = u.id;

--- alternative - left table and right table matched data showing---> INNER JOIN--
SELECT * FROM post as p
INNER JOIN "user" as u ON p.user_id = u.id

------- module 9.7 ------

SELECT * FROM "user"
JOIN post ON post.user_id = "user".id;

SELECT * FROM post as p
INNER JOIN "user" as u ON p.user_id = u.id

INSERT INTO post (id, title, user_id) VALUES
(5, 'this is a post test title', NULL)

----- left table all data show but right table all data not showing---> LEFT JOIN--

-- post left 
SELECT * FROM post as p 
    LEFT JOIN "user" as u ON p.user_id = u.id;

--- alternative , LEFT JOIN = LEFT OUTER JOIN
SELECT * FROM post as p 
    LEFT OUTER JOIN "user" as u ON p.user_id = u.id;

-- user left 
SELECT * FROM "user" as u 
    LEFT JOIN post as p ON p.user_id = u.id;

----- left table all data not showing but right table all data showing---> RIGHT JOIN--

-- user right
SELECT * FROM post as p 
    RIGHT JOIN "user" as u ON p.user_id = u.id;

--- alternative , RIGHT JOIN = RIGHT OUTER JOIN
SELECT * FROM post as p 
    RIGHT OUTER JOIN "user" as u ON p.user_id = u.id;

-- post right
SELECT * FROM "user" as u 
    RIGHT JOIN post as p ON p.user_id = u.id;

------- module 9.8 -----

---- left table and right table all data showing---> FULL JOIN--

SELECT * FROM "user" as u 
    FULL JOIN post as p ON p.user_id = u.id;

-- alternative -- FULL JOIN -> FULL OUTER JOIN 
SELECT * FROM "user" as u 
    FULL OUTER JOIN post as p ON p.user_id = u.id;




