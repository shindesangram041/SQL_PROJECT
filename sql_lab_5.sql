-- lab_5
select * from customers;
use bankingdb;
select * from customers where firstname like 'a';
select * from customers where email like '%gmail%';
select * from customers where lastname like '%kar';
select * from customers where firstname like 'r%';
select * from customers where email like '%yahoo%';
select * from customers where lastname like '%p';

-- search customers whose phone number end with 99
select * from customers where phone like '%99';
select * from accounts where accounttype in("salary","saving","current","loan");
select * from tranctions where tranctiontype in ("deposit","withdraw");
select * from customers where customerid in (101,102,105,110);
 
 
 -- display accounts belonging to salary and savings account types
 select * from accounts where accounttype in ("salary","savings");
 
 -- retrieve tranctions for payment and deposite categories
 select * from tranctions where tranctiontype in ("payment","deposit");
 
 -- display customers records for customer id 103 and 104 
 select * from customers where customerid in (103,104);
 
 -- reytriev selected account records using account id values
 select * from accounts where accountid in (201,202,203);
 select * from customers order by lastname asc;
 select * from accounts order by balance desc;
 select * from tranctions order by tranctiondate desc;
 
 -- display customers sorted by firstname
 select * from customers order by firstname;
 
 -- display customers sorted by accounttype
  select * from accounts order by accounttype
  
  -- display tranctions sorted by amount in descending order

  select * from tranctions order by amount desc;
  
  -- display customers sorted by date of birth 
  select * from customers order by dateofbirth;
  
  select * from accounts order by balance desc limit 5;
  select * from accounts order by balance desc limit 3;
  select * from accounts order by balance desc limit 3 offset 2;
  select * from customers limit 3;
  select * from tranctions limit 5 offset 3;
  
  -- display top 3 tranctions with highest amount
    select * from tranctions order by amount desc limit 3;
    
    -- retrieve only 4 customer records
    select * from customers limit 4;
    
    -- skip first 2 account records and display next 3 records
      select * from accounts limit 3 offset 2;
      
      -- display top 5 latest tranctions
        select * from tranctions order by tranctiondate limit 5;
        select * from accounts where accounttype = "savings" order by balance desc;
		select * from customers where firstname like "s%" limit 5;
	    select * from tranctions where tranctiontype in("deposit","withdraw") order by tranctiondate desc;

        