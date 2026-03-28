-- Q1
SELECT DISTINCT EMP_ID, FIRST_NAME, LAST_NAME, salary
FROM employee
WHERE  salary = (SELECT MAX(salary)
FROM employee
WHERE salary < (SELECT MAX(salary) FROM employee)
)
ORDER BY EMP_ID
LIMIT 3;

-- Q2:

SELECT MAX(salary) AS second_highest_salary
FROM employee
WHERE salary < (SELECT MAX(salary) FROM employee);

-- Q3:

SELECT OPEN_BRANCH_ID, AVG(PENDING_BALANCE) AS avg_pending_balance
FROM account
WHERE STATUS = 'ACTIVE'
GROUP BY OPEN_BRANCH_ID
HAVING AVG(PENDING_BALANCE) < 4300;

-- QD:

SELECT EMP_ID, FIRST_NAME, LAST_NAME, salary
FROM employee
ORDER BY EMP_ID
LIMIT 5 OFFSET 0;

-- LIMIT is page size, OFFSET skips (page-1)*size rows. Order is required for stable paging.
-- Pagination means breaking large data into small pages so everything doesn’t load at once.
-- In SQL LIMIT shows how many records to display and OFFSET skips some records.This makes data faster to load and easier to use

-- QE:
SELECT COUNT(*) AS total_branches
FROM branch;