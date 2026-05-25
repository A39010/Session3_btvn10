create database CompanyDB;
create schema company;

create table company.Employees(
    emp_id serial primary key ,
    emp_name varchar(50) not null ,
    dob date ,
    department_id int,
    foreign key (department_id) references company.Departments(department_id)

);

create table company.Departments(
    department_id serial primary key ,
    department_name varchar(50) not null
);

create table company.Projects(
    project_id serial primary key ,
    project_name varchar(100) not null ,
    start_date date default current_date,
    end_date date default current_date

);

create table company.EmployeeProjects(
    emp_id int,
    project_id int ,
    foreign key (emp_id) references company.Employees(emp_id),
    foreign key (project_id) references company.Projects(project_id),
    primary key (emp_id,project_id)

);

