

--	DDL(data definintion language) Commands 
--	(create, alter, drop, truncate)

-- DML(data manipulation language) Commands
-- select, insert, update, delete

-- DCL(data control language) commands
-- grant, revoke, deny

-- CRUD operations, (constraints, arithmatic operators, relational operators, logical operators, wildcard operators, conditions,
-- functions, stored procedures, triggers, variables, datatypes, aggregate functions, subquery, joins);




-- table creation (syntax)
-- create table tablename(
	-- columnName datatype(characterLength) anyContraints .... 
-- );

create database aptech_ebad;

use aptech_ebad;

-- base table
create table person(
Id int not null unique,
Name varchar(100) not null,
age varchar(100) not null,
email varchar(100) unique,
gender varchar(100) not null,
phone varchar(100)
);


select * from person;
-- reference table
create table education(
id int primary key,
title varchar(255),
description varchar(200),
person_id int foreign key references person(Id)
);

select * from person;

insert into person(Id, Name, age, email, gender) values (1, 'Ebad uddin', '100', 'ebad@gmail.com','male'); 
insert into person(Id, Name, age, email, gender) values (2, 'Ali Muhammad Khan', '1000', 'ali@gmail.com','male');
insert into person(Id, Name, age, email, gender) values (3, 'usama Khan', '1000', 'usama@gmail.com','male');

alter table person add dept varchar(200);
drop table talib_e_ilm;

create table talib_e_ilm(
id int primary key identity(1,1),
name varchar(255) not null,
email varchar(200) not null unique,
age varchar(100) check(age >= 25),
education varchar(200) default 'no educational details',
city varchar(200) default 'No city Details'
);

select * from talib_e_ilm;

insert into talib_e_ilm(name, email, age, education) values('Ahmed Ali Akbar', 'aaakbar@gmail.com', '25', 'bachlers');


-- create table employee with columns like (id, name, email, age, gender, designation, department, shift, phone, salary, city)
-- id should be primary key and autoincremented
-- name should be not null,
-- email should be unique
-- age should be greater than or equal to 18.
-- gender should be M(male),F(female)
-- designation should be null
-- department should be null
-- shift should be in string and not null
-- phone lenght should be 11 digits only
-- salary should be in varchar and mendatory
-- set default value for city like (no city available).

truncate table talib_e_ilm;

create table employee(
id int identity(1,2) primary key,
name varchar(200) not null,
age varchar(150) not null,
email varchar(200) unique,
gender varchar(200),
job_description text default 'no description',
salary decimal(10,2) not null default 0,
city varchar(200) default 'no value',
enabled tinyint default '1'
);

select * from employee;

insert into employee(name, age, email, gender, job_description, salary, city) values ('Jabbar', '22', 'jabbar@gmail.com', 'male', 'description description description description description', 2300000, 'Karachi');

INSERT INTO employee (name, age, email, gender, job_description, salary, city) 
VALUES 
('Aisha Khan', '28', 'aisha.khan@example.com', 'female', 'Software engineer with 4 years of experience', 180000, 'Lahore');

INSERT INTO employee (name, age, email, gender, job_description, salary, city) 
VALUES 
('Usman Ali', '32', 'usman.ali@example.com', 'male', 'Senior accountant with expertise in financial reporting', 250000, 'Islamabad');

INSERT INTO employee (name, age, email, gender, job_description, salary, city) 
VALUES 
('Sara Ahmed', '26', 'sara.ahmed@example.com', 'female', 'Marketing specialist experienced in digital campaigns', 150000, 'Quetta');

INSERT INTO employee (name, age, email, gender, job_description, salary, city) 
VALUES 
('Bilal Raza', '30', 'bilal.raza@example.com', 'male', 'Project manager with strong coordination skills', 300000, 'Rawalpindi');

INSERT INTO employee (name, age, email, gender, job_description, salary, city) 
VALUES 
('Hina Malik', '24', 'hina.malik@example.com', 'female', 'Graphic designer skilled in Adobe Suite', 120000, 'Faisalabad');

INSERT INTO employee (name, age, email, gender, job_description, salary, city) 
VALUES 
('Kashif Mehmood', '35', 'kashif.mehmood@example.com', 'male', 'HR manager with 10+ years of experience', 350000, 'Multan');

INSERT INTO employee (name, age, email, gender, job_description, salary, city) VALUES
('Nida Tariq', '27', 'nida.tariq@example.com', 'female', 'Customer support executive with strong communication skills', 95000, 'Karachi'),
('Hamza Farooq', '29', 'hamza.farooq@example.com', 'male', 'Full-stack developer with expertise in JavaScript and .NET', 220000, 'Lahore'),
('Zainab Iqbal', '31', 'zainab.iqbal@example.com', 'female', 'Senior UI/UX designer specializing in mobile apps', 260000, 'Islamabad'),
('Shahzad Noor', '40', 'shahzad.noor@example.com', 'male', 'Operations manager with 15 years of experience', 400000, 'Karachi'),
('Maria Sohail', '25', 'maria.sohail@example.com', 'female', 'Content writer skilled in SEO and blog writing', 85000, 'Quetta'),
('Tahir Abbas', '33', 'tahir.abbas@example.com', 'male', 'Sales executive with strong client handling skills', 130000, 'Faisalabad'),
('Rimsha Aslam', '23', 'rimsha.aslam@example.com', 'female', 'Junior software tester familiar with automation tools', 95000, 'Multan'),
('Irfan Haider', '38', 'irfan.haider@example.com', 'male', 'Network administrator with Cisco certification', 180000, 'Rawalpindi'),
('Hafsa Javed', '30', 'hafsa.javed@example.com', 'female', 'HR officer with recruitment and payroll experience', 140000, 'Hyderabad'),
('Moiz Khan', '34', 'moiz.khan@example.com', 'male', 'Database administrator specializing in SQL Server', 250000, 'Peshawar'),
('Sadia Rauf', '28', 'sadia.rauf@example.com', 'female', 'Business analyst skilled in data modeling', 210000, 'Karachi'),
('Adnan Siddiq', '41', 'adnan.siddiq@example.com', 'male', 'Senior mechanical engineer with plant operations experience', 380000, 'Lahore'),
('Farah Khalid', '26', 'farah.khalid@example.com', 'female', 'Social media manager with campaign management expertise', 120000, 'Islamabad'),
('Umair Nazeer', '37', 'umair.nazeer@example.com', 'male', 'Logistics coordinator with supply chain background', 160000, 'Sialkot'),
('Kinza Yousuf', '29', 'kinza.yousuf@example.com', 'female', 'Finance officer experienced in budgeting and auditing', 175000, 'Gujranwala');




INSERT INTO employee (name, age, email, gender, job_description, salary, city) VALUES
('Adeel Khan', '36', 'adeel.khan@example.com', 'male', 'Senior software architect specializing in distributed systems', 420000, 'Karachi'),
('Hira Siddiqui', '24', 'hira.siddiqui@example.com', 'female', 'Junior accountant with strong MS Excel skills', 90000, 'Lahore'),
('Talha Mehmood', '32', 'talha.mehmood@example.com', 'male', 'DevOps engineer experienced with CI/CD pipelines', 280000, 'Islamabad'),
('Maham Riaz', '27', 'maham.riaz@example.com', 'female', 'Frontend developer skilled in React and Angular', 200000, 'Karachi'),
('Raza Sheikh', '39', 'raza.sheikh@example.com', 'male', 'Quality assurance manager with process improvement expertise', 300000, 'Multan'),
('Areeba Khanum', '22', 'areeba.khanum@example.com', 'female', 'Customer relationship officer with call center experience', 80000, 'Hyderabad'),
('Sameer Qureshi', '31', 'sameer.qureshi@example.com', 'male', 'Cybersecurity analyst skilled in threat detection', 260000, 'Lahore'),
('Zoya Shabbir', '26', 'zoya.shabbir@example.com', 'female', 'Creative graphic designer specializing in branding', 150000, 'Islamabad'),
('Jahangir Ali', '45', 'jahangir.ali@example.com', 'male', 'General manager with 20 years of leadership experience', 550000, 'Karachi'),
('Maheen Asghar', '29', 'maheen.asghar@example.com', 'female', 'Data analyst with experience in Power BI and SQL', 210000, 'Faisalabad'),
('Noman Tariq', '34', 'noman.tariq@example.com', 'male', 'Mobile app developer skilled in Flutter and Kotlin', 240000, 'Peshawar'),
('Shanzay Farooq', '25', 'shanzay.farooq@example.com', 'female', 'Admin assistant with strong documentation skills', 85000, 'Quetta'),
('Rehan Ali', '28', 'rehan.ali@example.com', 'male', 'IT support specialist with hardware troubleshooting expertise', 120000, 'Lahore'),
('Nimra Javed', '33', 'nimra.javed@example.com', 'female', 'Training coordinator with HR development experience', 150000, 'Rawalpindi'),
('Owais Arshad', '37', 'owais.arshad@example.com', 'male', 'Cloud engineer working with AWS and Azure services', 300000, 'Islamabad'),
('Aqsa Noreen', '30', 'aqsa.noreen@example.com', 'female', 'Procurement officer with vendor management experience', 180000, 'Multan'),
('Hashim Raza', '23', 'hashim.raza@example.com', 'male', 'Junior web developer with strong HTML/CSS skills', 60000, 'Karachi'),
('Sana Amjad', '27', 'sana.amjad@example.com', 'female', 'Business development officer with negotiation skills', 140000, 'Sialkot'),
('Babar Hussain', '41', 'babar.hussain@example.com', 'male', 'Mechanical technician with industrial maintenance experience', 175000, 'Gujranwala'),
('Eman Khalil', '24', 'eman.khalil@example.com', 'female', 'Digital marketing specialist experienced in PPC and analytics', 130000, 'Hyderabad');


-- (=, >, <, >=, <=)

select * from employee where salary >= 100000 AND salary <= 200000;

select sum(salary) from employee as sal1;

select * from employee where name like '___a%';



alter table person drop column dept;

truncate table person;

alter table person alter column phone varchar(11);

-- DML 

delete from person where Id = 2;

update person set age = '20' where Id = 3;

drop table person;

select * from employee;

select * from employee where name like '%a%' AND gender = 'male';

-- update employee's salary for males (increment 10%) and for female increment (20%) for active employees only.
-- fetch all records from employee's table whose accounts are active. 

select distinct(city) from employee;
-- aggregate function

select * from employee;

select avg(salary) from employee where gender = 'female';

select count(*) from employee where gender = 'male';

select min(salary) from employee where gender = 'male';

select max(salary) from employee where gender = 'female';

select sum(salary) from employee where gender = 'female';

select max(age) from employee where gender = 'female';

select * from employee where id IN (3,50,7);

-- joins (jorna)

-- normalization (technique to minimize the data redundancy).

select * from student;
drop table student;

create table student(
id int primary key identity(1,1),
name varchar(255) not null,
gender varchar(200) not null,
class varchar(200) not null,
age varchar(200)
);

insert into student (name, gender, class, age) values ('Ebad', 'male', 'firstclass', '29');
INSERT INTO student (name, gender, class, age) VALUES
('Ayesha', 'female', 'secondclass', 22),
('Hassan', 'male', 'thirdclass', 24),
('Sana', 'female', 'firstclass', 21),
('Bilal', 'male', 'secondclass', 23),
('Maria', 'female', 'thirdclass', 20);
INSERT INTO student (name, gender, class, age) VALUES
('Arham', 'male', 'firstclass', 20),
('Laiba', 'female', 'secondclass', 21),
('Usman', 'male', 'thirdclass', 22),
('Hira', 'female', 'firstclass', 23),
('Farhan', 'male', 'secondclass', 24),
('Zoya', 'female', 'thirdclass', 20),
('Kashan', 'male', 'firstclass', 25),
('Nimra', 'female', 'secondclass', 22),
('Hamza', 'male', 'thirdclass', 23),
('Iqra', 'female', 'firstclass', 21),
('Rayan', 'male', 'secondclass', 24),
('Areeba', 'female', 'thirdclass', 22),
('Shayan', 'male', 'firstclass', 23),
('Falak', 'female', 'secondclass', 20),
('Rehan', 'male', 'thirdclass', 25),
('Anaya', 'female', 'firstclass', 21),
('Sufyan', 'male', 'secondclass', 22),
('Emaan', 'female', 'thirdclass', 23),
('Rayyan', 'male', 'firstclass', 24),
('Zunaira', 'female', 'secondclass', 20);

INSERT INTO student (name, gender, class, age) VALUES
('fatima', 'female', 'firstclass', 23),
('aliya', 'female', 'firstclass', 2),
('M. Ali', 'male', 'thirdclass', 24),
('Sobia', 'female', 'firstclass', 26),
('Ali Muhammad', 'male', 'secondclass', 27),
('aliza', 'female', 'thirdclass', 29),
('bushra', 'female', 'firstclass', 23);
INSERT INTO student (name, gender, class, age) VALUES
('Umaima', 'female', 'secondclass', 20),
('Umair', 'male', 'thirdclass', 29),
('Salman', 'male', 'firstclass', 23);





create table faculty(
id int primary key identity(1,1),
name varchar(255) not null,
email varchar(255) not null,
age varchar(255) not null,
student_id int foreign key references student(id) 
);

INSERT INTO faculty (name, email, age, student_id) VALUES
('Dr. Ahmed Khan', 'ahmed.khan@school.com', 45, 1),
('Prof. Maria Malik', 'maria.malik@school.com', 39, 2),
('Dr. Saad Farooq', 'saad.farooq@school.com', 50, 3),
('Ms. Rabia Zafar', 'rabia.zafar@school.com', 33, 4),
('Sir Jamal Mirza', 'jamal.mirza@school.com', 41, 5),
('Dr. Naila Tariq', 'naila.tariq@school.com', 38, 6),
('Prof. Haroon Shah', 'haroon.shah@school.com', 56, 7),
('Ms. Sana Irfan', 'sana.irfan@school.com', 29, 8),
('Sir Imran Qureshi', 'imran.qureshi@school.com', 47, 9),
('Dr. Mehwish Ali', 'mehwish.ali@school.com', 36, 10),
('Prof. Khalid Mehmood', 'khalid.mehmood@school.com', 52, 11),
('Ms. Amina Rizwan', 'amina.rizwan@school.com', 32, 12),
('Sir Tahir Javed', 'tahir.javed@school.com', 48, 13),
('Dr. Huma Saeed', 'huma.saeed@school.com', 37, 14),
('Prof. Adnan Bashir', 'adnan.bashir@school.com', 44, 15),
('Ms. Kiran Shaikh', 'kiran.shaikh@school.com', 31, 16),
('Sir Asif Raza', 'asif.raza@school.com', 46, 17),
('Dr. Sadaf Khan', 'sadaf.khan@school.com', 35, 18),
('Prof. Naveed Alam', 'naveed.alam@school.com', 53, 19),
('Ms. Hira Munir', 'hira.munir@school.com', 30, 20);

INSERT INTO faculty (name, email, age, student_id) VALUES ('Dr. Imran Khan', 'imran.khan@school.com', 804, 21),
('Prof. cherry blossom', 'sharif.mian@school.com', 100, 22),
('Ms. bilawal baji', 'bajiya.bilawal@school.com', 30, 23);





select s.name as student_name, f.name as faculty_name from student as s inner join faculty as f on s.id = f.student_id;

select * from student s left join faculty  f on s.id = f.student_id;

select * from faculty right join student on faculty.student_id = student.id;

select * from faculty full join student on faculty.student_id = student.id;

create table department (
id int primary key identity(1,1),
d_name varchar(200) not null,
enabled tinyint default '1'
);

insert into department (d_name) values ('chemistry'), ('physics'), ('CS'), ('maths');

alter table department add faculty_id int foreign key references faculty(id);

select * from department;
select * from student;
select * from faculty;


update department set faculty_id = 20 where id = 4;

select s.name as student_name, f.name  faculty_name, d.d_name as department from student as s inner join faculty as f on s.id = f.student_id inner join department as d on f.id = d.faculty_id;

select * from student cross join faculty;

-- self join

select * from faculty;

alter table faculty add assigned varchar(255);

update faculty set assigned = '7' where id = 6;

select f1.name, f2.name from faculty as f1 inner join faculty as f2 on f1.id = f2.assigned order by f2.name desc;

-- self contained subquery
-- co-related subquery

select * from student;
select * from faculty;

 select max(salary) from employee where salary < (select max(salary) from employee); -- self contained
 
 select count(s.name) from student as s where id in (select student_id from faculty as f where s.class = 'firstclass'); -- co-related

 -- exists, not exists
select * from employee;

select * from employee where exists (select * from employee where salary > 300000);

select * from employee where not exists (select * from employee where salary > 2300000);


select * from employee;

select salary from employee where id = 9;


select * from employee as e where e.salary > ANY (select salary from employee where id = 9 OR id = 3);
select * from employee as e where e.salary > ALL (select salary from employee where id = 9 OR id = 3);

select city, count(city) from employee group by city;

select city, count(city) as [employee's count], salary, gender from employee where gender = 'female' group by city, salary, gender having salary > '180000';


-- scalar functions without parameters
alter function getName()
returns varchar(255)
as
begin 

return 'Fatima BAno';

end
Create function getAge()
returns varchar(255)
as
begin 

return '12';

end

select dbo.getName() as Full_Name;
select dbo.getAge() as Age;

-- with parameters

create function getInfo(@name varchar(255), @age varchar(255))
returns varchar(255)
as
begin
return concat(@name, @age);
end

select dbo.getInfo('Ebad uddin', '22');
select dbo.getInfo('FAtima', ' 2');














































































