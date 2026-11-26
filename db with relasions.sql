use dbms_evening_2;

desc coures;
desc students;
desc payments;
alter table teachers modify phone bigint;
desc teachers;

insert into coures(name,fees,duration) values("python","100",60);
insert into coures(name,fees,duration,t_id) values("dbms","150",30,2);
insert into coures(name,fees,duration,t_id) values("html","150",30,2);
insert into coures(name,fees,duration) values("java","150",30);
delete from coures where c_id = 2;
update coures set t_id = 1 where c_id = 1;
select * from coures;

insert into teachers(name,email,phone) values("yogesh sir","yogesh@gmail.com",9879131393);
insert into teachers(name,email,phone) values("kishan sir","kishan@gmail.com",9988775454);
insert into teachers(name,email,phone) values("dhruv","d@gmail.com",9988775499);
select * from teachers;

insert into students(name,email,phone,c_id) values("krishna","krishna123@gmail.com",9983737666,3);
alter table students modify phone bigint;
select * from students;

insert into payments(trans_id,amout) value("2233444",150);
select * from payments;


select * 
	from students s
    full join coures c
		on s.c_id = c.c_id;