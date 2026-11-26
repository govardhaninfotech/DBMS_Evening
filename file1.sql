use dbms_evening;

create table user(
	id int,
    name varchar(90),
    email varchar(80),
    password varchar(90)
	);
    
show tables;

desc user;

insert into user(name,email,password) values("raj","raj@gmail.com","raj@123");

insert into user values(1,"raj","raj@gmail.com","raj@123"),
						(1,"raj","raj@gmail.com","raj@123"),
						(1,"raj","raj@gmail.com","raj@123"),
						(1,"raj","raj@gmail.com","raj@123");

select email,password from user;

select * from user;