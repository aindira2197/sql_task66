SELECT 
    CONCAT(ROUND(SUM(CASE WHEN status = 'Churned' THEN 1 ELSE 0 END) / COUNT(user_id) * 100, 2), '%') AS ChurnRate,
    COUNT(DISTINCT user_id) AS TotalUsers,
    COUNT(DISTINCT CASE WHEN status = 'Active' THEN user_id END) AS ActiveUsers,
    COUNT(DISTINCT CASE WHEN status = 'Churned' THEN user_id END) AS ChurnedUsers
FROM 
    (
    SELECT 
        user_id,
        MAX(CASE WHEN date = (SELECT MAX(date) FROM orders) THEN 'Active' ELSE 'Churned' END) AS status
    FROM 
        orders
    GROUP BY 
        user_id
    ) AS ChurnedUsersTable
UNION ALL
SELECT 
    CONCAT(ROUND(SUM(CASE WHEN status = 'Churned' THEN 1 ELSE 0 END) / COUNT(user_id) * 100, 2), '%') AS ChurnRate,
    COUNT(DISTINCT user_id) AS TotalUsers,
    COUNT(DISTINCT CASE WHEN status = 'Active' THEN user_id END) AS ActiveUsers,
    COUNT(DISTINCT CASE WHEN status = 'Churned' THEN user_id END) AS ChurnedUsers
FROM 
    (
    SELECT 
        user_id,
        MAX(CASE WHEN date = (SELECT MAX(date) FROM orders WHERE country = 'USA') THEN 'Active' ELSE 'Churned' END) AS status
    FROM 
        orders
    WHERE 
        country = 'USA'
    GROUP BY 
        user_id
    ) AS ChurnedUsersTable_USA
UNION ALL
SELECT 
    CONCAT(ROUND(SUM(CASE WHEN status = 'Churned' THEN 1 ELSE 0 END) / COUNT(user_id) * 100, 2), '%') AS ChurnRate,
    COUNT(DISTINCT user_id) AS TotalUsers,
    COUNT(DISTINCT CASE WHEN status = 'Active' THEN user_id END) AS ActiveUsers,
    COUNT(DISTINCT CASE WHEN status = 'Churned' THEN user_id END) AS ChurnedUsers
FROM 
    (
    SELECT 
        user_id,
        MAX(CASE WHEN date = (SELECT MAX(date) FROM orders WHERE country = 'Canada') THEN 'Active' ELSE 'Churned' END) AS status
    FROM 
        orders
    WHERE 
        country = 'Canada'
    GROUP BY 
        user_id
    ) AS ChurnedUsersTable_Canada
UNION ALL
SELECT 
    CONCAT(ROUND(SUM(CASE WHEN status = 'Churned' THEN 1 ELSE 0 END) / COUNT(user_id) * 100, 2), '%') AS ChurnRate,
    COUNT(DISTINCT user_id) AS TotalUsers,
    COUNT(DISTINCT CASE WHEN status = 'Active' THEN user_id END) AS ActiveUsers,
    COUNT(DISTINCT CASE WHEN status = 'Churned' THEN user_id END) AS ChurnedUsers
FROM 
    (
    SELECT 
        user_id,
        MAX(CASE WHEN date = (SELECT MAX(date) FROM orders WHERE country = 'Mexico') THEN 'Active' ELSE 'Churned' END) AS status
    FROM 
        orders
    WHERE 
        country = 'Mexico'
    GROUP BY 
        user_id
    ) AS ChurnedUsersTable_Mexico;