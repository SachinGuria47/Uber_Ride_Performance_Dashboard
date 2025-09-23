USE uber;
-- cleaning the data

-- check Null values 
SELECT 
    SUM(CASE WHEN `Avg VTAT` IS NULL OR `Avg VTAT` = 0 OR `Avg VTAT` = '' THEN 1 ELSE 0 END) AS missing_vtat,
    SUM(CASE WHEN `Avg CTAT` IS NULL OR `Avg CTAT` = 0 OR `Avg CTAT` = '' THEN 1 ELSE 0 END) AS missing_ctat,
    SUM(CASE WHEN `Booking Value` IS NULL THEN 1 ELSE 0 END) AS missing_value,
    SUM(CASE WHEN `Ride Distance` IS NULL THEN 1 ELSE 0 END) AS missing_distance,
    SUM(CASE WHEN `Driver Ratings` IS NULL THEN 1 ELSE 0 END) AS missing_driver_rating,
    SUM(CASE WHEN `Customer Rating` IS NULL THEN 1 ELSE 0 END) AS missing_customer_rating,
    SUM(CASE WHEN `Payment Method` IS NULL OR `Payment Method` = '' OR `Payment Method` = 0 THEN 1 ELSE 0 END) AS missing_payment
FROM uber_data;

-- imputing necessary missing values
SET SQL_SAFE_UPDATES = 0;

-- Fill missing Avg VTAT with average
UPDATE uber_data u
JOIN (SELECT ROUND(AVG(`Avg VTAT`),1) AS avg_val FROM uber_data WHERE `Avg VTAT` IS NOT NULL) t
ON 1=1
SET u.`Avg VTAT` = t.avg_val
WHERE u.`Avg VTAT` IS NULL;

-- Fill missing Avg CTAT with average
UPDATE uber_data AS u
JOIN (SELECT ROUND(AVG(`Avg CTAT`),1) AS avg_val FROM uber_data WHERE `Avg CTAT` IS NOT NULL) AS t
ON 1=1
SET u.`Avg CTAT` = t.avg_val
WHERE u.`Avg CTAT` IS NULL;

-- set all null or blank values of booking_value to 0
UPDATE uber_data
SET `Booking Value` = 0.0
WHERE `Booking Value` IS NULL;

-- If cancelled rides by customer is NULL, set to 0
UPDATE uber_data
SET `Cancelled Rides by Customer` = 0
WHERE `Cancelled Rides by Customer` IS NULL;

-- If cancelled rides by driver is NULL, set to 0
UPDATE uber_data
SET `Cancelled Rides by Driver` = 0
WHERE `Cancelled Rides by Driver` IS NULL;

-- Cancellation reasons -  replace NULL with 'Not Cancelled'
UPDATE uber_data
SET `Reason for cancelling by Customer` = 'Not Cancelled'
WHERE `Reason for cancelling by Customer` IS NULL;

UPDATE uber_data
SET `Driver Cancellation Reason` = 'Not Cancelled'
WHERE `Driver Cancellation Reason` IS NULL;

-- If Incomplete Rides is NULL, set to 0 and where cancelled by customer or driver is 0 
UPDATE uber_data
SET `Incomplete Rides` = 0
WHERE `Incomplete Rides` IS NULL  AND (`Cancelled Rides by Driver` = 0 AND `Cancelled Rides by Customer` = 0);

UPDATE uber_data
SET `Incomplete Rides` = 1
WHERE `Incomplete Rides` IS NULL  AND (`Cancelled Rides by Driver` = 1 OR `Cancelled Rides by Customer` = 1);

-- If Incomplete Rides Reason is NULL, set to 'Not Incomplete'
UPDATE uber_data
SET `Incomplete Rides Reason` = 'complete ride'
WHERE `Incomplete Rides Reason` IS NULL AND (`Cancelled Rides by Driver` = 0 AND `Cancelled Rides by Customer` = 0);

SET SQL_SAFE_UPDATES = 0;


SELECT * FROM uber_data
WHERE `Ride Distance` IS Null ;
 
-- repalcing NULL value of the ride distance by 0
UPDATE uber_data
SET `Ride Distance` = 0
WHERE `Ride Distance` IS NULL;








