create database testss8;
use testss8;
     create table companyDB(
     dept_id int primary key auto_increment not null,
     dept_name varchar(100) not null,
     location varchar(100)
     );
     create table employee (
     emp_id int primary key  auto_increment not null,
     emp_name varchar(100) not null,
     gender int default(1),
     birth_date date,
     salary  decimal,
     dept_id int,
     foreign key (dept_id) references companyDB(dept_id)
     );
      create table project (
      project_id int primary key auto_increment not null,
      project_name varchar(150) not null,
      emp_id int,
      foreign key (emp_id) references employee(emp_id),
      start_date date default (current_date()) ,
      end_date date
      );
      alter  table employee 
	  add email varchar(100) unique;
      -- câu 3
      insert into companyDB ( dept_id, dept_name,location)
      values
      (1,'IT', 'Ha Noi'),
      (2,'HR', 'HCM'),
      (1,'Marketing', 'Da Nang');
      
      insert into employee(  emp_id,emp_name,gender, birth_date,salary,dept_id,email)
      values
     ( 1,' Nguyen Van A', 1,  1990-01-15 , 1500,  1 ,'a@gmail.com'),
     ( 2, 'Tran Thi B' ,0 ,1995-05-20 ,1200 ,1, 'b@gmail.com'),
     ( 3, 'Le Minh C' ,1 , 1988-10-10 ,2000 ,2, 'c@gmail.com'),
     ( 4,' Pham Thi D', 0, 1992-12-05, 1800, 3, 'd@gmail.com');
      insert into project (project_id,project_name,emp_id, start_date, end_date)
      values
      (101,' WeWebsite', 'Redesign' ,1,  2024-01-01, 2024-06-01),
      (102 , 'Recruruitment' 'System', 3, 2024-02-01, 2024-08-01),
      ( 103, 'Marketing', 'Campaign', 4 , 2024-03-01 ,NULL);
      --  update  employee
     --   set salary = salary + 200
     select emp_name, salary, dept_name
     from employee
     inner join companyDB
     
       
     
      
      
      
      