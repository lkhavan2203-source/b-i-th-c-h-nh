create database Training_Management;
use Training_Management;
create table course(
course_id varchar(10) primary key,
course_name varchar(100) not null,
category varchar(100) not null,
start_date date not null,
end_date date not null,
fee float
);

create table student(
student_id varchar(10) primary key,
student_full_name varchar(150) not null,
student_email varchar(255) unique,
student_phone varchar(15) unique,
student_dob date,
gender enum('male','female','orther')
);

 
create table Enrollment(
enrollment_id int auto_increment primary key,
student_id varchar(10) not null,
course_id varchar(10),
enroll_date date,
enrollment_status enum('Confirmed','Cancelled','Pending'),
slot_count int not null default(1)
);

 
create table Payment(
payment_id int auto_increment primary key,
enrollment_id int not null,
payment_method enum('Credit Card','Bank Transfer','Cash'),
payment_amount float,
payment_date date,
payment_status enum('Success','Failed','Pending')
);

insert into course 
values("c001","quản trị kinh doanh","kinh tế","2000-05-20","2000-05-15","10000000"),
	("c002","quản trị kinh doanh","phân tích dữ liệu","2000-01-18","2000-05-13","10000000"),
      ("c003","quản trị kinh doanh","tiếng anh","2000-10-31","2000-05-12","1000000"),
      ("c004","quản trị kinh doanh","kĩ năng máy tính","2000-04-13","2000-05-11","1000000"),
      ("c005","quản trị kinh doanh"," toán cao cấp","2000-04-16","2000-05-10","1000000");
      
insert into student values
("s001", "Nguyen Van A",  "vana@example.com", "0901234567", "2000-05-21", "male"),
("s002", "Nguyen Van F",  "vanf@example.com", "04567", "2000-10-21", "male"),
("s003", "Nguyen Van C",  "vanc@example.com", "01234567", "2000-12-21", "female"),
("s004", "Nguyen Van B",  "vanb@example.com", "0901100567", "2000-06-21", "female"),
("s005", "Nguyen Van D",  "vand@example.com", "0801100567", "2000-08-21", "female");

insert into Enrollment values
("1","s001","c001", "2007-04-03","093543945","Confirmed","1"),
("2","s002","c002","2020-07-12","094342434","Pending","1"),
("3","s003","c003","2009-09-19","0787837223","Cancelled","1"),
("4","s004","c004","2011-02-23","0943493904","Pending","1"),
("5","s005","c005","2024-10-12","09382829","Cancelled","1");


  insert into Payment values
(1, 'Credit Card', 250.00, '2025-01-06', 'Success'),
(2, 'Bank Transfer', 300.00, '2025-01-26', 'Pending'),
(3, 'Cash', 800.00, '2025-03-02', 'Success'),
(4, 'Credit Card', 180.00, '2025-01-16', 'Failed'),
(5, 'Bank Transfer', 150.00, '2025-02-21', 'Success');

      
UPDATE Payment
SET payment_status = CASE
    WHEN payment_method = 'Credit Card' AND payment_amount > 0 THEN 'Success'
    WHEN payment_method = 'Bank Transfer' AND payment_amount < 100 THEN 'Pending'
    ELSE payment_status
END
WHERE payment_date < CURRENT_DATE;

UPDATE payment 
set payment_status ='Pending'
where payment_date <'2025-10-30';











     
