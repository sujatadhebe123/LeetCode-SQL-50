# Write your MySQL query statement below


select id,max(case when month='Jan' then Revenue else null 
end) as Jan_Revenue,
max(case when month='Feb' then Revenue else null 
end) as Feb_Revenue,
max(case when month='Mar' then Revenue else null 
end) as Mar_Revenue,
max(case when month='Apr' then Revenue else null 
end) as Apr_Revenue,
max(case when month='May' then Revenue else null 
end) as May_Revenue,
max(case when month='Jun' then Revenue else null 
end) as Jun_Revenue,
max(case when month='Jul' then Revenue else null 
end) as Jul_Revenue,
max(case when month='Aug' then Revenue else null 
end) as Aug_Revenue,
max(case when month='Sep' then Revenue else null 
end) as Sep_Revenue,
max(case when month='Oct' then Revenue else null 
end) as Oct_Revenue,
max(case when month='Nov' then Revenue else null 
end) as Nov_Revenue,
max(case when month='Dec' then Revenue else null 
end) as Dec_Revenue

from Department
group by id