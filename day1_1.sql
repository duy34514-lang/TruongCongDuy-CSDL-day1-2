create database edu_pro;
use edu_pro;

create table teachers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    salary int not null
);

create table courses (
    id int primary key auto_increment,
    course_name varchar(100) not null,
    teacher_id int,
    credits int,
    tuition_fee int,
    foreign key (teacher_id) references teachers(id)
);

create table students (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    date_of_birth date,
    gender varchar(10)
);

create table enrollments (
    id int primary key auto_increment,
    student_id int,
    course_id int,
    date date,
    score float,
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

insert into teachers (full_name, salary) values
('nguyen van a', 1000),
('tran thi b', 1200),
('le van c', 1100);

insert into courses (course_name, teacher_id, credits, tuition_fee) values
('it basic', 1, 3, 500),
('it advanced', 1, 4, 700),
('database', 2, 3, 600),
('web development', 2, 4, 800),
('english', 3, 2, 400),
('soft skills', null, 2, 300);

insert into students (full_name, date_of_birth, gender) values
('việt', '2005-01-01', 'male'),
('thái', '2005-02-01', 'female'),
('thống', '2005-03-01', 'male'),
('đạt', '2005-04-01', 'female');

insert into enrollments (student_id, course_id, date, score) values
(7,4,'2024-01-04',9),
(8,4,'2024-01-04',8),
(9,5,'2024-01-05',7),
(2,4,'2024-01-06',7),
(3,5,'2024-01-07',null),
(4,1,'2024-01-07',null),
(5,2,'2024-01-08',9);

update teachers t
join courses c on t.id = c.teacher_id
set t.salary = t.salary * 1.1
where c.course_name like '%it%';