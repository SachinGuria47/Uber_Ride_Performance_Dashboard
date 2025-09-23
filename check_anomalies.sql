-- to check anomalies as this data is retrieved from kaggle and as its a synthetic data may be made using an AI so had to check useless data 


select * from uber_data
where `Incomplete Rides`= 1 AND `Booking Value` != 0 AND (`Cancelled Rides by Driver` =1 OR `Cancelled Rides by Customer` = 1);

-- to check if there are any rows that are illogical for the analysis or you can say to check junk data.
SELECT *
FROM uber_data
WHERE `Incomplete Rides` = 0
  AND `Incomplete Rides Reason` = 'Complete Ride'
  AND ( `Ride Distance` = 0 OR `Ride Distance` IS NULL )
  AND ( `Booking Value` = 0 OR `Booking Value` IS NULL )
  AND `Cancelled Rides by Driver` = 0
  AND `Cancelled Rides by Customer` = 0;
  
  
  -- removing the junk data 
DELETE
FROM uber_data
WHERE `Incomplete Rides` = 0
  AND `Incomplete Rides Reason` = 'Complete Ride'
  AND ( `Ride Distance` = 0 OR `Ride Distance` IS NULL )
  AND ( `Booking Value` = 0 OR `Booking Value` IS NULL )
  AND `Cancelled Rides by Driver` = 0
  AND `Cancelled Rides by Customer` = 0;

