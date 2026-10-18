WITH bands AS (
 SELECT EmployeeID,Salary,ROUND(Salary/200000)*200000 AS salary_band
 FROM Employee
)
SELECT EmployeeID,Salary,salary_band,
       RANK() OVER (ORDER BY salary_band DESC) AS rank_with_gaps,
       DENSE_RANK() OVER (ORDER BY salary_band DESC) AS dense_position
FROM bands ORDER BY salary_band DESC,EmployeeID;
