CREATE DATABASE LibraryDB;
USE LibraryDB;
CREATE TABLE Books(
    book_id INT PRIMARY KEY,
    title VARCHAR(50)
);

CREATE TABLE Members(
    member_id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE IssueRecords(
    issue_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY(book_id) REFERENCES Books(book_id),
    FOREIGN KEY(member_id) REFERENCES Members(member_id)
);
SHOW TABLES;
INSERT INTO Books VALUES
(11,'Java Programming'),
(12,'Python Basics'),
(13,'Data Structures'),
(14,'Machine Learning'),
(15,'Database Systems'),
(16,'Operating Systems'),
(17,'Cloud Computing'),
(18,'AI Fundamentals'),
(19,'Networking'),
(20,'Cyber Security');
INSERT INTO Members VALUES
(201,'Arun'),
(202,'Meena'),
(203,'Karthik'),
(204,'Divya'),
(205,'Rahul'),
(206,'Sneha'),
(207,'Vijay'),
(208,'Anita'),
(209,'Ravi'),
(210,'Priya');
INSERT INTO IssueRecords VALUES
(1,11,201,'2026-02-01',NULL),
(2,12,202,'2026-02-05','2026-02-15'),
(3,13,203,'2026-01-20',NULL),
(4,14,204,'2026-02-10',NULL),
(5,15,205,'2026-01-25','2026-02-01'),
(6,16,206,'2026-02-12',NULL),
(7,17,207,'2026-01-15',NULL),
(8,18,208,'2026-02-18',NULL),
(9,19,209,'2026-02-20',NULL),
(10,20,210,'2026-01-30','2026-02-10');
