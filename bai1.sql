create database bai1;
use bai1;

create table Patients (
	Patient_ID int primary key,
    Full_Name varchar(100),
    Age int,
    Room_Number int,
    HIV_Status varchar(50),
    Mental_Health_History varchar(255)
);

insert into Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
values
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hòng Vân', 40, 102, 'Póitive', 'Anxlety'),
(3, 'MCao Cường', 25, 103, 'Negative', 'None');

create view Reception_Patient_View  as 
select
	Patient_ID, 
    Full_Name,
    Age,
    Room_Number
from Patients
where Age >= 0
with check option;

select * from Reception_Patient_View;

update Reception_Patient_View set
Age = 25 
where Patient_ID = '1';

update Reception_Patient_View set
Age = -5
where Patient_ID = '1';