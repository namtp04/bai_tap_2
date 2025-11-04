create database Quan_Ly_Khoa_Hoc;
go
use Quan_Ly_Khoa_Hoc;
go
create table khoa_hoc(
                         id int identity(1,1) primary key,
                         ma_khoa_hoc varchar(50),
                         ten_khoa_hoc nvarchar(100) not null,
                         bi_danh_khoa_hoc nvarchar(100) not null,
                         trang_thai bit not null default 1,


);