----------- module 10.7 ----------

/*
A trigger is a database object in PostgreSQL (and other database management system) that automatically executes a specified set of actions in response to certain database events or conditions.
*/

--- Table-Level Events:
--- INSERT, UPDATE, DELETE, TRUNCATE
--- Database-Level Events
----    Database Startup, Database Shutdown, Connection start and end etd

--- CREATE TRIGGER trigger_name
--- {BEFORE | AFTER | INSTEAD OF} {iNSERT | UPDATE | DELETE | TRUNCATE }
--- ON table_name
--- [FOR EACH ROW]
--- EXECUTE FUNCTION function_name();

CREATE TABLE my_users (
    user_name VARCHAR(50),
    email VARCHAR(100)
)

INSERT INTO my_users Values ('Mezba', 'mezba@gmail.com'), ('Mir', 'mir@gmail.com')

SELECT * FROM my_users;
DROP TABLE my_users;



CREATE TABLE delete_users_audit (
    deleted_user_name VARCHAR(50),
    deleteAt TIMESTAMP
);
DROP Table delete_users_audit;
SELECT * FROM delete_users_audit;


CREATE or REPLACE FUNCTION save_deleted_user()
    RETURNS TRIGGER
    LANGUAGE PLPGSQL
    AS
        $$
            BEGIN
                INSERT INTO delete_users_audit VALUES(OLD.user_name, now());
                RAISE NOTICE 'Deleted user audit log created';
                RETURN OLD;
            END;
        $$;

DROP FUNCTION save_deleted_user()


CREATE or REPLACE Trigger save_deleted_user_trigger
    BEFORE DELETE
        ON my_users
            FOR EACH ROW
                EXECUTE FUNCTION save_deleted_user();



DELETE FROM my_users WHERE user_name = 'Mir'
