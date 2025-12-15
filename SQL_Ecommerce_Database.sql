# Assignment 1
# 1. Create the E-commerce database.
create database ecommerce;
use ecommerce;

# 2. Create the users table with all constraints.
create table user (user_id int primary key, user_name varchar(20) not null, user_email varchar(30) unique not null, user_phone smallint, user_city varchar(30), account_status varchar(20) default 'Active', created_at datetime not null);

# 3. Create the products table with CHECK constraints.
create table product (product_id int primary key, product_name varchar(20) not null, category varchar(20), price int check (price >= 0), stock int check (stock >= 0), product_status varchar(20) default 'Available');

# 4. Create the orders table with foreign key.
create table orders (order_id int primary key, user_id int not null, foreign key(user_id) references user(user_id), order_date date not null, order_status varchar(20) default 'Pending', total_amount int check(total_amount >= 0));

# 5. Create the order_items table with foreign keys
create table order_items (item_id int primary key, order_id int not null, foreign key(order_id) references orders(order_id), product_id int not null, foreign key(product_id) references product(product_id), quantity int check(quantity > 0), price_at_purchase int check(price_at_purchase >= 0));

# 6. Create the payments table with UNIQUE order_id.
create table payments (payment_id int primary key, order_id int unique, foreign key(order_id) references orders(order_id), payment_method varchar(20), payment_status varchar(20) default 'Pending', payment_date date);

# 7. Add a new column user_address to the users table.
alter table user add user_address varchar(30);

# 8. Modify product_name size to 150.
alter table product modify product_name varchar(150);

# 9. Drop column product_status.
alter table product drop column product_status;

# 10. Delete the payments table.
 drop table payments;
 
# 11. Insert 5 users.
alter table user modify user_phone bigint;
insert into user (user_id, user_name, user_email, user_phone, user_city, account_status, created_at) values
(1, 'Harshita', 'harshita@gmail.com', 1234654321, 'Mumbai', 'Active',"2025-11-20"),
(2, 'Vaishnavi', 'vaishu@gmail.com', 1234567895, 'Pune', 'Inactive', "2024-01-01"),
(3, 'Ashwini', 'ashwini@gmail.com', 3456789063, 'Delhi','Active', "2023-11-08"),
(4, 'Neha', 'neha@gmail.com', 4567890753, 'Bangalore','Inactive', "2025-03-11"),
(5, 'Sneha', 'sneha@gmail.com', 2345678905, 'Hyderabad','Active', "2025-11-23");

# 12. Insert 5 products.
insert into product (product_id, product_name, category, price, stock) values
(101, 'Laptop', 'Electronics', 55000, 10),
(102, 'Headphones', 'Accessories', 1500, 25),
(103, 'Keyboard', 'Accessories', 800, 40),
(104, 'Smartwatch', 'Electronics', 3000, 15),
(105, 'Backpack', 'Travel', 1200, 20);

# 13. Insert 5 orders.
insert into orders (order_id, user_id, order_date, order_status, total_amount) values
(201, 1, "2025-01-10", 'Pending', 55000),
(202, 2, "2025-01-11", 'Pending', 1500),
(203, 3, "2025-01-12", 'Pending', 800),
(204, 4, "2025-01-13", 'Pending', 3000),
(205, 5, "2025-01-14", 'Pending', 1200);

# 14. Insert order_items for 3 orders.
insert into order_items (item_id, order_id, product_id, quantity, price_at_purchase) values
(1, 201, 101, 1, 55000),   
(2, 201, 103, 2, 800),      
(3, 202, 102, 8, 1500),     
(4, 203, 103, 5, 800),     
(5, 203, 105, 7, 1200); 

# 15. Insert payment details.
insert into payments (payment_id, order_id, payment_method, payment_status, payment_date) values
(1, 201, 'UPI', 'Pending', "2025-01-10"),
(2, 202, 'Card', 'Completed', "2025-01-11"),
(3, 203, 'Cash', 'Pending', "2025-01-12"),
(4, 204, 'NetBanking', 'Pending', "2025-01-13"),
(5, 205, 'UPI', 'Completed', "2025-11-20");

# 16. Update stock of a product.
update product set stock = 12 where product_id = 101;
update product set stock = 50 where product_id = 102;
update product set stock = 70 where product_id = 103;
update product set stock = 20 where product_id = 104;
update product set stock = 25 where product_id = 105;

# 17. Update order status.
update orders set order_status = 'Shipped' where order_id = 201;
update orders set order_status = 'Delivered' where order_id = 202;
update orders set order_status = 'Shipped' where order_id = 203;
update orders set order_status = 'Delivered' where order_id = 204;
update orders set order_status = 'Shipped' where order_id = 205;

# 18. Delete inactive user.
delete from user 
where account_status = 'Inactive';

# 19. Delete products with stock 0.
delete from product
where stock = 0;

# 20. Update payment_status to Completed.
 update payments
 set payment_status = 'Completed';
 
# 21. Retrieve users from Mumbai.
select * from user
where user_city = 'Mumbai';

# 22. Fetch products priced between 500 and 2000.
select * from product
where price between 500 and 2000;

# 23. Retrieve distinct categories.
select distinct category
from product;

# 24. List orders from 2024.
select * from orders
where order_date = 2024;

# 25. Display inactive users.
select * from user
where account_status = 'Inactive';

# 26. Fetch total_amount NOT BETWEEN 1000 AND 5000.
select * from orders
where total_amount not between 1000 and 5000;

# 27. List top 5 expensive products.
select * from product
order by price desc
limit 5;

# 28. Display next 5 products using LIMIT OFFSET.
select * from product
order by product_id
limit 5 
offset 5;

# 29. Categories with more than 2 products.
select category, count(*)
from product
group by category
having count(*) > 2;

# 30. Count orders per order_status.
 select order_status, count(*)
 from orders
 group by order_status;
 
# 31. Orders with status Pending or Shipped.
select * from orders
where order_status in ('pending' or 'Shipped');

# 32. Products NOT IN Electronics and Fashion.
select * from product
where category not in ('Electronics' and 'Fashion');

# 33. Users created before 2023.
select * from user
where created_at < "2023-01-01";

# 34. Pending payments.
select * from payments
where payment_status = 'Pending';

# 35. Products sorted by stock desc.
select * from product
order by stock desc;

# 36. Category-wise average price.
select category, avg(price)
from product
group by category;

# 37. Cities with more than 1 user.
select user_city, count(*)
from user
group by user_city
having count(*) > 1;

# 38. Orders >= 5000 and Delivered.
select * from orders
where total_amount >= 5000 and order_status = 'Delivered';

# 39. Products starting with A or B.


# 40. Categories with total stock > 100
 select category, sum(stock)
 from product
 group by category
 having sum(stock) > 100;
 
# 41. Grant SELECT to analytics_user.
create user 'analytics_user@localhost' identified by 'ecommerce20';
grant select on user to 'analytics_user@localhost';

# 42. Revoke INSERT from analytics_user.
revoke insert on user from 'analytics_user@localhost';

# 43. Grant UPDATE on products to inventory_team.
create user 'inventory_team@localhost' identified by 'team123';
grant update on product to 'inventory_team@localhost';

# 44. Revoke all permissions from temp_user.
create user 'temp_user@localhost' identified by 'user123';
grant all on user to 'temp_user@localhost';
revoke all on user from 'temp_user@localhost';

# 45. Grant all privileges on orders to order_manager.
create user 'order_manager@localhost' identified by 'manager123';
grant all on orders to 'order_manager@localhost';

# 46. Start a transaction for new order and payment.
insert into orders (order_id, user_id, order_date, order_status, total_amount) values
(206, 6, "2025-02-15", 'Shipped', 20000),
(207, 7, "2023-02-18", 'Delivered', 14500),
(208, 8, "2025-11-25", 'Pending', 8200),
(209, 9, "2024-03-04", 'Cancelled', 12000),
(210, 10, "2025-10-10", 'Processing', 5600);

# 47. Commit the transaction.
insert into order_items (item_id, order_id, product_id, quantity, price_at_purchase) values
(6, 202, 102, 6, 2300);
commit;

# 48. Rollback transaction if order_items fails.


 
 
# 49. Use SAVEPOINT before updating stock.
savepoint ecommerce_save_point;

# 50. Commit multiple updates
update product set stock = 45 where product_id = 101;
update product set stock = 20 where product_id = 102;
update product set stock = 90 where product_id = 103;
commit;

