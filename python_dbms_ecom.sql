create database student_exam_analyzer;
create database python_dbms_ecom;
use python_dbms_ecom;

create table user(
	id int primary key auto_increment,
    name varchar(90) ,
    email varchar(90) not null unique,
    password varchar(90) not null,
    date timestamp default now()
);

alter table user add role enum("admin","customer","deler","delevery") default "customer";

desc user;
insert into user(name,email,password,role) value("admin","admin@gmail.com","admin123","admin");
insert into user(name,email,password) value("user1","user1@gmail.com","user123");
select * from user;	