use bankingdb;
select accountid, accounttype, balance from accounts;
select tranctiontype tranctionid ,amount from tranctions;
show tables;
select * from accounts where accounttype = "savings";
select * from accounts where balance > 25000;
select * from accounts where balance between 25000 and 40000;
select * from customers where customerid in (101,103,106,121,143);
select * from customers where firstname like "R%";
  
  -- retrieve all current accounts records
  select * from accounts; 

-- find accounts with balance less than 15000
select * from accounts where balance < 15000;

-- display tranctions between 1000 and 10000
select * from tranctions where amount between 1000 and 10000;

-- retrieve customer records for customerid 104 and 105 
select * from customers where customerid in ( 104, 105);

-- display customers whose last name starts with s 
select * from customers where lastname like "s%";


select * from customers order by firstname asc;
select * from customers order by firstname asc, dateofbirth desc;
select * from accounts order by balance desc;
update accounts set accounttype = "saving" where accounttype = "saving";
select distinct accounttype from accounts;   
select * from accounts order by balance desc limit 3;
select * from tranctions limit 5 offset 2; 


-- dispay customers sorted by last name
select * from customers order by lastname asc; 

-- retrieve top 5 tranctions with highest amount
select * from tranctions order by amount desc limit 5;

-- display unique tranction types
select distinct tranctiontype from tranctions; 
 
 -- skip first 3 tranctions records and display the next 4 records 
 select * from tranctions limit 4 offset 3;
 

 select * from customers where phone is null;
 select * from customers where email is not null;
  
  -- display all accounts where balance information is available
  select * from accounts where balance is not null;
  
  select accountid, balance, case when balance >=50000 then "premium account" when balance >= 40000 then "standard account" else "basic account" end as "account status" from accounts;
  
   -- create a report that caategorizes tranction as :
   -- high tranction,medium tranction, low tranction
   -- based on tranction amount .
   select tranctionid, tranctiontype, amount, case when amount >= 8000 then "high tranction" when amount >= 5000 then "medium tranction" else " low tranction" end as "tranction status" from tranctions;
   
select accountid, balance, rank() over(order by balance desc ) as balancerank from accounts;
 select tranctionid, amount,  sum(amount) over(order by tranction date) as running_total from tranctions;
 select tranctionid, amount, avg(amount) over() as averagetranctions from tranctions;
 
 -- rank customers based on account balance
 select*, rank() over(order by balance desc) as rank from accounts;
 
 -- generate running total for account balances
 select *, sum(balance) over( order by balance) as running_total from accounts;
 
 -- display maximum tranction amount using a window function
 select *, max(amount) over() as max_amount from tranctions ;
   