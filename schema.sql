-- DDL COMMANDS TO create THE DATABASE STRUCTURE

-- 1.Students table (Parent table)
create table student (
    student_id int primary key,         -- The Unique ID (PK)
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    gender varchar(20),
    part_time_job varchar(10),          -- Handling True/False as text or BIT
    absence_days int,
    extracurricular_activities varchar(10),
    self_study_hours int,
    career_aspiration varchar(100)
);

-- 2.Marks table (Child table)
create table marks (
    marks_id int primary key,           -- Shared PK 
    math int,
    history int,
    physics int,
    chemistry int,
    biology int,
    english int,
    geography int,
    -- This Foreign Key links Marks to Student. 
    constraint FK_Student_Marks foreign key(marks_id) 
    references student(student_id)
);
