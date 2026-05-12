CREATE DATABASE StudentManagement_DB;
USE StudentManagement_DB;

CREATE TABLE students(
    student_id VARCHAR(5)PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    total_debt DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE subjects(
    subject_id VARCHAR(5) PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL,
    credits INT CHECK (credits> 0)
);

CREATE TABLE grades(
    student_id VARCHAR(5) PRIMARY KEY,
    subject_id VARCHAR(5) PRIMARY KEY,
    score DECIMAL(4,2) CHECK (score BETWEEN 0 AND 10),
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(subject_id) REFERENCES subjectS(subject_id)
);

CREATE TABLE grade_log(
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(5),
    old_score DECIMAL(4,2),
    new_score DECIMAL(4,2),
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(student_id) REFERENCES students(student_id)
);


INSERT INTO students(student_id, full_name, total_debt)
VALUES('SV01', 'Nguyen Van A', 5000000),
      ('SV02', 'Nguyen Van B', 6000000),
      ('SV03', 'Nguyen Van C', 4000000),
      ('SV04', 'Nguyen Van D', 10000000),
      ('SV05', 'Nguyen Van E', 6000000);
      
DELIMITER $$

CREATE tg_check_score()

BEFORE INSERT

ON grades

FOR EACH ROW

BEGIN

END $$
      

