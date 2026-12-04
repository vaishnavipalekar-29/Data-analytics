use bankingdb;
show tables;
-- using banking dabatase (bcoz usme multiple tables hei)

select c.Firstname, c.Lastname, a.AccountID, a.Accounttype, a.Balance, t.TransactionID, t.TransactionDate, t.Amount
from customers c inner join accounts a on c.customer_ID=a.customerid inner join transactions t on a.accountID=t.accountID;

-- self join
-- find pairs with same surname

select * from customers;

select c1.firstname, c2.firstname, c1.lastname
from customers c1 join customers c2
on c1.lastname=c2.lastname and c1.customer_ID <> c2.customer_ID;



