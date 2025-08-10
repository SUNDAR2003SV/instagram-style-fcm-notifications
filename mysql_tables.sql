Notifications Table_Schema :

    CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    body TEXT,
    type VARCHAR(50),
    source VARCHAR(100),
    received_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_notification (title, body, type, source)
);

Adding a Composite Unique Constraint to Prevent Duplicate Notifications:

ALTER TABLE notifications ADD UNIQUE KEY unique_notification (title, body(255), type);


#DATA ANALYTICS
1.User_Activity Frequency AnalysisSELECT

    SUBSTRING_INDEX(body, ' ', 1) AS UserName, ### username Extract First Word from the body (eg., user4 )
    COUNT(*) AS Particular_User_Count
FROM notifications
GROUP BY UserName
ORDER BY Particular_User_Count DESC


2.Notification Type Distribution Analysis

SELECT type, COUNT(*) As count
FROM notifications
GROUP BY type;

3.Daily Notification Volume Analysis

SELECT
    DATE(received_at) AS Date,
    COUNT(*) AS Total_Notifications
FROM notifications
GROUP BY Date
ORDER BY Date DESC;

4.Hourly Notification Trend Analysis

SELECT
    HOUR(received_at) AS HourOfDay,
    COUNT(*) AS Total_Notifications
FROM notifications
GROUP BY HourOfDay
ORDER BY HourOfDay ASC;

5.Top Notification Sources Analysis

SELECT
    source,
    COUNT(*) AS Total_Notifications
FROM notifications
GROUP BY source
ORDER BY Total_Notifications DESC;

6.Active User_Day_Count Analysis

SELECT
    SUBSTRING_INDEX(body, ' ', 1) AS UserName,
    COUNT(DISTINCT DATE(received_at)) AS Active_Days
FROM notifications
GROUP BY UserName
ORDER BY Active_Days DESC;

7.Foreground vs Background Ratio Analysis

SELECT
    type,
    COUNT(*) AS Total,
    ROUND(
        COUNT(*) * 100 / (SELECT COUNT(*) FROM notifications), 2
    ) AS Percentage
FROM notifications
GROUP BY type;