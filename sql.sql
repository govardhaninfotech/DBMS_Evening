use ml1;
show tables;


desc test1;
select * from test1;
create table dbms11(id int,name varchar(20),age int);
insert into dbms11 values(1,"aaa",11);
select * from dbms11;

delimiter $$
create trigger firsttrigger11 before insert on dbms11
for each row
begin
declare msg_text varchar(20);
if dbms11.age>15 then
set msg_text= "error: age must under 15...!";
end if;
end $$
delimiter ;

DELIMITER $$
CREATE TRIGGER firsttrigger12 BEFORE INSERT ON dbms11
FOR EACH ROW
BEGIN
    DECLARE msg_text VARCHAR(20);
    IF NEW.age > 15 THEN
        SET msg_text = 'error: age must be under 15...!';
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = msg_text;
    END IF;
END $$
DELIMITER ;
