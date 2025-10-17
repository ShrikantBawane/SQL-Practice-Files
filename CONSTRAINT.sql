
-- constraint in sql

-- 1 Unique constraint

CREATE TABLE ABC(ID INT UNIQUE,STUDENT_NAME VARCHAR(20) UNIQUE, SUBJECTS VARCHAR(20))  -- Creating unique constraint at the time of table creation

DESC abc;    -- for to getting structure of the table

ALTER TABLE abc
MODIFY SUBJECTS VARCHAR(20) UNIQUE;  -- Creating unique constraint after the table creation

DESC abc;          -- for to getting structure of the table

ALTER TABLE abc
DROP INDEX SUBJECTS;   -- for drop unique constraint 

DESC abc;       -- for to getting structure of the table

-- 2 NOT NULL CONSTRAINT

CREATE TABLE BCD(ID INT NOT NULL, STUDENT_NAME VARCHAR(20),SUBJECTS VARCHAR(20)); -- Creating NOT NULL constraint at the time of table creation

DESC bcd;       -- for to getting structure of the table

ALTER TABLE bcd
MODIFY STUDENT_NAME VARCHAR(20) NOT NULL;  -- creating NOT NULL constraint after the table creation

DESC bcd;      -- for to getting structure of the table

ALTER TABLE bcd
MODIFY STUDENT_NAME VARCHAR(20) NULL;     -- for to drop NOT NULL constraint

DESC bcd;        -- for to getting structure of the table

-- 3 PRIMARY KEY CONSTRAINT

CREATE TABLE DEF(ID INT PRIMARY KEY, STUDENT_NAME VARCHAR(20),SUBJECTS VARCHAR(20));  -- Creating PRIMARY KEY at the time of table creation

DESC def;        -- for to getting structure of the table

ALTER TABLE def
DROP PRIMARY KEY;   -- for to drop PRIMARY KEY 

DESC def;          -- for to getting structure of the table

-- after dropping PRIMARY KEY only UNIQUE get remove after that we have to remove NOT NULL because PRIMARY KEY is a combination of UNIQUE KEY and NOT NULL

ALTER TABLE def
MODIFY ID INT NULL;  -- for dropping NOT NULL     

DESC def;           -- for to getting structure of the table

ALTER TABLE def
MODIFY ID INT PRIMARY KEY;  -- creating PRIMARY KEY after the table creation

DESC def;           -- for to getting structure of the table

-- AUTO INCREMENT IN PRIMARY KEY

CREATE TABLE XYZ(ID INT PRIMARY KEY AUTO_INCREMENT); -- Applying AUTO_INCREMENT at the time of table creation

DESC xyz;       -- for to getting structure of the table

CREATE TABLE JKL(ID INT,STUDENT_NAME VARCHAR(20));  -- for creating table

ALTER TABLE jkl
MODIFY ID INT PRIMARY KEY AUTO_INCREMENT;  -- Applying AUTO_INCREMENT after the table creation

DESC jkl;        -- for to getting structure of the table

-- 4 DEFAULT KEY


CREATE TABLE DFG(ID INT, STUDENT_NAME VARCHAR(20), SUBJECTS VARCHAR(20) NOT NULL DEFAULT "MARATHI");  -- Creating DEFAULT KEY at the time to table creation

DESC dfg;             -- for to getting structure of the table

ALTER TABLE dfg
ALTER SUBJECTS DROP DEFAULT;    -- for dropping DEFAULTKEY

DESC dfg;           -- for to getting structure of the table

ALTER TABLE dfg
MODIFY SUBJECTS VARCHAR(20) NULL;  -- for to drop NOT NULL Constraint      

DESC dfg;              -- for to getting structure of the table

ALTER TABLE dfg
ALTER SUBJECTS SET DEFAULT "MARATHI";     -- creating DEFAULT constraint after the table creation

DESC dfg;                  -- for to getting structure of the table

-- 5 CHECK CONSTRAINT

CREATE TABLE FGH(ID INT, STUDENT_NAME VARCHAR(20), SUBJECTS VARCHAR(20), CONSTRAINT SUB CHECK(SUBJECTS = "MARATHI")); -- Creating CHECK constraint at the time of table creation

DESC fgh;        -- for to getting structure of the table

-- 6 FOREIGN KEY

CREATE TABLE GHI(ID INT PRIMARY KEY, STUDENT_NAME VARCHAR(20), SUBJECTS VARCHAR(20)); -- Creating table having PRIMARY KEY

CREATE TABLE HIJ(ID INT, STUDENT_NAME VARCHAR(20), FOREIGN KEY(ID) REFERENCES ghi(ID));  -- Creating FOREIGN KEY at the time of table creation

DESC ghi;          -- for to getting structure of the table

DESC hij;          -- for to getting structure of the table