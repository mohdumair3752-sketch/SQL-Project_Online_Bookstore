create database online_bookstore;
drop table if exists books;
create table books(Book_ID serial primary key,
Title varchar (100),
Author varchar (100),
Genre varchar (100),
Published_Year integer,
Price numeric(10,2),
Stock integer
);
--copied data from import by right click on books table...


 create table customers(Customer_ID serial primary key,
Name varchar(100),
Email varchar(100),
Phone integer,
City varchar(100),
Country varchar(100)
);
----copied data from import by right click on customers table...


 create table orders(Order_ID serial primary key,
Customer_ID integer references customers(Customer_ID),
Book_ID integer references books(Book_ID),
Order_Date  varchar(100), 
Quantity integer,
Total_Amount numeric (10,2)
); 

----copied data from import by right click on orders table...


select*from books;
select*from customers;
select*from orders;


--{Basic and Advance Questons}


--(A) Basic Questions:-


--1)Retrieve all books from "Fiction" genre:

select*from books
where genre= 'Fiction';


--2)Find books published after the year 1950:

select*from books
where published_year>1950;


--3)List all customers from canada:

select*from customers
where country= 'Canada';


--4)Show orders placed in november 2023:

select*from orders where order_date
between '2023-10-31' and '2023-12-01';


--5)Retrieve the total stocks of books available:

select sum(stock) as total_stock 
from books;


--6)Find the details of most expensive books:

select*from books order by price desc;


--7)Show all customers who orders more than 1 quantity of a book:

select*from orders 
where quantity> '1';


--8)Retrieve all orders where the total amount exceed $20:

select*from orders 
where total_amount> '20';


--9)List all genres available in the books table:

select distinct genre from books;


--10)Find the book with the lowest stock:

select*from books
order by stock asc limit 1;

select*from books
order by stock limit 1;                                           --(alternate method)


--11)Calculate the total revenue generated from all orders:

select sum(total_amount) as Total_revenue from orders; 


--------------------------------------------------------------------------------------------------------------------------------------


--(B) Advance Questions:-

--1)Retrieve the total number of books sold for each genre:

select*from books;
select*from orders;

select b.genre, sum(o.quantity) as total_books_sold
from orders o join books b on o.book_id=b.book_id
group by b.genre;


--2)Find the average price of books in the 'Fantasy' genre:

select*from books;

select avg(price) as avg_price
from books
where genre='Fantasy';


--3)List customers who have placed at least 2 orders: 

select*from books;
select*from customers;
select*from orders;

select customer_id, count(order_id) as orders_count
from orders
group by customer_id
having count (order_id)>=2;                                        --(without name)

select o.customer_id,c.name, count(order_id) as orders_count
from orders o join customers c on o.customer_id=c.customer_id
group by o.customer_id, c.name
having count (order_id)>=2;                                         --(with name)


--4)Find the most frequently ordered book:

select*from books;
select*from orders;

select o.book_id,b.title ,count(o.order_id) as order_count
from orders o join books b on o.book_id=b.book_id
group by o.book_id,b.title
order by order_count desc limit 1;


--5)Show the top 3 most expensive books of "Fantasy" genre:

select * from books
where genre='Fantasy'
order by (price) desc limit 3;


--6)Retrieve the total quantity of books sold by each author:

select*from books;
select*from orders;

select b.author,sum(o.quantity) as total_books_sold
from orders o join books b on o.book_id=b.book_id
group by b.author;


--7)List the cities where customers who spent over $30 are located:

select*from customers;
select*from orders;

select distinct c.city,o.total_amount
from customers c join orders o on c.customer_id=o.order_id
where o.total_amount>30;


--8)Find the customers who spent the most on orders:

select*from customers;
select*from orders;

select c.customer_id,c.name, sum(total_amount) as total_spent
from orders o join customers c on o.customer_id=c.customer_id
group by c.customer_id, c.name
order by total_spent desc limit 1;


--9)Calculate the stock remaining after fulfilling all orders:

select b.book_id,b.title,b.stock, coalesce (sum (o.quantity),0) as order_quantity,
b.stock- coalesce (sum (o.quantity),0) as remaining_quantity
from books b 
left join orders o on b.book_id=o.book_id
group by b.book_id;





























































