# Write your MySQL query statement below
# subquery used here and we cannot used directly where with aggregate functions..
#Inner query -->> find the second highest salary
#Outer query ->> identify the null  values..
#outer alias -->> gives the column name...
-- SELECT IFNULL(
--     (SELECT DISTINCT salary 
--      FROM Employee
--      ORDER BY salary DESC
--      LIMIT 1 OFFSET 1),
--     NULL
-- )AS SecondHighestSalary;

select ifnull(
   (
    select MAX(Salary)
    from Employee
    where salary < 
    (select MAX(Salary)
    from Employee
    )
   ),
   NULL
) as SecondHighestSalary;