SELECT EmployeeID,BranchID,Salary,
       ROUND(AVG(Salary) OVER (PARTITION BY BranchID),2) AS branch_avg,
       ROUND(Salary-AVG(Salary) OVER (PARTITION BY BranchID),2) AS difference
FROM Employee ORDER BY BranchID,EmployeeID;
