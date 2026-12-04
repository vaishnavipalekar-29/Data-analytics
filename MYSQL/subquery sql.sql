-- a subquery is a query written inside the SQL query.


-- find the details of 2nd highest salary employee

select max(salary) from employee
where salary < (Select max(salary) from employee);

-- find accounts whose balance is greater than the average account balance

select * from accounts 
where balance > (select avg(balance) from accounts);

-- find the accounts with account details with highest balance

select * from accounts
 where balance = (select max (balance) from accounts);
 
 -- find loans gretaer than average loans
 
 select * from loans
 where LoanAmount > (select avg(LoanAmount) from loans);
 
 -- find accounts details whose balance is equal to account_id 101
 
 select * from accounts
 where balance = (select balance from accounts where AccountID=101);
 
  -- find accounts details whose balance is less than to account_id 101
  
   select * from accounts
 where balance < (select balance from accounts where AccountID=101);
 
 -- find the largest loan
 
 select * from loans
 where loanamount = (select max(loanamount) from loans);
 
 -- find loans with interest rate higher than avg intrest rate
 
 select * from loans
 where InterestRate > (select avg(InterestRate) from loans);
 
 -- find loans with the same amount as loan 20
 
 select * from loans
 where loanamount = (Select loanamount from loans where loanID=20);
 
 
 -- multiple row subquery
 -- IN, NOT IN, ALL, ANY, EXISTs
 
 -- find customer who have teaken a loan gretaer than 100,000.
 
 select * from customers
 where customer_ID in
 (select customerid from loans where loanamount>100000);
 
 -- find customers who have not taken loan
 
  select * from customers
 where customer_ID in
 (select customerid from loans);
 
 -- -- find customers who have not taken loan
 
  select * from customers
 where customer_ID not in
 (select customerid from loans);
 
 -- find the accounts details of customer who have taken a loan greater than 500000
 
 select * from accounts
 where customerID in 
 (select customerID from loans where loanamount>500000);
 
 -- any
 -- find account details of a customer whose balance is greater than any saving account
 
 select * from accounts
 where balance > any 
 (Select balance from accounts where accounttype='savings');
 
 -- find the transactions with an amount greater than any deposit transactions
 
 select * from transactions
 where amount> any
 (select amount from transactions where TransactionType='deposit');
 
 -- all
 -- find accounts with balance greater than all saving accounts.
 
 select * from accounts
 where balance < all 
 (select balance from accounts where accounttype='savings');
 
 -- find loans with amount greater than all loan taken by customer 101
 
 select * from loans
 where loanamount > all
( select loanamount from loans where CustomerID=101);

-- find loans with same amount, interestrate as loan taken by 101

select * from loans where (loanamount, interestrate) in
(select loanamount, interestrate from loans where customerid=1);
 