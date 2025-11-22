Drop database People;
Create database People;
use People;


Create table Person(
PersonID int,
LastName varchar(255),
FirstName varchar(255),
Address varchar(255),
City varchar(255)
);



Insert into Person (PersonID, LastName, FirstName, Address, City)
values
(1,'Chand','Bhumika','Lalitpur','Satdobato'),
(2,'Singh','Manjit','Kavre', 'Banepa'),
(3,'Shrestha','Chuddant','Kathmandu','Koteswor'),
(4,'Sapkota','Praphulla','Kathmandu','Gaushala'),
(5,'Yadav','Subash', 'Kavre','Banepa'),
(6,'Singh','Mahesh','Kavre','Banepa'),
(7,'Paudel','Thakur','Dang','Tulsipur'),
(8,'Sharma','Bishnu','Dang','Parseni'),
(9,'Paudel','Rishav', 'Kavre', 'Dhulikhel'),
(10,'Palmer','Alice', 'Victoria', 'Aararat');

Select *from Person;

Alter table Person 
add primary key (PersonID);
alter table Person ADD Contact_No int not null;
alter table Person Modify Contact_No char(10);
Alter Table Person ADD salary int;

UPDATE Person SET LastName='Neupane', FirstName='Yuvaraj' WHERE PersonID=6;
UPDATE Person SET Salary=1500 WHERE City='Banepa';
ALTER TABLE Person MODIFY PersonID int AUTO_INCREMENT;

Select *from Person;







