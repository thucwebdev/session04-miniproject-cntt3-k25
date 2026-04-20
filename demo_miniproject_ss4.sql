CREATE DATABASE miniproject_ss4;
USE miniproject_ss4;

CREATE TABLE Student(
	student_id VARCHAR(50) PRIMARY KEY ,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE  Instructor(
	instructor_id VARCHAR(50) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE COURSE(
	course_id  INT AUTO_INCREMENT PRIMARY KEY,
    name_course VARCHAR(100) NOT NULL,
    description_course TEXT,
    total_session INT CHECK(total_session > 0),
    instructor_id VARCHAR(50),
    
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment(
	enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50) NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
	FOREIGN KEY (course_id) REFERENCES COURSE(course_id),
    UNIQUE(student_id,course_id)
);
INSERT INTO Student
VALUES ('SV','Nguyen Thien Long','longthien@gmail.com'),('SV2','Nguyen BA Loc','baloc@gmail.com');

