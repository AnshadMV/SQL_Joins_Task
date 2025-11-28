CREATE DATABASE Books_Db
Go

USE Books_Db

CREATE TABLE Author (
AuthorId INT PRIMARY KEY ,
AuthorName NVARCHAR(50) 
) 


INSERT INTO Author (AuthorId,AuthorName) VALUES 
( '01' , 'SHINAS'),
( '02' , 'YADHU KRISHNANA'),
('03', 'ANAS'),
('04', 'NIYAS'),
('05', 'FARHAN'),
('06', 'AFSAL');



SELECT * FROM Author;


CREATE TABLE Books (
  B_Id INT PRIMARY KEY,
  B_Name VARCHAR(50) ,
  B_Author INT,
  B_Price INT CHECK ( B_Price > 0) ,
  B_Stock BIT CHECK ( B_Stock >=0 ),

  CONSTRAINT FK_Books_Author FOREIGN KEY (B_Author) REFERENCES Author(AuthorId)
  ON UPDATE CASCADE 
  ON DELETE CASCADE

)

ALTER TABLE Books
ADD B_publish_year INT ;

SELECT * FROM Books

INSERT INTO Books (B_Id, B_Name, B_Author, B_Price, B_Stock,B_publish_year)
VALUES
(1, 'SQL Made Easy', 2, 450, 20, 2002),
(2, 'Mastering Python', 2, 550, 15,2010),
(3, 'C# in Depth',1, 600, 10, 2013),
(4, 'Learning Flutter',3, 500, 25,2025);



CREATE TABLE Publisher ( 
	Pub_Id INT PRIMARY KEY,
	Pub_Name NVARCHAR(50) ,
	Pub_year INT ,
	Pub_Books_Id INT ,

	CONSTRAINT Publishers_Books_Id FOREIGN KEY (Pub_Books_Id)  REFERENCES Books(  B_Id)
	ON UPDATE CASCADE 
	ON DELETE CASCADE 
	
)

DROP TABLE Publisher

SELECT * FROM Publisher


INSERT INTO Publisher ( Pub_Id,Pub_Name ,Pub_year ,Pub_Books_Id) VALUES 
('1','JASIL ', 2024 , 4),
('2','NABHAN ', 2025 , 2),
('3','ADHINAD', 2020 , 1),
('4','ADHIL', 2024 , 3);



SELECT b.B_Name ,a.AuthorName, p.Pub_Name 
FROM Books b

LEFT JOIN Author a ON b.B_Id = a.AuthorId
LEFT JOIN Publisher p  ON b.B_Id=p.Pub_Books_Id



SELECT b.B_Name ,a.AuthorName, p.Pub_Name 
FROM 

RIGHT JOIN Author a ON b.B_Id = a.AuthorId
RIGHT JOIN Publisher p  ON b.B_Id=p.Pub_Books_Id



SELECT Pub_Name FROM Publisher
UNION ALL
SELECT AuthorName FROM Author;
