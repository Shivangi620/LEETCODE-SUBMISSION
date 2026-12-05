CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
    Declare offset_value INT;
    SET offset_value = N - 1;
  RETURN (
      # Write your MySQL query statement below.  
      select distinct salary
     from Employee
     order by salary Desc 
     limit offset_value , 1
  );
END