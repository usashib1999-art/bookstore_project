
create database bookstore;

-- 1) Retrieve all books in the "Fiction" genre

SELECT * FROM Books 
WHERE Genre='Fiction';

-- 2) Find books published after the year 1950

select *
from books
where Published_Year>1950;

-- 3) List all customers from the Canada

select * 
from customers
where Country = "Canada";


-- 4) Show orders placed in November 2023

SET SQL_SAFE_UPDATES = 0;
 alter table orders
 add column Order_date_new date;
 
update orders
set Order_date_new = str_to_date(Order_Date , "%d-%m-%Y");
 
alter table orders
drop column order_date;

select *
from orders
where Order_date_new between '2023-11-01' and '2023-11-30';

-- 5) Retrieve the total stock of books available

select sum(stock) as total_stocks
from books ;

-- 6) Find the details of the most expensive book

SELECT 
    *
FROM
    books
ORDER BY price DESC
LIMIT 1;


-- 7) Show all the customers who ordered more than 1 quantity of a book

select *
from customers as c inner join orders as o on c.customer_id = o.customer_id
where quantity > 1;


-- 8) retrieve all orders where the total amount exceeds $20

select *
from orders where Total_Amount > 20;


-- 9) list all genres available in the book table

select distinct genre 
from books;

-- 10) find the book with the lowest stock

select *
from books
order by stock asc
limit 1;


-- 11) claculate the total revenue generated from all orders 

select round(sum(Total_amount),2) as total_revenue_generated
from orders;


-- 12) Retrieve the total number of books sold for each genre 

select genre, sum(o.quantity)
from books as b inner join orders as o on o.book_id = b.book_id
group by genre;

-- 13) find the average price of books in the "Fantasy" genre

select round(avg(price), 3) as avg_price
from books
where genre = "Fantasy";

-- 14) list the customers who have placed at least 2 orders

select o.Customer_ID , c.name, count(o.order_id)
from customers as c inner join orders as o on c.customer_id = o.customer_id
group by o.Customer_ID , c.name
having count(o.order_id) >= 2;
 
-- 15) find the most frequently ordered book

select b.book_id, b.title , count(o.quantity)
from books as b join orders as o on b.book_id = o.book_id
group by book_id, title
order by count(o.quantity) desc
limit 1;

-- show the top 3 most expensive books of 'fantasy' genre.

select *
from books 
where genre = 'fantasy'
order by price desc
limit 3;


-- Retrieve the total quantity of books sold by each author

select b.author, sum(o.quantity) as total_quantity
from books as b join orders as o on b.book_id = o.book_id
group by author;

-- list the cities where customers who spent over $30 are located.

select c.city, c.name, o.Total_Amount
from customers as c join orders as o on c.customer_id = o.customer_id
where total_amount > 30;


-- find the customer who spent the most on orders 

SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_Spent
FROM orders o JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent Desc 
LIMIT 1;

-- Calculate the stock remaining after fulfilling all orders

SELECT b.Book_ID, b.Title, b.Stock, SUM(o.Quantity)AS Total_Ordered, b.Stock - SUM(o.Quantity) AS Remaining_Stock
FROM Books AS b LEFT JOIN Orders AS o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock
ORDER BY b.Book_ID;

 



