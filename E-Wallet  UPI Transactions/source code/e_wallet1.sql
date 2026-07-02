create database e_wallet;
use e_wallet;
-- Users table
create table Users(
    user_id int primary key auto_increment,
    name varchar(100),
    mobile varchar(15) unique
);

-- Bank Accounts table
create table BankAccounts(
    account_id int primary key auto_increment,
    user_id int,
    bank_name varchar(100),
    balance decimal(10,2),
    foreign key (user_id) references Users(user_id)
);

-- Merchants table
create table Merchants(
    merchant_id int primary key auto_increment,
    merchant_name varchar(100)
);

-- Transactions table
create table Transactions(
    txn_id int primary key auto_increment,
    user_id int,
    merchant_id int,
    amount decimal(10,2),
    status varchar(20), -- success / failed
    txn_time datetime,
    foreign key (user_id) references Users(user_id),
    foreign key (merchant_id) references Merchants(merchant_id)
);

-- Cashback table
create table CashbackOffers(
    offer_id int primary key auto_increment,
    user_id int,
    txn_id int,
    cashback_amount decimal(10,2),
    foreign key (user_id) references Users(user_id),
    foreign key (txn_id) references Transactions(txn_id)
);
select * from BankAccounts;
select * from Merchants;
select * from Transactions;
select * from CashbackOffers;


