create database ss6;
use ss6;
create table users(
	user_id int primary key,
    user_name varchar(200)
);
create table bookings(
	booking_id int primary key,
    user_id int,
    hotel_id int,
    booking_money int ,
    foreign key (hotel_id) references hotels(hotel_id),
    status varchar(255),
    foreign key (user_id) references users(user_id)
);
create table hotels(
	hotel_id int primary key,
    hotel_name varchar(244),
    rating_hotel int 
);
INSERT INTO Users VALUES 
(1,'Nguyễn Văn A'), (2,'Trần Thị B'), (3,'Lê Văn C'), (4,'Phạm Minh D'), (5,'Hoàng Gia E'),
(6,'Vũ Hải F'), (7,'Đặng Thu G'), (8,'Bùi Quang H'), (9,'Đỗ Thùy I'), (10,'Ngô Bảo K'),
(11,'Lý Triều L'), (12,'Phan Nam M'), (13,'Trịnh Văn N'), (14,'Hồ Xuân O'), (15,'Trương Mỹ P'),
(16,'Đinh Quang Q'), (17,'Lương Gia R'), (18,'Võ Văn S'), (19,'Diệp Lan T'), (20,'Cao Minh U');

INSERT INTO Hotels VALUES 
(101,'Sheraton',5), 
(102,'InterContinental',5), 
(103,'Pullman',5), 
(104,'Park Hyatt',5), 
(105,'Marriott',5),
(106,'Novotel',4), 
(107,'Liberty Central',4), 
(108,'Muong Thanh',4), 
(109,'Vissai',4), 
(110,'Edenstar',4),
(111,'Ibis',3), 
(112,'A25 Hotel',3), 
(113,'Little Hanoi',3), 
(114,'Floral Hotel',3), 
(115,'Lavender',3),
(116,'RedDoorz Lux',4), 
(117,'Vinpearl Resort',5), 
(118,'FLC Luxury',5), 
(119,'Boutique Hotel',3), 
(120,'Rex Hotel',5);

INSERT INTO Bookings VALUES 
(1,1,101,30000000,'COMPLETED'), 
(2,1,102,25000000,'COMPLETED'), 
(3,1,106,60000000,'COMPLETED'),                           
(4,2,103,55000000,'COMPLETED'),                             
(5,3,101,10000000,'COMPLETED'), 
(6,3,101,-2000000,'COMPLETED'), 
(7,4,117,70000000,'COMPLETED'),                           
(8,5,108,12000000,'COMPLETED'), 
(9,5,109,40000000,'COMPLETED'), 
(10,6,120,45000000,'COMPLETED'), 
(11,6,101,10000000,'COMPLETED'),
(12,7,111,5000000,'PENDING'),                                
(13,8,104,80000000,'COMPLETED'),                            
(14,9,105,15000000,'COMPLETED'), 
(15,9,117,40000000,'COMPLETED'),
(16,10,110,51000000,'COMPLETED'),                            
(17,11,102,20000000,'COMPLETED'),
(18,12,103,10000000,'COMPLETED'),
(19,1,101,5000000,'COMPLETED'),                               
(20,13,120,90000000,'COMPLETED');
select * from users;
select 
u.user_name,
h.rating_hotel,
sum(booking_money) as total_money_earn
from bookings as b
left join hotels as h
on b.hotel_id = h.hotel_id
left join users as u
on b.user_id = u.user_id
where b.status = 'COMPLETED'
group by u.user_name,h.rating_hotel
having total_money_earn > 50000000
order by h.rating_hotel DESC,total_money_earn DESC;