CREATE DATABASE if not exists 
schoolworkflow

USE schoolworkflow

CREATE TABLE if not exists students(
id INT AUTO_INCREMENT PRIMARY KEY,
email VARCHAR(120) NOT NULL UNIQUE,
password VARCHAR(120) NOT NULL
);

CREATE TABLE if not exists performance(
id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT NOT NULL,
FOREIGN_KEY(student_id) references students(id) ON DELETE CASCADE
);

