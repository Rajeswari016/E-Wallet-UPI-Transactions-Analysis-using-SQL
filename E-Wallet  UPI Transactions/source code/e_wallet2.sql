use e_wallet;
insert into Users(name, mobile) values
('Raji','9991112222'),
('Gou','5204'),
('Sow','5900')
on duplicate key update name = values(name);


insert into BankAccounts(user_id, bank_name, balance) values
(1,'SBI',10000),
(2,'HDFC',15000),
(3,'ICICI',20000);

insert into Merchants(merchant_name) values
('Amazon'),
('Zomato'),
('IRCTC');

insert into Transactions(user_id, merchant_id, amount, status, txn_time) values
(1,1,2000,'success','2025-09-10 10:00:00'),
(2,2,500,'failed','2025-09-10 11:00:00'),
(1,2,600,'success','2025-09-10 12:00:00'),
(3,3,1500,'success','2025-09-10 13:00:00'),
(1,1,2000,'success','2025-09-11 14:00:00'),
(2,1,2000,'success','2025-09-11 15:00:00'),
(2,1,2000,'success','2025-09-11 15:00:00'); -- duplicate

insert into CashbackOffers(user_id, txn_id, cashback_amount) values
(1,1,100),
(1,3,50),
(3,4,75);
select * from Users;
select * from BankAccounts;
select * from Merchants;
select * from Transactions;
select * from CashbackOffers;use e_wallet;

#1.# Failed vs Successful transactions

select status, count(*) as total_txns from Transactions group by status;

#2.# Merchant with highest payments

select m.merchant_name, sum(t.amount) as total_received
from Transactions t
join Merchants m on t.merchant_id = m.merchant_id
where t.status='success'
group by m.merchant_name
order by total_received desc
limit 1;

#3. Total cashback per user

select u.name, sum(c.cashback_amount) as total_cashback
from CashbackOffers c
join Users u on c.user_id = u.user_id
group by u.name;

#4. Detect duplicate transactions

select user_id, merchant_id, amount, txn_time, count(*) as duplicate_count
from Transactions
group by user_id, merchant_id, amount, txn_time
having count(*) > 20;

#Using HAVING – Show Users who spent more than 3000

select u.name, sum(t.amount) as total_spent
from Users u
join Transactions t on u.user_id = t.user_id
where t.status='success'
group by u.name
having total_spent > 3000;

#Total Amount Spent per User (SUM)
select u.name, sum(t.amount) as total_spent
from Users u
join Transactions t on u.user_id = t.user_id
where t.status='success'
group by u.name;

#3 Average Transaction Amount per Merchant (AVG)

select m.merchant_name, avg(t.amount) as avg_amount
from Merchants m
join Transactions t on m.merchant_id = t.merchant_id
where t.status='success'
group by m.merchant_name;

#Highest & Lowest Transaction (MAX / MIN)

select max(amount) as highest_txn, min(amount) as lowest_txn
from Transactions
where status='success';

#Cashback Given per User (SUM + GROUP BY)

select u.name, sum(c.cashback_amount) as total_cashback
from CashbackOffers c
join Users u on c.user_id = u.user_id
group by u.name;

