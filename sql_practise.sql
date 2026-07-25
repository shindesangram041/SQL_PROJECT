create database practisedb;
use practisedb;
-- data constraits
create table a(id_ int not null, nam varchar(20)); 
insert into a values(1,"riya");     -- to insert one record
insert into a values(2,"teena"),(3,"raj");
insert into a(id_) values(5);
insert into a(nam) values("geet");

delete from a where id_ = 5;
alter table a modify nam varchar(20) not null;
use practisedb;
create table b(id_ int unique, nam varchar(100));
create table b(id_ int,nam varchar(100),unique(id_));
show tables;
desc b;
insert into b values(1,"riya");
insert into b values(2,"teena"),(3,"raj");
insert into b values(2,"reena");
alter table b add unique(id_);
alter table b add constraint un_id unique(id_);
alter table b drop index un_id;


create table c(an int not null,nm varchar(100) not null, unique(an));
create table c(an int primary key, nm varchar(100));
create table c(an int, nm varchar(100), primary key(an));
create table c(an int, nm varchar(100), constraint pr_an primary key(an));
-- er table c dr

desc c;
alter table c add primary key(an);
insert into c values(1, "Riya");
insert into c(an) values(1);
select * from c;
alter table c drop primary key; 

-- foreign key
create table pr(p_id int primary key, pn varchar(100), price decimal(10,2));
create table od(oid int primary key, odate date, pr_id int, payment varchar(100), foreign key(pr_id) references pr(p_id));
create table od(oid int primary key, odate date, pr_id int, payment varchar(100), constraint fk_prid foreign key(pr_id) references pr(p_id));
alter table od add foreign key(pr_id) references pr(p_id);
alter table od add constraint fk_prid foreign key(pr_id) references pr(pid);
alter table od drop foreign key fk_prid;

insert into pr values(1,  "ac",50000.00),(2,"laptop",60000.00),(3,"mobile",40000.00);
select * from pr;
insert into od values(101, "2026-5-3",2,"cash"),(102,"2026-4-3",3,"online");
select * from od;
insert into od values(103,"2026-5-3",5, "cash");
show tables;

create table chk(nm varchar(100), age int not null,city varchar(100), check(age > 18));
insert into chk values(-0