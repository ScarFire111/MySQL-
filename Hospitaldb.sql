Drop database Hospitaldb;
Create database Hospitaldb;
use Hospitaldb;

Create Table Hospital
(
hospital_id int auto_increment primary key,
hospital_name varchar(50)
);

Create Table Doctor 
(
doctor_id int auto_increment primary key,
doctor_name varchar(50),
hospital_id int,
specialization varchar(50),
foreign key(hospital_id) references Hospital(hospital_id)
);

insert into Hospital(hospital_name)
values
('National City Hospital'),
('Pediatrics Hospital'),
('Everest Hospital');

insert into Doctor(doctor_name, hospital_id, specialization)
values
('Dr. Anup Singh Malhotra', 1, 'Pediatrics'),
('Dr. Ganesh Adhikari', 2, 'Therapy'),
('Dr. Ram Prasad Aryal', 1, 'cardiology'),
('Dr. Bhumika Chand Thakuri', 3, 'Gynaecology');

Create table Patient (
patient_id int auto_increment primary key,
patient_name varchar(50),
patient_age int, 
hospital_id int,
foreign key (hospital_id) references Hospital(hospital_id));

Insert into Patient(patient_name, patient_age, hospital_id, patient_id)
values
('Bhumika Chand', 20, 1,104),
('Chuddant Shrestha', 10, 2,105),
('Manjit Singh', 35, 2, 106),
('Rishav Kumar Paudel', 45, 1, 107);

Select *from Doctor;

Select *from patient where hospital_id=1;

Select patient.patient_id, patient.patient_name, patient.patient_age, hospital.hospital_name
From Patient
Join Hospital on Patient.hospital_id=Hospital.hospital_id
where patient_age<40 and Hospital.hospital_id=1;

Select *from patient where hospital_id=2;

Select patient.patient_name, patient.patient_age, hospital.hospital_name 
From Patient
Join Hospital on patient.hospital_id=Hospital.hospital_id
where patient_age<40 and Hospital.Hospital_id=2;

Select Doctor.doctor_name, doctor.doctor_id, hospital.hospital_name
From Doctor
Join Hospital on Doctor.Hospital_id=Hospital.Hospital_id
where doctor.doctor_id>105;

Select patient.patient_age, patient.patient_name, hospital.hospital_name
From patient
Join Hospital on Patient.Hospital_id=Hospital.Hospital_id
where patient_age<=30;

Select Doctor.doctor_name, doctor.doctor_id, hospital.hospital_name, doctor.specialization
From Doctor
Join Hospital on Doctor.hospital_id=Hospital.hospital_id
Where Doctor.specialization!='cardiology';
