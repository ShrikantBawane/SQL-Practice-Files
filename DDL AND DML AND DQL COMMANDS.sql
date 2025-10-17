
-- DDL Commands 

CREATE DATABASE bcd;           -- for creating the database

CREATE TABLE T2(S_NAME VARCHAR(20),MARATHI_MARKS INT);     -- for creating table inside database

RENAME TABLE t2 TO T3;       -- for renaming table from table t2 to t3

ALTER TABLE T3
ADD HINDI_MARKS INT,
ADD ENGLISH_MARKS INT;     -- for adding column hindi_marks and english_marks in table t3

DESC t3;                   -- for to getting the table structure 

ALTER TABLE t3 
ADD MATH_MARKS INT AFTER S_NAME;   -- for adding column math_marks after column s_name

DESC t3;                   -- for to getting the table structure

ALTER TABLE t3
ADD HISTORY_MARKS INT AFTER HINDI_MARKS;     -- for adding column history marks after column hindi_marks

DESC t3;                      -- for to getting the table structure

ALTER TABLE t3
ADD ROLL_NO INT FIRST;     -- for adding column roll_no at first position

DESC t3;                   -- for to getting the table structure

ALTER TABLE t3
CHANGE S_NAME STUDENT_NAME VARCHAR(20);  -- for changing column name from s_name to student_name

DESC t3;                  -- for to getting the table structure

ALTER TABLE t3
CHANGE ROLL_NO ID INT;       -- for changing column name from roll_no to id

DESC t3;                     -- for to getting the table structure

ALTER TABLE t3
CHANGE HISTORY_MARKS SST_MARKS INT;    -- for changing column name from history_marks to sst_marks

DESC t3;                      -- for to getting the table structure

ALTER TABLE t3
MODIFY MATH_MARKS FLOAT,
MODIFY MARATHI_MARKS FLOAT,
MODIFY HINDI_MARKS FLOAT,
MODIFY SST_MARKS FLOAT,
MODIFY ENGLISH_MARKS FLOAT;   -- for cnanging data type of columns

DESC t3;                      -- for to getting the table structure

ALTER TABLE t3
MODIFY STUDENT_NAME CHAR(15);     -- for changing data type from varchar(20) to char(15)

DESC t3;                      -- for to getting the table structure

ALTER TABLE t3
DROP ID,
DROP SST_MARKS,
DROP MARATHI_MARKS;         -- for to drop columns

DESC t3;                    -- for to getting the table structure

DROP TABLE t3;              -- for to drop table t3

SHOW TABLES;                -- for to getting all table of the selected database

DROP DATABASE bcd;          -- for to drop database bcd

SHOW DATABASES;

---------------------------------------------------------------------------------------------

-- DML COMMANDS AND DQL COMMANDS

DESC mno;                    -- for to getting the table structure

SELECT * FROM mno;         -- for to getting all rows and columns from the table mno

SELECT NAME1, AGE FROM mno;  -- for getting name1 and age column from the table mno

INSERT INTO mno() 
VALUES("EKAJ",25,"PAHUR"),
("MAYUR",23,"SILLOD");        -- for to inserting data to all columns

SELECT * FROM mno;          -- for to getting all rows and columns from the table mno

INSERT INTO mno(NAME1,AGE)  -- for to insert data only in column name1 and age of the table mno
VALUES("SHUBHAM",22),
("SAURABH",21);

SELECT NAME1,AGE FROM mno;    -- for getting all data of column name1 and age from the table mno

SELECT * FROM mno;          -- for to getting all rows and columns from the table mno

UPDATE mno
SET CITY = "BODWAD"
WHERE NAME1 = "SHUBHAM";       -- for update column city to bodwad where name1 is shubham  

SELECT * FROM mno;          -- for to getting all rows and columns from the table mno

UPDATE mno
SET CITY = "MALKAPUR"
WHERE CITY IS NULL;        -- for update city to malkapur where city is null

UPDATE mno
SET AGE = 25
WHERE NAME1 = "RAMESH" OR CITY = "SILLOD";  -- for update age to 25 where name1 is ramesh or city is sillod

UPDATE mno 
SET CITY = "MALKAPUR"
WHERE NAME1 = "DIVYA" AND AGE = 20;  -- for update city to malkapur where name1 is divya and age is 20

SELECT * FROM mno;          -- for to getting all rows and columns from the table mno

DELETE FROM mno
WHERE CITY = "BODWAD" OR NAME1 = "EKAJ"; -- for delete whole row where city is bodwad or name1 is ekaj

SELECT * FROM mno;        -- for to getting all rows and columns from the table mno

DELETE FROM mno
WHERE NAME1 = "XY" AND AGE = 16 AND CITY = "NASHIK"; -- for to delete all row where name1 is xy and age is 16 and city is nashik

SELECT * FROM mno;          -- for to getting all rows and columns from the table mno

