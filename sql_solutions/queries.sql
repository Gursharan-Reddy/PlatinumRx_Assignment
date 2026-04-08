-- SECTION A: HOTEL MANAGEMENT SYSTEM [cite: 2]
-- 1. User ID and last booked room [cite: 3]
SELECT user_id, room_no
FROM (
    SELECT user_id, room_no, 
           ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY booking_date DESC) as rn
    FROM bookings
) t WHERE rn = 1;

-- 2. Total billing for November 2021 [cite: 4]
SELECT b.booking_id, SUM(bc.item_quantity * i.item_rate) as total_billing
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.booking_date LIKE '2021-11%'
GROUP BY b.booking_id;

-- SECTION B: CLINIC MANAGEMENT SYSTEM [cite: 16]
-- 1. Revenue per sales channel [cite: 17]
SELECT sales_channel, SUM(amount) as total_revenue
FROM clinic_sales
GROUP BY sales_channel;

-- 3. Month-wise Revenue, Expense, and Profit [cite: 19]
SELECT 
    MONTH(datetime) as month,
    SUM(CASE WHEN type = 'sale' THEN amount ELSE 0 END) as revenue,
    SUM(CASE WHEN type = 'expense' THEN amount ELSE 0 END) as expense,
    (SUM(CASE WHEN type = 'sale' THEN amount ELSE 0 END) - SUM(CASE WHEN type = 'expense' THEN amount ELSE 0 END)) as profit
FROM (
    SELECT datetime, amount, 'sale' as type FROM clinic_sales
    UNION ALL
    SELECT datetime, amount, 'expense' as type FROM expenses
) combined
GROUP BY MONTH(datetime);
