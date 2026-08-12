CREATE DATABASE VehicleMaintenanceDB;
USE VehicleMaintenanceDB;
CREATE TABLE VehicleData (
    Vehicle_ID VARCHAR(20) PRIMARY KEY,
    Make VARCHAR(50),
    Model VARCHAR(50),
    Manufacture_Year INT,
    Vehicle_Age_Years INT,
    Odometer_KM INT,
    Fuel_Type VARCHAR(20),
    Transmission_Type VARCHAR(20),
    Last_Service_Date DATE,
    Days_Since_Last_Service INT,
    Recommended_Service_Interval_Days INT,
    Engine_Oil_Life_Percent DECIMAL(5,2),
    Coolant_Level_Percent DECIMAL(5,2),
    Battery_Voltage DECIMAL(5,2),
    Battery_Age_Months INT,
    Brake_Pad_Thickness_Front_mm DECIMAL(5,2),
    Brake_Pad_Thickness_Rear_mm DECIMAL(5,2),
    Tire_Tread_Depth_mm DECIMAL(5,2),
    Tire_Pressure_PSI DECIMAL(5,2),
    Air_Filter_Condition VARCHAR(20),
    Cabin_Filter_Condition VARCHAR(20),
    Transmission_Fluid_Condition VARCHAR(20),
    Suspension_Condition VARCHAR(20),
    AC_Gas_Level_Percent DECIMAL(5,2),
    Engine_Temperature_C DECIMAL(5,2),
    Fuel_Efficiency_Current_kmpl DECIMAL(5,2),
    Fuel_Efficiency_Rated_kmpl DECIMAL(5,2),
    Vibration_Level VARCHAR(20),
    Unusual_Noise_Present VARCHAR(10),   -- Yes/No
    Unusual_Noise_Type VARCHAR(50),
    Warning_Light_Active VARCHAR(10),    -- Yes/No
    Check_Engine_Light VARCHAR(10),      -- Yes/No
    Previous_Repairs_Count INT,
    Part_Needing_Repair VARCHAR(100),
    Servicing_Required VARCHAR(10),      -- Yes/No
    Recommended_Action VARCHAR(200),
    Urgency_Level VARCHAR(20),
    Estimated_Repair_Cost_INR DECIMAL(10,2)
);

select * from VehicleData;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/vehicle_service_repair_dataset.csv'
INTO TABLE VehicleData
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    Vehicle_ID,
    Make,
    Model,
    Manufacture_Year,
    Vehicle_Age_Years,
    Odometer_KM,
    Fuel_Type,
    Transmission_Type,
    Last_Service_Date,
    Days_Since_Last_Service,
    Recommended_Service_Interval_Days,
    Engine_Oil_Life_Percent,
    Coolant_Level_Percent,
    Battery_Voltage,
    Battery_Age_Months,
    Brake_Pad_Thickness_Front_mm,
    Brake_Pad_Thickness_Rear_mm,
    Tire_Tread_Depth_mm,
    Tire_Pressure_PSI,
    Air_Filter_Condition,
    Cabin_Filter_Condition,
    Transmission_Fluid_Condition,
    Suspension_Condition,
    AC_Gas_Level_Percent,
    Engine_Temperature_C,
    Fuel_Efficiency_Current_kmpl,
    Fuel_Efficiency_Rated_kmpl,
    Vibration_Level,
    Unusual_Noise_Present,
    Unusual_Noise_Type,
    Warning_Light_Active,
    Check_Engine_Light,
    Previous_Repairs_Count,
    Part_Needing_Repair,
    Servicing_Required,
    Recommended_Action,
    Urgency_Level,
    Estimated_Repair_Cost_INR
);

SELECT * FROM VehicleData LIMIT 10;
-- 1. Which vehicles are overdue for service?

SELECT Vehicle_ID, Make, Model, Last_Service_Date, Days_Since_Last_Service, Recommended_Service_Interval_Days
FROM VehicleData
WHERE Days_Since_Last_Service > Recommended_Service_Interval_Days;

-- 2. What are the top 5 vehicles with the highest repair cost?

SELECT Vehicle_ID, Make, Model, Estimated_Repair_Cost_INR
FROM VehicleData
ORDER BY Estimated_Repair_Cost_INR DESC
LIMIT 5;

-- 3. Which vehicles have weak batteries?

SELECT Vehicle_ID, Battery_Voltage, Battery_Age_Months
FROM VehicleData
WHERE Battery_Voltage < 12.0 OR Battery_Age_Months > 36;


-- 4. Which vehicles are underperforming in fuel efficiency?
SELECT Vehicle_ID, Make, Model, Fuel_Efficiency_Current_kmpl, Fuel_Efficiency_Rated_kmpl
FROM VehicleData
WHERE Fuel_Efficiency_Current_kmpl < Fuel_Efficiency_Rated_kmpl * 0.8;

-- 5. Which vehicles have critical brake pad thickness?
SELECT Vehicle_ID, Brake_Pad_Thickness_Front_mm, Brake_Pad_Thickness_Rear_mm
FROM VehicleData
WHERE Brake_Pad_Thickness_Front_mm < 3 OR Brake_Pad_Thickness_Rear_mm < 3;

-- 6. Which vehicles show unusual noise or high vibration?
SELECT Vehicle_ID, Unusual_Noise_Present, Unusual_Noise_Type, Vibration_Level
FROM VehicleData
WHERE Unusual_Noise_Present = 'Yes' OR Vibration_Level = 'High';

-- 7. Which vehicles require urgent repairs?
SELECT Vehicle_ID, Part_Needing_Repair, Recommended_Action, Urgency_Level
FROM VehicleData
WHERE Urgency_Level = 'High';

-- 8. What is the average estimated repair cost across all vehicles?
SELECT AVG(Estimated_Repair_Cost_INR) AS Avg_Repair_Cost
FROM VehicleData;

-- 9. How many vehicles are currently overdue for service?
SELECT COUNT(*) AS Overdue_Vehicles
FROM VehicleData
WHERE Days_Since_Last_Service > Recommended_Service_Interval_Days;

-- 10. Which vehicles have warning lights or check engine lights active?
SELECT Vehicle_ID, Warning_Light_Active, Check_Engine_Light
FROM VehicleData
WHERE Warning_Light_Active = 'Yes' OR Check_Engine_Light = 'Yes';

-- 11. Which vehicles have not been serviced in the last 180 days?
SELECT Vehicle_ID, Make, Model, Days_Since_Last_Service
FROM VehicleData
WHERE Days_Since_Last_Service > 180;

-- 12. What is the average vehicle age in years?
SELECT AVG(Vehicle_Age_Years) AS Avg_Vehicle_Age
FROM VehicleData;

-- 13. Which vehicles have coolant levels below 30%?
SELECT Vehicle_ID, Make, Model, Coolant_Level_Percent
FROM VehicleData
WHERE Coolant_Level_Percent < 30;

-- 14. Which vehicles have tire pressure outside the safe range (28–35 PSI)?
SELECT Vehicle_ID, Tire_Pressure_PSI
FROM VehicleData
WHERE Tire_Pressure_PSI < 28 OR Tire_Pressure_PSI > 35;

-- 55. Which vehicles have AC gas levels below 40%?
SELECT Vehicle_ID, AC_Gas_Level_Percent
FROM VehicleData
WHERE AC_Gas_Level_Percent < 40;

-- 16. Which vehicles have engine temperature above 100°C?
SELECT Vehicle_ID, Engine_Temperature_C
FROM VehicleData
WHERE Engine_Temperature_C > 100;

-- 77. What is the average fuel efficiency gap (Rated - Current)?
SELECT AVG(Fuel_Efficiency_Rated_kmpl - Fuel_Efficiency_Current_kmpl) AS Avg_Fuel_Efficiency_Gap
FROM VehicleData;

-- 18. Which vehicles have more than 5 previous repairs?
SELECT Vehicle_ID, Previous_Repairs_Count
FROM VehicleData
WHERE Previous_Repairs_Count > 5;

-- 19. Which vehicles have both warning lights and servicing required?
SELECT Vehicle_ID, Warning_Light_Active, Servicing_Required
FROM VehicleData
WHERE Warning_Light_Active = 'Yes' AND Servicing_Required = 'Yes';

-- 20. Which vehicles have brake pads AND tire tread both below safe limits?
SELECT Vehicle_ID, Brake_Pad_Thickness_Front_mm, Brake_Pad_Thickness_Rear_mm, Tire_Tread_Depth_mm
FROM VehicleData
WHERE (Brake_Pad_Thickness_Front_mm < 3 OR Brake_Pad_Thickness_Rear_mm < 3)
  AND Tire_Tread_Depth_mm < 2;

