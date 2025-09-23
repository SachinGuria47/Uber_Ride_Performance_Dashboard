USE uber;

-- changing the datatypes
ALTER TABLE uber_data
    MODIFY COLUMN Date DATE,
    MODIFY COLUMN Time TIME,
    MODIFY COLUMN `Booking ID` VARCHAR(20),
    MODIFY COLUMN `Booking Status` VARCHAR(100),
    MODIFY COLUMN `Customer ID` VARCHAR(20),
    MODIFY COLUMN `Vehicle Type` VARCHAR(50),
    MODIFY COLUMN `Pickup Location` VARCHAR(100),
    MODIFY COLUMN `Drop Location` VARCHAR(100),
    MODIFY COLUMN `Avg VTAT` DECIMAL(5,2),
    MODIFY COLUMN `Avg CTAT` DECIMAL(5,2),
    MODIFY COLUMN `Cancelled Rides by Customer` INT,
    MODIFY COLUMN `Reason for cancelling by Customer` VARCHAR(100),
    MODIFY COLUMN `Cancelled Rides by Driver` INT,
    MODIFY COLUMN `Driver Cancellation Reason` VARCHAR(100),
    MODIFY COLUMN `Incomplete Rides` INT,
    MODIFY COLUMN `Incomplete Rides Reason` VARCHAR(100),
    MODIFY COLUMN `Booking Value` DECIMAL(10,2),
    MODIFY COLUMN `Ride Distance` DECIMAL(6,2),
    MODIFY COLUMN `Driver Ratings` DECIMAL(3,2),
    MODIFY COLUMN `Customer Rating` DECIMAL(3,2),
    MODIFY COLUMN `Payment Method` VARCHAR(50);
