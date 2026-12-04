# Write your MySQL query statement below
# subquery used here and we cannot used directly where with aggregate functions..
SELECT IFNULL(
    (SELECT DISTINCT salary 
     FROM Employee
     ORDER BY salary DESC
     LIMIT 1 OFFSET 1),
    NULL
)AS SecondHighestSalary;