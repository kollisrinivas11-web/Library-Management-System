create database library_management;

show databases;
use library_management;
create table books(
book_id int primary key, book_name varchar(220),author text, 
category text,price decimal,quantity int);
INSERT INTO books
    (book_id, book_name, author, category, price, quantity)
VALUES
    (1, 'The Alchemist', 'Paulo Coelho', 'Fiction', 450.00, 20),
    (2, 'Atomic Habits', 'James Clear', 'Self Help', 550.00, 15),
    (3, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 399.00, 25),
    (4, 'Python Crash Course', 'Eric Matthes', 'Programming', 750.00, 10),
    (5, 'Clean Code', 'Robert C. Martin', 'Programming', 850.00, 8),
    (6, 'The Power of Now', 'Eckhart Tolle', 'Self Help', 499.00, 12),
    (7, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 650.00, 18),
    (8, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 300.00, 30),
    (9, 'Think and Grow Rich', 'Napoleon Hill', 'Finance', 350.00, 22),
    (10, 'Introduction to Algorithms', 'Thomas H. Cormen', 'Programming', 1200.00, 5);
 
 create table students(
 student_id int,student_name text,email text,phone varchar(25) unique,city varchar(100));
 INSERT INTO students
(student_id, student_name, email, phone, city)
VALUES
(1, 'Rahul', 'rahul@gmail.com', 9876543210, 'Hyderabad'),
(2, 'Priya', 'priya@gmail.com', 9876543211, 'Chennai'),
(3, 'Arun', 'arun@gmail.com', 9876543212, 'Bangalore'),
(4, 'Sneha', 'sneha@gmail.com', 9876543213, 'Mumbai'),
(5, 'Kiran', 'kiran@gmail.com', 9876543214, 'Delhi'),
(6, 'Anjali', 'anjali@gmail.com', 9876543215, 'Pune'),
(7, 'Vikram', 'vikram@gmail.com', 9876543216, 'Vizag'),
(8, 'Divya', 'divya@gmail.com', 9876543217, 'Kochi'),
(9, 'Ravi', 'ravi@gmail.com', 9876543218, 'Kolkata'),
(10, 'Neha', 'neha@gmail.com', 9876543219, 'Jaipur');

CREATE TABLE issued_books (
    issue_id INT primary key,book_id INT,student_id INT,
    issue_date DATE,return_date DATE,
    foreign key (book_id) references books(book_id),
    foreign key (student_id) references students(student_id)
);
INSERT INTO issued_books
(issue_id, book_id, student_id, issue_date, return_date)
VALUES
(1, 1, 1, '2026-09-01', '2026-09-10'),
(2, 2, 2, '2026-09-02', '2026-09-12'),
(3, 3, 3, '2026-09-03', '2026-09-13'),
(4, 4, 4, '2026-09-04', '2026-09-14'),
(5, 5, 5, '2026-09-05', '2026-09-15'),
(6, 6, 6, '2026-09-06', '2026-09-16'),
(7, 7, 7, '2026-09-07', '2026-09-17'),
(8, 8, 8, '2026-09-08', '2026-09-18'),
(9, 9, 9, '2026-09-09', '2026-09-19'),
(10, 10, 10, '2026-09-10', '2026-09-20');

show tables;
select * from books;
select * from issued_books;
select * from students;

# Display all books..
select book_name 
from books;

# Display all students...
select student_id,student_name 
from students;

# Display books with price greater than ₹500...
select book_name,price 
from books
 where price >500;
#  Display books belonging to the `Programming` category..
select book_name,category,quantity 
from books
 where category = 'programming'; 
 
# Display students from `Visakhapatnam`. 
select student_name,city 
from students 
where city = 'vizag';

# Display books in ascending order of price.
select * from books 
   order by price asc;

 # Display books in descending order of price.
 select * from books 
       order by price desc;
       
# Find the total number of books.
select sum(quantity) as 
   total_books from books;   

 # Find the average price of books.
select avg(price) as
   avg_price 
      from books;

# Find the highest book price.
select max(price) as
   highest_price
        from books ;

# Find the lowest book price.
select min(price) as 
  lowest_price 
      from books;

#  Display students whose names start with `A`.
select student_name,city 
from students 
where student_name like 'A%';
 
# Display books whose names contain 'Python`. 
select * from books 
where book_name like '%python%' ;

# Update the price of a book.
update books 
set price = 777 where
 book_id = 4;

# Update a student's phone number.
update students set 
phone = 9951952310 where 
student_id = 5;

# Delete one student record.
delete from students where student_id = 1;

 # Display issued book details.
 select * from issued_books;
 
# Display books that are currently not returned. 
select * from issued_books
     where return_date is null;
     
# Count the number of issued books.
select count(*) as 
count_books from issued_books;     
 
# Display book details along with the student who issued them using a JOIN.
select * from books b
join issued_books ib
  on b.book_id = ib.book_id
join students s 
  on ib.student_id = s.student_id;
  
  select * from books where price <550;
  select author, book_name,quantity from books where quantity <22;
  select author, book_name,price,quantity from books b
  left join issued_books ib
   on b.book_id = ib.book_id
 left join students s
   on ib.student_id =s.student_id; 
