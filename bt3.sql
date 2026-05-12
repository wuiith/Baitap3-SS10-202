create database bt1_s10;
use bt1_s10;

-- tạo bảng khoa
create table departments (
    dept_id int primary key auto_increment,
    dept_name varchar(100) not null
);

-- tạo bảng bệnh nhân
create table patients (
    patient_id int primary key auto_increment,
    full_name varchar(100) not null
);

-- tạo bảng hóa đơn
create table invoices (
    invoice_id int primary key auto_increment,
    patient_id int,
    dept_id int,
    amount decimal(18,2),

    constraint fk_patient
        foreign key (patient_id)
        references patients(patient_id),

    constraint fk_department
        foreign key (dept_id)
        references departments(dept_id)
);

-- chèn dữ liệu mẫu
insert into departments (dept_name)
values ('Khoa Nội'), ('Khoa Ngoại');

insert into patients (full_name)
values ('Nguyễn Văn A'),
       ('Trần Thị B'),
       ('Lê Văn C');

insert into invoices (patient_id, dept_id, amount)
values 
(1, 1, 500000),
(2, 1, 300000),
(3, 2, 1000000);

-- xóa view nếu đã tồn tại
drop view if exists department_revenue_view;

-- tạo view tổng hợp doanh thu theo khoa
create view department_revenue_view as
select 
    d.dept_name as ten_khoa,
    count(distinct i.patient_id) as tong_so_benh_nhan,
    sum(i.amount) as tong_doanh_thu
from departments d
left join invoices i 
    on d.dept_id = i.dept_id
group by d.dept_id, d.dept_name;

-- xem báo cáo
select * from department_revenue_view;

-- thử cập nhật dữ liệu trên view
-- view này không update được vì có group by và hàm tổng hợp
update department_revenue_view
set tong_doanh_thu = 5000000
where ten_khoa = 'Khoa Nội';