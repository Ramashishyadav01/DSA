-- Write your PostgreSQL query statement below
SELECT
    s.user_id,
    COALESCE(
        ROUND(
            COUNT(c.action = 'confirmed' OR NULL)::NUMERIC
            / NULLIF(COUNT(c.user_id), 0),
            2
        ),
        0.00
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id;