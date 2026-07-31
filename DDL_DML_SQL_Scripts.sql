/*
ISQS 6338 FCP Part 2 
Group Memebers: Sharon An, Ali Ballesteros ,
Dori Denman, Mc-Kenzy Chukwukelu, Shay Chowdhury
Group 5 
*/

# Create Tables
-- Student table
create table `G05`.`Student`(
`Student_ID` varchar(20)  not null,
`University_Admission_Year` year null,
`Gender` char(10) null,
`Age` tinyint(2) null,
`HSC_Passing_Year` year null,
`Uses_University_Transport` char(5) null,
`Relationship_Status` char(25) null,
`Living_With` char(10) null,
`Health_Issues` char(5) null,
`Physical_Disabilities` char(5) null,
`Monthly_Family_Income` int(10) null,
primary key (`Student_ID`));

-- Academic Record table
create table `G05`.`Academic_Record`(
`Student_ID` varchar(20)  not null,
`Program` char(10) null,
`Current_Semester` int null,
`Scholarship_Status` char(3) null,
`Previous_SGPA` decimal(5,2) null,
`Current_CGPA` decimal(5,2) null,
 `Completed_Credits` smallint null,
 `Average_Class_Attendance` smallint null,
 `Probation_History` char(5) null,
 `Suspension_History` char(5) null,
primary key(`Student_ID`),
constraint `AR_Student.fk` foreign key(`Student_ID`)
references`G05`.`Student`(`Student_ID`)
on delete cascade 
on update cascade);

# Create Department Table
CREATE TABLE Department (
	Department_ID CHAR(25) NOT NULL,
    Department_Name VARCHAR(100) NOT NULL,
    Faculty_Head VARCHAR(100) NOT NULL,
    PRIMARY KEY (Department_ID)
);

# Create Instructor Table
CREATE TABLE Instructor(
Instructor_ID CHAR(25) NOT NULL,
Department_ID CHAR(25) NOT NULL,
First_Name VARCHAR (50) NOT NULL,
Last_Name VARCHAR (50) NOT NULL,
Title VARCHAR(50) NOT NULL,
PRIMARY KEY (Instructor_ID),
CONSTRAINT Instructor_Department_fk FOREIGN KEY (Department_ID)
	REFERENCES Department (Department_ID)
	ON DELETE NO ACTION ON UPDATE NO ACTION
);

# Create Major Table 
CREATE TABLE Major (
	Major_ID CHAR(25) NOT NULL,
    Department_ID CHAR(25) NOT NULL,
    Degree_type CHAR(25) NOT NULL,
    Credits_Required int(10) NOT NULL,
    Major_Name VARCHAR(100) NOT NULL,
    PRIMARY KEY (Major_ID),
    CONSTRAINT Major_Department_fk FOREIGN KEY (Department_ID)
        REFERENCES Department (Department_ID)
			ON DELETE NO ACTION ON UPDATE NO ACTION
);

# Create Course Table 
CREATE TABLE Course (
	Course_ID CHAR(20) NOT NULL,
    Department_ID CHAR(20) NOT NULL,
    Course_Name VARCHAR(100) NOT NULL,
    Credits decimal(3,1) NOT NULL,
    Course_Level CHAR(10) NOT NULL,
    PRIMARY KEY (Course_ID),
    CONSTRAINT Course_Department_fk FOREIGN KEY (Department_ID)
		REFERENCES Department (Department_ID)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

# Create Study Behavior Table
CREATE TABLE Study_Behavior (
	Student_ID VARCHAR(20) NOT NULL,
    Daily_Study_Hrs TINYINT NOT NULL,
    Study_Sessions_Per_Day TINYINT NOT NULL,
    Preferred_Learning_Mode CHAR(10) NOT NULL,
    English_Proficiency CHAR(20) NOT NULL,
    Teacher_Consultancy CHAR(5) NOT NULL,
    PRIMARY KEY (Student_ID), 
    CONSTRAINT Study_Behavior_Student_fk FOREIGN KEY (Student_ID)
		REFERENCES Student (Student_ID)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

# Create Digital Behavior Table
 CREATE TABLE Digital_Behavior (
Student_ID VARCHAR(20) NOT NULL,
    Daily_Social_Media_Hrs TINYINT NOT NULL,
    Uses_Smartphone CHAR(5) NOT NULL,
    Owns_Computer CHAR(5) NOT NULL,
    PRIMARY KEY (Student_ID),
    CONSTRAINT Digital_Behavior_Student_fk FOREIGN KEY (Student_ID)
		REFERENCES Student (Student_ID)
		ON DELETE NO ACTION ON UPDATE NO ACTION
);

# Create Student Skills Table 
CREATE TABLE Student_Skills (
Student_ID VARCHAR(20) NOT NULL,
    Skills CHAR(25) NOT NULL,
    Daily_Skill_Hrs TINYINT NOT NULL,
    Interested_Area CHAR(50) NOT NULL,
    Co_Curricular_Act CHAR(5) NOT NULL,
    PRIMARY KEY (Student_ID),
    CONSTRAINT Student_Skills_Student_fk FOREIGN KEY (Student_ID)
        REFERENCES Student (Student_ID)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

# Create Student Major Table
 CREATE TABLE Student_Major (
    Student_ID VARCHAR(20) NOT NULL,
    Major_ID CHAR(25) NOT NULL,
    Declaration_Date DATE NOT NULL,
    PRIMARY KEY (Student_ID, Major_ID),
    CONSTRAINT Student_Major_Student_fk FOREIGN KEY (Student_ID)
        REFERENCES Student (Student_ID)
        ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT Student_Major_Major_fk FOREIGN KEY (Major_ID)
        REFERENCES Major (Major_ID)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

# Create Grade Table
CREATE TABLE Grade (
Grade_ID INT NOT NULL,
    Enrollment_ID char(25) NOT NULL,
    Letter_Grade CHAR(2) NOT NULL,
    Grade_Points DECIMAL(4,2) NOT NULL,
    Comments VARCHAR(255) NULL,
    PRIMARY KEY (Grade_ID),
    CONSTRAINT Grade_Enrollment_fk FOREIGN KEY (Enrollment_ID)
        REFERENCES Enrollment (Enrollment_ID)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

#Create Enrollment
CREATE TABLE G05.Enrollment (
    Enrollment_ID CHAR(25) NOT NULL,
    Student_ID VARCHAR(20) NOT NULL,
    Course_ID CHAR(20) NOT NULL,
    Semester CHAR(50),
    Year YEAR,
    Status CHAR(25),
    PRIMARY KEY (Enrollment_ID),
    FOREIGN KEY (Student_ID) REFERENCES G05.Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES G05.Course(Course_ID)
);

# Insert Data
-- data from rows 1 & 2 for student table
 insert into Student(
Student_ID, University_Admission_Year, Gender, Age,
HSC_Passing_Year, Uses_University_Transport, Relationship_Status,
Living_With, Health_Issues, Physical_Disabilities, Monthly_Family_Income )
values( 'S-001', '2018', 'Male', '24', '2016', 'No', 'Single', 'Bachelor','No', 'No','25000'),
('S-002', '2021', 'Male', '22', '2020', 'Yes', 'Single', 'Family','No', 'No','100000');

-- data from rows 1 & 2 for Academic_Record table
insert into Academic_Record(
Student_ID, Program, Current_Semester, Scholarship_Status,
    Previous_SGPA, Current_CGPA, Completed_Credits,
    Average_Class_Attendance, Probation_History, Suspension_History
)
values('S-001', 'BCSE', '12','Yes','2.68','3.15','75', '90', 'No','No'),
('S-002','BCSE','4', 'Yes','2.68', '3.15','36', '96', 'Yes', 'No');

#Add Data for Department
INSERT INTO G05.Department
(Department_ID, Department_Name, Faculty_Head)
VALUES
('D-001', 'Computer Science', 'John Smith');

#Add Data for Instructor
INSERT INTO G05.Instructor
(Instructor_ID, Department_ID, First_Name, Last_Name, Title)
VALUES
('I-001', 'D-001', 'Benjamin', 'Mitchell', 'Associate Professor');

#Add Data for Major
INSERT INTO G05.Major
(Major_ID, Department_ID, Degree_type, Credits_Required, Major_Name)
VALUES
('M-001', 'D-001', 'BS', '120', 'Computer Science');

#Add Data for Course
INSERT INTO G05.Course
(Course_ID, Department_ID, Course_Name, Credits, Course_Level)
VALUES
('C-001', 'D-001', 'Database Systems', 3.0, 'Basic'),
('C-002', 'D-001', 'Programming I', 4.0, 'Basic');

#Add Data for Study Behavior
INSERT INTO G05.Study_Behavior
(Student_ID, Daily_Study_Hrs, Study_Sessions_Per_Day, Preferred_Learning_Mode, English_Proficiency, Teacher_Consultancy)
VALUES
('S-001', 3, 2, 'Offline', 'Intermediate', 'Yes'),
('S-002', 3, 2, 'Online', 'Basic', 'No');

#Add Data for Digital Behavior
INSERT INTO G05.Digital_Behavior
(Student_ID, Daily_Social_Media_Hrs, Uses_Smartphone, Owns_Computer)
VALUES
('S-001', '5', 'Yes', 'Yes'),
('S-002', '3', 'Yes', 'Yes');

#Add Data for Digital Behavior
INSERT INTO G05.Digital_Behavior
(Student_ID, Daily_Social_Media_Hrs, Uses_Smartphone, Owns_Computer)
VALUES
('S-001', '5', 'Yes', 'Yes'),
('S-002', '3', 'Yes', 'Yes');

#Add Data for Student Major
INSERT INTO G05.Student_Major
(Student_ID, Major_ID, Declaration_Date)
VALUES
('S-001', 'M-001', '2018-08-25'),
('S-002', 'M-001', '2021-09-09');

#Add Data for Grade
INSERT INTO G05.Grade
(Grade_ID, Enrollment_ID, Letter_Grade, Grade_Points, Comments)
VALUES
(1, 'E-001', 'A', 95.00, 'Strong performance'),
(2, 'E-002', 'B', 87.00, 'Missed some assignments');

#Add Data for Enrollment
INSERT INTO G05.Enrollment
(Enrollment_ID, Student_ID, Course_ID, Semester, Year, Status)
VALUES
('E-001', 'S-001', 'C-001', '12', 2018, 'Completed'),
('E-002', 'S-002', 'C-002', '4', 2021, 'Active');