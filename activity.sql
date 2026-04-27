-- -- Create the DEPARTMENT table if it does not exist
-- CREATE TABLE IF NOT EXISTS DEPARTMENT (
--     EMPLOYEE_ID TEXT,
--     NAME TEXT,
--     DEPARTMENT_ID TEXT,
--     MANAGER_ID TEXT,
--     SALARY REAL
-- );
-- -- Insert sample data into the DEPARTMENT table
-- INSERT INTO DEPARTMENT (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY) VALUES
-- ('100', 'STEVEN KING', '90', '100', 24000),
-- ('101', 'NEENA KOCHCAR', '90', '100', 17000),
-- ('102', 'LEX DEHAAN', '90', '102', 9000),
-- ('103', 'BRUCE LEE', '60', '103', 4800),
-- ('104', 'DIANA WILLS', '60', '103', 25000),
-- ('105', 'VALLI PATOR', '50', '100', 4200),
-- ('106', 'LUV HAMI', '60', '102', 5000),
-- ('107', 'DAVID AUSTIN', '90', '100', 6000);

SELECT * FROM DEPARTMENT;

-- --111 Query to count the number of employees in each department
SELECT department_id AS "Department Code",
    COUNT(*) AS "No of Employees"
FROM DEPARTMENT
GROUP BY department_id;

--2222 Query to sum the salary of each department
SELECT department_id, SUM(salary)
FROM DEPARTMENT
GROUP BY department_id;

-- -- 3333Query to count the number of employees and sum the salary in each department
SELECT department_id AS "Department Code",
    COUNT(*) AS "No of Employees",
    SUM(salary) AS "Total Salary"
FROM DEPARTMENT
GROUP BY department_id;

-- --4444 Query to sum the salary of employees with a specific manager
SELECT department_id AS "Department Code",
    SUM(salary) AS "Total Salary"
FROM DEPARTMENT
GROUP BY department_id;


-- -- 555Query to find departments with more than 2 employees
SELECT department_id, COUNT(*) AS "No. of Employees"
FROM DEPARTMENT
GROUP BY department_id
HAVING COUNT(*) > 2;

SELECT department_id,
    AVG(salary) AS "Average Salary"
FROM DEPARTMENT
GROUP BY department_id;

-- -- 777 Query to find the highest salary in each department
SELECT department_id,
    MAX(salary) AS "Highest Salary"
FROM DEPARTMENT
GROUP BY department_id;

-- Query to find the highest salary in the whole company
SELECT MAX(salary) AS "Highest Company Salary"
FROM DEPARTMENT;

-- Query to find the top 3 highest paid employees in the company
SELECT NAME, SALARY
FROM DEPARTMENT
ORDER BY SALARY DESC;



-- Query to find employees whose names start with 'D'
SELECT NAME
FROM DEPARTMENT
WHERE NAME LIKE 'D%';