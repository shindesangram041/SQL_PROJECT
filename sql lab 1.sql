show databases;   -- all databases
create database Banking;   -- to create database
create database if not exists bankingdb;
use bankingdb;
create table customers(customerid int, firstname varchar(50), lastname varchar(50), email varchar(100), phone varchar(15));
select * from customers;
describe customers;
desc customers;
alter table customers add column accountcreationdate date;
create table accounts(accountid int, accounttype varchar(20), balance decimal(10,2));
drop table accounts;        -- to delete entire table structure with data
