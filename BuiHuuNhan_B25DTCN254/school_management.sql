CREATE DATABASE SCHOOL_MANAGEMENT;
USE SCHOOL_MANAGEMENT;

CREATE TABLE Department (
    Dept_Id VARCHAR(20) PRIMARY KEY,
    Dept_Name VARCHAR(100),
    Start_Year INT
);

CREATE TABLE Learner (
    Learner_Id VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(50),
    Birth DATE,
    Dept_Id VARCHAR(20),
    FOREIGN KEY (Dept_Id) REFERENCES Department(Dept_Id)
);

CREATE TABLE Course (
    Course_Id VARCHAR(20) PRIMARY KEY,
    Course_Name VARCHAR(50),
    Credit INT
);

CREATE TABLE Registration (
    Learner_Id VARCHAR(20),
    Course_Id VARCHAR(20),
    Register_Date DATE,
    PRIMARY KEY (Learner_Id, Course_Id),
    FOREIGN KEY (Learner_Id) REFERENCES Learner(Learner_Id),
    FOREIGN KEY (Course_Id) REFERENCES Course(Course_Id)
);