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
(6,'Palmer','Alice', 'Victoria', 'Aararat'),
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







