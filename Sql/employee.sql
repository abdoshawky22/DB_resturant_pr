CREATE TABLE Employee (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL check (position in ('manager','cashier','waiter','chef','cleaner','receptionest')),
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
    phone VARCHAR(20) NOT NULL unique,
    hire_date DATE NOT NULL
);
