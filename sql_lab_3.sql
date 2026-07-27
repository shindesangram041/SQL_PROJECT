-- lab 3
insert into customers(customerid, firstname, lastname, email, phone, dateofbirth) values(111,'rahul','sharma','rahul@gmail.com','9876543210','1984-04-15'),(112,'rahul','sharma','rahul@gamil.com','9876543210','1984-04-15');
select * from customers;
insert into customers values(102,'Priya','Patil','priya.patil@gmail.com','9999999999','2025-04-03','2000-09-20'),(103,'Amit','Patel','amit.patel@gmail.com','9876500001','2025-04-24','1995-06-18'),(104,'Sneha','Joshi','sneha.joshi@gmail.com','9856358954',NULL,'1997-09-12'),(105,'Rohan','Kulkarni','rohan.k@gmail.com','9876500003',NULL,'1993-11-25'),(106,'Priya','Patil','priya@gmail.com','9988776655',NULL,'2000-09-20'),(107,'Ganesh','Tayade','gt@gmail.com',NULL,'2026-04-23','2000-01-07');

insert into loans values(301,101,500000.00,8.50,'2025-01-15','2030-01-15'),(302,102,300000.00,9.25,'2025-02-10','2028-02-10'),(303,103,750000.00,8.75,'2025-03-20','2032-03-20'),(304,104,250000.00,10.00,'2025-04-05','2029-04-05'),(305,105,1000000.00,7.95,'2025-05-12','2035-05-12');
insert into transactions values(301,'2025-05-10',5000.00,'Deposit',201),(302,'2025-05-11',2500.00,'Withdraw',202),(303,'2025-05-12',10000.00,'Deposit',203),(304,'2025-05-13',3000.00,'Withdraw',204),(305,'2025-05-14',7000.00,'Deposit',205);
desc accounts;
insert into accounts(accountid,customerid,accounttype,balance) values(201,101,'Saving',40000.00),(202,102,'Current',30000.00),(203,103,'Savings',35000.00),(204,104,'Current',60000.00),(205,105,'Savings',45000.00),(206,102,'Current',40000.00);
set sql_safe_update=0;
update customers
set phone='9999999999'
where customerid=101; 
select * from accounts;
update accounts set balance = 30000 where accountid = 201;
select * from customers;
update customers set accountcreationdate = '2025-2-2' where customerid = 104;
 
 delete from tranctions where tranctionid = 302;
 delete from accounts where accountid =202;
