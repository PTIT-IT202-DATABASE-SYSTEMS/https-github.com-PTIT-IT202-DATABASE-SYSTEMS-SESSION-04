create database elearning;
use elearning;
CREATE TABLE Student(
student_id int primary key auto_increment,
student_name varchar(255) not null,
dod date not null,
email varchar(255) unique);

 create table Teacher(
 teacher_id int primary key auto_increment,
 teacher_name varchar(255) not null,
email varchar(255) unique);

create table Course(
course_id int primary key auto_increment,
courrse_name varchar(255) not null,
teacher_id int,
foreign key (teacher_id) references Teacher(teacher_id),
course_description text ,
course_session int check(course_session >= 1)
 );


create table Enrollment(
enrollment_id int primary key auto_increment,
student_id int not null,
course_id int not null,
enrollment_date date default(curdate()),
unique(student_id, course_id),
foreign key (student_id) REFERENCES student(student_id),
foreign key (course_id) REFERENCES course(course_id)
);
create table Score(
score_id int primary key auto_increment,
student_id int not null,
course_id int not null,
mid_score decimal(4,2) check(mid_score >= 0 and mid_score <= 10),
final_score decimal(4,2) check(final_score >= 0 and final_score <= 10),
foreign key (student_id) REFERENCES student(student_id),
foreign key (course_id) REFERENCES course(course_id),
unique(student_id, course_id)
 );
 
INSERT INTO Teacher (teacher_name, email) VALUES 
('Tiến sĩ X', 'tsx@edu.vn'), 
('Thạc sĩ Y', 'tsy@edu.vn'),
('Giáo sư Z', 'gsz@edu.vn'), 
('Giảng viên M', 'gvm@edu.vn'),
('Trợ giảng N', 'tgn@edu.vn');

INSERT INTO Student (student_name, dod, email) VALUES 
('Nguyễn Văn A', '2005-01-15', 'nva@gmail.com'),
('Trần Thị B', '2005-03-20', 'ttb@gmail.com'),
('Lê Văn C', '2004-05-10', 'lvc@gmail.com'),
('Phạm Minh D', '2006-08-22', 'pmd@gmail.com'),
('Hoàng An E', '2005-11-05', 'hae@gmail.com');

INSERT INTO Course (courrse_name, teacher_id, course_description, course_session) VALUES 
('Lập trình Web', 1, 'HTML, CSS, JS cơ bản', 30),
('Cơ sở dữ liệu', 2, 'SQL Server & MySQL', 25),
('Toán cao cấp', 3, 'Đại số tuyến tính', 40),
('Tiếng Anh CNTT', 4, 'Tiếng Anh chuyên ngành', 20),
('Cấu trúc dữ liệu', 1, 'Thuật toán cơ bản', 35);

INSERT INTO Enrollment (student_id, course_id) VALUES 
(1, 1), (1, 2), (2, 1), (3, 3), (5, 5);

INSERT INTO Score (student_id, course_id, mid_score, final_score) VALUES 
(1, 1, 8.5, 9.0), 
(1, 2, 7.0, 8.0), 
(2, 1, 6.5, 7.5),
(3, 3, 5.0, 6.0),
(5, 5, 9.0, 9.5);


UPDATE Student 
SET email = 'nva_vip@gmail.com' 
WHERE student_id = 1;

UPDATE Course 
SET course_description = 'Khóa học Web Fullstack nâng cao' 
WHERE course_id = 1;

UPDATE Score 
SET final_score = 9.5 
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Score 
WHERE student_id = 5 AND course_id = 5;

DELETE FROM Enrollment 
WHERE student_id = 5 AND course_id = 5;

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Score;