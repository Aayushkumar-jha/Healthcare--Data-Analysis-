select top 10 *  from healthcare_data;

-- 1) total revenue genereated 

SELECT SUM([Billing_Amount]) AS Total_Revenue FROM Healthcare_data;

-- 2) Insurance proivder with most billing

SELECT [Insurance_Provider], SUM([Billing_Amount]) AS Total_Revenue 
FROM Healthcare_data
GROUP BY [Insurance_Provider] 
ORDER BY Total_Revenue DESC;

-- 3) Average cost pe day for each medical condition 

SELECT [Medical_Condition], AVG([cost_per_day ]) AS Avg_Daily_Cost 
FROM Healthcare_data 
GROUP BY [Medical_Condition];

-- 4) Age group whuch is admitted the most 

SELECT [Age_Group], COUNT(*) AS Patient_Count 
FROM Healthcare_data 
GROUP BY [Age_Group];

-- 5) Average bill expense among male, female 

SELECT Gender, AVG([Billing_Amount]) AS Average_Bill 
FROM Healthcare_data 
GROUP BY Gender;

-- 6) Top 5 Blood groups that came in hospital 

SELECT TOP 5 [Blood_Type], COUNT(*) AS Count 
FROM Healthcare_data 
GROUP BY [Blood_Type] 
ORDER BY Count DESC;

-- 7) Year with most number of admissions of patients 

SELECT [Year], COUNT(*) AS Total_Admissions 
FROM Healthcare_data 
GROUP BY [Year] 
ORDER BY Total_Admissions DESC;

-- 8) months with highest number of paitents 

SELECT [Month], COUNT(*) AS Monthly_Admissions 
FROM Healthcare_data
GROUP BY [Month] 
ORDER BY Monthly_Admissions DESC;

-- 9) Average days of stay for Elective,Emergency admission 

SELECT [Admission_Type], AVG([Days_Stayed_in_Hospital]) AS Avg_Stay 
FROM Healthcare_data
GROUP BY [Admission_Type];

-- 10) List of top 10 distinct doctors which treat the patients which have average stay > 15 

SELECT distinct top 10  Doctor, AVG([Days_Stayed_in_Hospital]) AS Avg_Stay 
FROM Healthcare_data
GROUP BY Doctor 
HAVING AVG([Days_Stayed_in_Hospital]) > 15;

-- 11) which medication is provided the most to the Abnormal test result 

SELECT Medication, COUNT(*) AS Frequency 
FROM Healthcare_data
WHERE [Test_Results] = 'Abnormal' 
GROUP BY Medication 
ORDER BY Frequency DESC;

-- 12) Patients which are suffering from diabetes and comes under high cost category 

SELECT COUNT(*) AS High_Cost_Diabetes_Patients 
FROM Healthcare_data
WHERE [Medical_Condition] = 'Diabetes' AND [Category_of_treatment ] = 'High Cost';

-- 13) Number of patients admitted on weekday and weekend 

SELECT [Day_of_Admissoin ], COUNT(*) AS Count 
FROM Healthcare_data
GROUP BY [Day_of_Admissoin ];

-- 14) Top 5 hospitals where urgent cases are highest 

SELECT TOP 5 Hospital, COUNT(*) AS Urgent_Cases 
FROM Healthcare_data 
WHERE [Admission_Type] = 'Urgent' 
GROUP BY Hospital 
ORDER BY Urgent_Cases DESC;

-- 15) Top 20 Patients whose bill is more than average bill 

SELECT top 20 Name, [Billing_Amount] 
FROM Healthcare_data
WHERE [Billing_Amount] > (SELECT AVG([Billing_Amount]) FROM Healthcare_data);