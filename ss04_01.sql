create table students (
	id serial primary key,
	name varchar(50),
	age int,
	major varchar(50),
	gpa decimal(3,2)
);
insert into students(name,age,major,gpa)
values ('An',20,'CNTT',3.5),
   	   ('Bình',21,'Toán',3.2),
 	   ('Cường',22,'CNTT',3.8),
	   ('Dương', 20, 'Vật lý', 3.0),
	   ('Em', 21, 'CNTT', 2.9);
--1
insert into students(name, age, major, gpa)
values ('Hùng', 23, 'Hóa học', 3.4);
--2
update students
set gpa=3.6
where name='Bình';
--3
delete from students 
where gpa<3.0;
--4
select name, major from students 
order by gpa desc
--5
select name from students
where major='CNTT' limit 1;
--6
select id, name, age, major, gpa from students
where gpa>=3.0 and gpa<=3.6;
--7
select id, name, age, major, gpa from students 
where name ilike 'c%';
--8
select id, name, age, major, gpa from students
order by name asc limit 3;
select id, name, age, major, gpa from students
limit 3 offset 1;
