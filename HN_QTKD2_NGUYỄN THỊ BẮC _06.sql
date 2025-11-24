create database CinemaManagement;
use CinemaManagement;
create table Movies(
MovieId VARCHAR(10)primary key ,
MovieTitle VARCHAR(100) not null,
Genre VARCHAR(50),
Duration INT
);    
create table Customers(
Customer_Id VARCHAR(10) primary key,
Full_Name VARCHAR(100)not null,
Phone_Number VARCHAR(15) unique,
Birth_Year int
);
create table Tickets(
MovieId VARCHAR(10),
foreign key (MovieId) references Movies (MovieId),
Customer_Id VARCHAR(10),
foreign key(Customer_Id) references Customers(Customer_Id),
ShowDate date,
Price DECIMAL(10, 2),
primary key (MovieId, Customer_Id)
);

insert into Movies(MovieId,MovieTitle,Genre,Duration)
values
('P01', 'ATicketsngers: Endgame', 'Hanh Dong', 180),
('P02', 'The Notebook', 'Tinh Cam', 120),
('P03', 'Spider-Man: No Way Home', 'Hanh Dong', 150);
insert into Customers(Customer_Id,Full_Name,Phone_Number,Birth_Year)
values
('KH01', 'Nguyen Van Tuan', '0912345678', 1995),
('KH02', 'Tran Thi Hoa', '0923456789', 2000),
('KH03', 'Le Van Nam', '0934567890', 1998),
('KH04', 'Pham Thi Lan', '0945678901', 2002),
('KH05', 'Hoang Van Binh', '0956789012', 1990);

insert into Tickets(MovieId,Customer_Id,ShowDate,Price)
values
('P01', 'KH01', '2023-11-01', 100000),
('P01', 'KH02', '2023-11-01', 100000),
('P02', 'KH01', '2023-11-02', 80000),
('P03', 'KH02', '2023-11-03', 90000),
('P03', 'KH03', '2023-11-03', 90000),
('P01', 'KH04', '2023-11-05', 100000),
('P02', 'KH05', '2023-11-06', 80000);

update Movies
set Duration = 130
where MovieId = 'P02';

update Tickets
set Price = 50000
where MovieId = 'P02' AND Customer_Id = 'KH01';

delete from  Tickets
where MovieId = 'P02' AND Customer_Id = 'KH05';

select MovieId, MovieTitle
from Movies
where Genre = 'Hanh Dong';

select Full_Name, Phone_Number
from Customers
where Birth_Year > 2000;


select MovieId, Customer_Id, ShowDate
from Tickets
where Price >= 100000;

select *
from Customers
where Full_Name LIKE '%Van%';

select MovieId, Customer_Id, ShowDate, Price
FROM Tickets
ORDER BY ShowDate ASC;

select *
from Movies
order by  Duration DESC
limit 1;

select MovieId, SUM(Price) AS TongDoanhThu
from Tickets
group by MovieId;

select ShowDate, COUNT(Customer_Id) AS SoLuongKhach
from Tickets
group by ShowDate;

select MovieId
from Tickets
group by MovieId
having COUNT(*) >= 3;












