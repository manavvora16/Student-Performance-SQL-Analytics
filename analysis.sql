use studentExams;


--1. Average score per subject across all students.
select 
	avg(math) as mat ,
	avg(history) as his ,
	avg(physics) as phy, 
	avg(chemistry) as chem , 
	avg(biology) as bio , 
	avg(english) as eng , 
	avg(geography) as geo
from marks;

--2. Subject with the highest overall failure rate.
select 'math' as subject, count(*) as failure_frequency from marks where math < 40 
union all
select 'history',count(*) from marks where history < 40 
union all
select 'english',count(*) from marks where english < 40 
union all
select 'physics',count(*) from marks where physics < 40 
union all
select 'biology',count(*) from marks where biology < 40 
union all
select 'chemsitry',count(*) from marks where chemistry < 40
union all
select 'geography',count(*) from marks where geography < 40;


--3. Top 10 highest-scoring students based on total marks.
select top(10)
s.first_name as name, 
(
	cast(m.history as int)+
	cast(m.math as int)+
	cast(m.physics as int)+
	cast(m.chemistry as int)+
	cast(m.biology as int)+
	cast(m.english as int)+
	cast(m.geography as int)
) as total_marks
from student s 
join marks m on s.student_id = m.marks_id 
order by total_marks desc;


--4. Performance comparison between students with and without extracurricular activities.
select 
    s.extracurricular_activities as has_activity,
    avg(
        cast(m.history as int) +
        cast(m.math as int) +
        cast(m.physics as int) +
        cast(m.chemistry as int) +
        cast(m.biology as int) +
        cast(m.english as int) +
        cast(m.geography as int)
    ) as avg_total_marks
from student s
join marks m on s.student_id = m.marks_id
group by s.extracurricular_activities;


--5. Identify the “weakest” subject (lowest mean score).
select top 1
    SubjectName,
    avgScore
from (
    -- Calculate and assign SubjectName and avgScore for each column
    select 'math' as SubjectName, avg(math) as avgScore from marks
    union all
    select 'history' as SubjectName, avg(history) as avgScore from marks
    union all
    select 'physics' as SubjectName, avg(physics) as avgScore from marks
    union all
    select 'chemistry' as SubjectName, avg(chemistry) as avgScore from marks
    union all
    select 'biology' as SubjectName, avg(biology) as avgScore from marks
    union all
    select 'english' as SubjectName, avg(english) as avgScore from marks
    union all
    select 'geography' as SubjectName, avg(geography) as avgScore from marks
) as AllAverages
order by avgScore asc;


--6. Overall toppers in science (phy + chem + math) > 75% .

select * from 
(
	select 
	(s.first_name + s.last_name ) as name,
	(
		cast(m.math as int)+
		cast(m.physics as int)+
		cast(m.chemistry as int)
	)as pcmScore 
	from student s 
	join marks m 
	on s.student_id = m.marks_id 
) t
where t.pcmScore > 0.75*300 ;


--7. Average study hours of students scoring above a defined threshold (e.g., 85%).
select avg(s.self_study_hours) as avg_study_hrs
from student s 
join marks m on s.student_id = m.marks_id 
where 
(
	cast(m.history as int)+
	cast(m.math as int)+
	cast(m.physics as int)+
	cast(m.chemistry as int)+
	cast(m.biology as int)+
	cast(m.english as int)+
	cast(m.geography as int)
) > 0.85*700 ;
;

--8. Identify anomalies: students with high study hours but low marks.

	-- first we will check what is the average number of hours students study
	select avg(self_study_hours) as avg_study_hrs from student;
	-- count the number of students having study hours more than avg study hrs.
	select count(*) as studious_count from student 
	where self_study_hours >(select avg(self_study_hours) from student);
	--lets check how many students actually got more than 75% (distintion) 
	select 
	count(*) as merit_students 
	from  
	(
		select s.first_name ,
		(
			cast(m.history as int)+
			cast(m.math as int)+
			cast(m.physics as int)+
			cast(m.chemistry as int)+
			cast(m.biology as int)+
			cast(m.english as int)+
			cast(m.geography as int)
		) as total_score 
		from student s 
		join marks m 
		on s.student_id = m.marks_id
	)t
	where t.total_score > (0.75*700) ;
	-- now students with more hours and less grades 
	select 
	count(*) as non_merit_students 
	from  
	(
		select s.first_name ,
		s.self_study_hours,
		(
			cast(m.history as int)+
			cast(m.math as int)+
			cast(m.physics as int)+
			cast(m.chemistry as int)+
			cast(m.biology as int)+
			cast(m.english as int)+
			cast(m.geography as int)
		) as total_score 
		from student s 
		join marks m 
		on s.student_id = m.marks_id
	)t
	where 
	t.total_score < (0.75*700) 
	and 
	t.self_study_hours > (select avg(self_study_hours) from student);

--9. Cluster students into grade bands (A/B/C/D/E) based on total score distribution.

select
    s.first_name,
    s.last_name,
    cast(m.math as int)+ m.history + m.physics + m.chemistry + m.biology + m.english + m.geography as TotalScore,
    case
        when (cast(m.math as int) + m.history + m.physics + m.chemistry + m.biology + m.english + m.geography) >= 630 THEN 'A (90%+)' -- 90% of 700
        when (cast(m.math as int) + m.history + m.physics + m.chemistry + m.biology + m.english + m.geography) >= 560 THEN 'B (80%-89%)' -- 80% of 700
        when (cast(m.math as int) + m.history + m.physics + m.chemistry + m.biology + m.english + m.geography) >= 490 THEN 'C (70%-79%)' -- 70% of 700
        when (cast(m.math as int) + m.history + m.physics + m.chemistry + m.biology + m.english + m.geography) >= 420 THEN 'D (60%-69%)' -- 60% of 700
        else 'E (<60%)'
    end as GradeBand
from student as s
inner join marks as m on s.student_id = m.marks_id
order by TotalScore desc;

