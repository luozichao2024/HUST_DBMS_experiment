CREATE DATABASE IF NOT EXISTS cinema_management;
USE cinema_management;

CREATE TABLE movie (
    movie_ID INT PRIMARY KEY,
    title VARCHAR(100),
    type VARCHAR(50),
    runtime INT,
    release_date DATE,
    director VARCHAR(50),
    starring VARCHAR(100)
);

CREATE TABLE customer (
    c_ID INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(20)
);

CREATE TABLE hall (
    hall_ID INT PRIMARY KEY,
    mode VARCHAR(50),
    capacity INT,
    location VARCHAR(100)
);

CREATE TABLE schedule (
    schedule_ID INT PRIMARY KEY,
    date DATE,
    time TIME,
    price DECIMAL(10,2),
    number INT,
    movie_ID INT,
    hall_ID INT,
    FOREIGN KEY (movie_ID) REFERENCES movie(movie_ID),
    FOREIGN KEY (hall_ID) REFERENCES hall(hall_ID)
);

CREATE TABLE ticket (
    ticket_ID INT PRIMARY KEY,
    seat_num VARCHAR(20),
    c_ID INT,
    schedule_ID INT,
    FOREIGN KEY (c_ID) REFERENCES customer(c_ID),
    FOREIGN KEY (schedule_ID) REFERENCES schedule(schedule_ID)
);