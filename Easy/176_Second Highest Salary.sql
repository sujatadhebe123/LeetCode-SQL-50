/*select max(e1.salary) as SecondHighestSalary 
 from Employee e1 inner join Employee e2
on e1.salary<e2.salary;
*/

select max(salary) as SecondHighestSalary
from Employee
where salary<(
    select max(salary)
    from Employee
);