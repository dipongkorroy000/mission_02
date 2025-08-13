-- Active: 1754713590050@@127.0.0.1@5432@ph
SELECT * FROM person2;

ALTER TABLE person2
    ADD COLUMN email VARCHAR(25) DEFAULT 'default@gmail.com' NOT NULL;

INSERT INTO person2 values(1, 'raja', 18);
INSERT INTO person2 values(2, 'raju', 18, 'raju@gmail.com');

ALTER TABLE person2
    DROP COLUMN email;

ALTER TABLE person2
    RENAME COLUMN age to user_age;

ALTER TABLE person2 ALTER COLUMN user_name TYPE VARCHAR(50);


-- First, update any NULL values to a default (e.g., 0 or another appropriate value)
UPDATE person2 SET user_age = 0 WHERE user_age IS NULL;

-- Then, alter the column to set NOT NULL constraint
ALTER TABLE person2
    ALTER COLUMN user_age SET NOT NULL;
    
ALTER TABLE person2
    ALTER COLUMN user_age DROP NOT NULL;

ALTER TABLE person2 
    ADD constraint unique_person2_user_age UNIQUE(user_age);
ALTER TABLE person2 
    DROP constraint unique_person2_user_age;

ALTER TABLE person2
    ADD constraint pk_person2_user_id PRIMARY KEY(id);

TRUNCATE TABLE person2;

DROP TABLE person;
DROP TABLE person2;
DROP TABLE person3;
DROP TABLE person4;



