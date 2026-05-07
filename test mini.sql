create database test;
use test;

drop database test; 

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

-- 1
create view  ViewStudentBasic
as 
select  s.StudentID, s.FullName, 
		d.DeptName
from  Student s
join Department  d on s.DeptID = d.DeptID;

select * from   ViewStudentBasic;


-- 2.



-- 3.
delimiter $$ 
create procedure GetStudentsIT(
	in d_DeptId int ,
    in s_student int 
)
begin 
	select  s.StudentID, 
			s.FullName,
            s.Gender,
            s.BirthDate,
            s.DeptID,
			d.DeptName
    from Department d 
    join Student s  on d.StudentID = s.StudentID
    where DeptName = 'Information Technology';
end $$

delimiter ;

call GetStudentsIT (1, @ini);
select @ini;



-- 4. a)
create view ViewStudentCountByDept
as
select 
		count(s.StudentID) as TotalStudents,
        d.DeptName
from  Student s
join Department d on s.DeptID = d.DeptID
group by d.DeptName;

select * from ViewStudentCountByDept ;


-- 4.b)
select 
		count(s.StudentID) as TotalStudents,
		d.DeptName
from Student s
join Department d on s.DeptID = d.DeptID
group by d.DeptName
order by count(s.StudentID) desc
limit 1;

-- 5 a) 
delimiter $$
create procedure GetTopScoreStudent (
	 IN varCourseID VARCHAR(6)
)
begin 
	select Score, StudentID
    from Enrollment
    order by Score desc
    limit 1;
end $$ 
delimiter $$ 

select  * from GetTopScoreStudent;

call GetTopScoreStudent(1, @i);
select @i

-- 5b) 

delimiter $$
create procedure  C00001(
	in m_max_score int 
)
begin 
	select e.Score, s.StudentID
    from Enrollment e
    join Student s on e.Student = s.Student
    where DeptID ='Database Systems'
    order by Score desc
    limit 1;

end $$

delimiter 
select * from C00001; 
