SHOW GRANTS;

SHOW GRANTS FOR 'dev'@'localhost';
drop database database1;
create database database1;
use database1;

SELECT * FROM database1.user_privileges WHERE grantee = '"sumit"@"localhost"';
SELECT * FROM database1.demo WHERE name = '"sumit"@"localhost"';

SELECT * FROM database1.user_privileges WHERE grantee = '"aditya"@"localhost"';


SELECT CURRENT_USER();


create table demo(
	id int,
    name varchar(20));

create database mydatabase;
use mydatabase;
use database2;
-- create user
CREATE USER 'dev'@'localhost' IDENTIFIED BY 'password';
CREATE USER 'aditya'@'localhost' IDENTIFIED BY 'password';

-- drop user
DROP USER 'dhruv'@'localhost';


-- grant permission to user
GRANT ALL PRIVILEGES ON mydatabase.* TO 'dev'@'localhost';
GRANT ALL PRIVILEGES ON database1.* TO 'dhruv'@'localhost';
GRANT ALL PRIVILEGES ON database1.* TO 'aditya'@'localhost';
GRANT ALL PRIVILEGES ON mydatabase.* TO 'aditya'@'localhost';

-- change password
ALTER USER 'dev'@'localhost' IDENTIFIED BY 'new_password';

-- revoke the previleges
REVOKE SELECT,create, INSERT ON mydatabase.* FROM 'dev'@'localhost';
REVOKE update ON mydatabase.* FROM 'dev'@'localhost';
REVOKE SELECT, INSERT ON database1.* FROM 'dhruv'@'localhost';
REVOKE SELECT, INSERT,create,drop ON database1.* FROM 'aditya'@'localhost';

-- show grants
SHOW GRANTS FOR 'dev'@'localhost';
SHOW GRANTS FOR 'dhruv'@'localhost';
SHOW GRANTS FOR 'aditya'@'localhost';
FLUSH PRIVILEGES;


-- Checking All Users in MySQL Workbench
SELECT user, host FROM mysql.user;

drop user infoschema;

create table demo(
	id int,
    name varchar(20)
    );
drop table demo;    
insert into demo values(1,"raj");
select *  from demo;

-- Here's a detailed explanation of the provided SQL queries and commands:

-- ---

-- ### **User and Privilege Management in MySQL**
-- #### 1. **Displaying Grants**
-- - **`SHOW GRANTS;`**  	
--   Displays the grants for the current user.

-- - **`SHOW GRANTS FOR 'root'@'localhost';`**  
--   Displays the specific privileges of the `root` user from the `localhost`.

-- ---

-- #### 2. **Checking User Privileges**
-- - **`SELECT * FROM information_schema.user_privileges WHERE grantee = CONCAT('"', CURRENT_USER(), '"');`**  
--   Retrieves privileges for the currently logged-in user from the `INFORMATION_SCHEMA` database.

-- - **`SELECT * FROM information_schema.user_privileges WHERE grantee = '"root"@"localhost"';`**  
--   Retrieves privileges for the `root` user specifically.

-- ---

-- #### 3. **Viewing the Current User**
-- - **`SELECT CURRENT_USER();`**  
--   Shows the currently authenticated user in the session. Useful for checking the account being used.

-- ---

-- #### 4. **Creating a Database**
-- - **`CREATE DATABASE mydatabase;`**  
--   Creates a new database named `mydatabase`.

-- ---

-- #### 5. **User Management**
-- - **`CREATE USER 'sumit'@'localhost' IDENTIFIED BY 'password';`**  
--   Creates a new user `sumit` with access limited to the local machine (`localhost`) and sets the password to `'password'`.

-- ---

-- #### 6. **Granting Privileges**
-- - **`GRANT ALL PRIVILEGES ON mydatabase.* TO 'sumit'@'localhost';`**  
--   Grants all privileges (like SELECT, INSERT, UPDATE, DELETE) on the `mydatabase` database to `sumit` for operations performed from `localhost`.

-- ---

-- #### 7. **Changing User Password**
-- - **`ALTER USER 'sumit'@'localhost' IDENTIFIED BY 'new_password';`**  
--   Changes the password for the user `sumit` to `new_password`.

-- ---

-- #### 8. **Revoking Privileges**
-- - **`REVOKE SELECT, INSERT ON mydatabase.* FROM 'sumit'@'localhost';`**  
--   Revokes the `SELECT` and `INSERT` privileges on the `mydatabase` database for `sumit`.

-- ---

-- #### 9. **Viewing User Grants**
-- - **`SHOW GRANTS FOR 'sumit'@'localhost';`**  
--   Displays all granted privileges for the `sumit` user from `localhost`.

-- ---

-- ### **Checking All Users in MySQL Workbench**
-- To view all users in MySQL:

-- 1. **Querying the MySQL User Table**
--    ```sql
--    SELECT user, host FROM mysql.user;
--    ```
--    - This retrieves a list of all MySQL users along with the hosts they can connect from.

-- 2. **Steps in MySQL Workbench:**
--    - Open **MySQL Workbench**.
--    - Go to the **SQL Editor** and execute the above query to see all users.
--    - Alternatively:
--      - Go to the **Navigator** panel.
--      - Expand the **Users and Privileges** section under the connected server to view all users and their configurations.

-- ---

-- Let me know if you need further assistance!



