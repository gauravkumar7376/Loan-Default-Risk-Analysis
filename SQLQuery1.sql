CREATE DATABASE [Loan Default Risk]

SELECT * FROM dbo.[Clean Calculated Loan Default Risk]

---What is the overall health of the company's loan portfolio in terms of total loans issued,
---active loans, defaulted loans and overall default rate?
SELECT 
	COUNT(Loan_ID) AS [Total Loan applications],
	SUM(CASE WHEN Loan_Status_At_12M = 'Current' THEN 1 ELSE 0 END) AS [Total Current loans],
	SUM(CASE WHEN Loan_Status_At_12M = 'Default' THEN 1 ELSE 0 END) AS [Total Default loans],
	SUM(Loan_Amount_INR) AS [Total Loan Amount],
	SUM(CASE WHEN Loan_Status_At_12M = 'Default' THEN Loan_Amount_INR ELSE 0 END) AS [Total Defaulted loan amount]
FROM dbo.[Clean Calculated Loan Default Risk]

---Which income brackets have the highest default rates, and does lower income
---correspond to higher loan repayment risk?
SELECT 
	Incomr_Bracket AS [Income Bracket],
	COUNT(Customer_ID) AS [Total Customers],
	ROUND(
			COUNT(DISTINCT
					CASE
					WHEN Loan_Status_At_12M = 'Default' THEN Loan_ID END) * 100/
					NULLIF(COUNT(DISTINCT Loan_ID),0),2
		  ) AS [Default Rate],
	ROUND(AVG(Annual_Income_INR), 2) AS Average_Annual_Income,

    ROUND(AVG(Loan_Amount_INR), 2) AS Average_Loan_Amount,

    ROUND(AVG(Monthly_EMI_INR), 2) AS Average_Monthly_EMI
FROM dbo.[Clean Calculated Loan Default Risk]
GROUP BY Incomr_Bracket
ORDER BY [Default Rate] DESC


---How does employment type influence loan defaults, and are self-employed
---or irregular-income borrowers more likely to default than salaried employees?
SELECT
    Employment_Type,

    COUNT(DISTINCT Loan_ID) AS Total_Loans,

    COUNT(DISTINCT CASE
        WHEN Loan_Status_At_12M = 'Default'
        THEN Loan_ID
    END) AS Total_Defaults,

    COUNT(DISTINCT CASE
        WHEN Loan_Status_At_12M = 'Current'
        THEN Loan_ID
    END) AS Total_Current,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN Loan_Status_At_12M = 'Default'
            THEN Loan_ID
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT Loan_ID), 0),
        2
    ) AS Default_Rate,

    ROUND(AVG(Annual_Income_INR), 2) AS Average_Annual_Income,

    ROUND(AVG(Loan_Amount_INR), 2) AS Average_Loan_Amount,

    ROUND(AVG(Debt_to_Income_Ratio), 2) AS Average_DTI,

    ROUND(AVG(Monthly_EMI_INR), 2) AS Average_Monthly_EMI

FROM dbo.[Clean Calculated Loan Default Risk]

GROUP BY Employment_Type

ORDER BY Default_Rate DESC;


---How does the Debt-to-Income (DTI) ratio affect loan default risk?
WITH DTI_Analysis AS
(
    SELECT
        Loan_ID,
        Loan_Status_At_12M,
        Annual_Income_INR,
        Loan_Amount_INR,
        Monthly_EMI_INR,
        Debt_to_Income_Ratio,

        CASE
            WHEN Debt_to_Income_Ratio < 0.20
                THEN 'Below 20%'

            WHEN Debt_to_Income_Ratio < 0.30
                THEN '20% - 30%'

            WHEN Debt_to_Income_Ratio < 0.40
                THEN '30% - 40%'

            WHEN Debt_to_Income_Ratio < 0.50
                THEN '40% - 50%'

            ELSE 'Above 50%'
        END AS DTI_Category

    FROM dbo.[Clean Calculated Loan Default Risk]

    WHERE Debt_to_Income_Ratio IS NOT NULL
      AND Debt_to_Income_Ratio >= 0
)

SELECT
    DTI_Category,

    COUNT(DISTINCT Loan_ID) AS Total_Loans,

    COUNT(DISTINCT CASE
        WHEN Loan_Status_At_12M = 'Default'
        THEN Loan_ID
    END) AS Total_Defaults,

    COUNT(DISTINCT CASE
        WHEN Loan_Status_At_12M = 'Current'
        THEN Loan_ID
    END) AS Total_Current,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN Loan_Status_At_12M = 'Default'
            THEN Loan_ID
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT Loan_ID), 0),
        2
    ) AS Default_Rate,

    ROUND(AVG(Annual_Income_INR), 2) AS Average_Annual_Income,

    ROUND(AVG(Loan_Amount_INR), 2) AS Average_Loan_Amount,

    ROUND(AVG(Monthly_EMI_INR), 2) AS Average_Monthly_EMI

FROM DTI_Analysis

GROUP BY DTI_Category

ORDER BY
    CASE DTI_Category
        WHEN 'Below 20%' THEN 1
        WHEN '20% - 30%' THEN 2
        WHEN '30% - 40%' THEN 3
        WHEN '40% - 50%' THEN 4
        WHEN 'Above 50%' THEN 5
    END;


---Which combination of customer demographics, financial characteristics, employment type and loan attributes
---contributes most to default risk, and where should the company prioritize its credit risk reduction efforts?
WITH Tab AS
(
    SELECT *,
        Incomr_Bracket AS [Income bracket],
        Employment_Type AS [Employment Type],

        CASE
            WHEN Credit_Score < 550 THEN 'Below 550'
            WHEN Credit_Score < 650 THEN '550 - 649'
            WHEN Credit_Score < 750 THEN '650 - 749'
            ELSE '750 and Above'
        END AS [Credit Score bracket],

        CASE
            WHEN Debt_to_Income_Ratio < 0.20 THEN 'Below 20%'
            WHEN Debt_to_Income_Ratio < 0.30 THEN '20% - 30%'
            WHEN Debt_to_Income_Ratio < 0.40 THEN '30% - 40%'
            WHEN Debt_to_Income_Ratio < 0.50 THEN '40% - 50%'
            ELSE 'Above 50%'
        END AS [Debt to Income bracket],

        Loan_Type AS [Loan Type]

    FROM dbo.[Clean Calculated Loan Default Risk]
    WHERE Loan_Status_At_12M = 'Default'
),

Tab2 AS
(
    SELECT
        [Income bracket],
        [Employment Type],
        [Credit Score bracket],
        [Debt to Income bracket],
        [Loan Type],

        COUNT(DISTINCT Loan_ID) AS [Total Defaults],

        (SELECT SUM(Loan_Amount_INR) FROM dbo.[Clean Calculated Loan Default Risk]
            ) AS [Total Loan Amount],


        SUM(Loan_Amount_INR) AS [Defaulted Loan Value]

    FROM Tab

    GROUP BY
        [Income bracket],
        [Employment Type],
        [Credit Score bracket],
        [Debt to Income bracket],
        [Loan Type]
)

SELECT *
FROM Tab2
ORDER BY [Defaulted Loan Value] DESC;

 --------------------------------------------------------------------------------------------------------------

 WITH Tab AS(
SELECT *,
    Incomr_Bracket AS [Income bracket],
    Employment_Type AS [Employment Type],
    CASE
            WHEN Credit_Score < 550 THEN 'Below 550'
            WHEN Credit_Score < 650 THEN '550 - 649'
            WHEN Credit_Score < 750 THEN '650 - 749'
            ELSE '750 and Above'
        END AS [Credit Score bracket],
    CASE
            WHEN Debt_to_Income_Ratio < 0.20 THEN 'Below 20%'
            WHEN Debt_to_Income_Ratio < 0.30 THEN '20% - 30%'
            WHEN Debt_to_Income_Ratio < 0.40 THEN '30% - 40%'
            WHEN Debt_to_Income_Ratio < 0.50 THEN '40% - 50%'
            ELSE 'Above 50%'
        END AS [Debt to Income bracket],
        Loan_Type AS [Loan Type]
 FROM dbo.[Clean Calculated Loan Default Risk]
 ), Tab2 AS(

 SELECT 
    [Income bracket],
    [Employment Type],
    [Credit Score bracket],
    [Debt to Income bracket],
    [Loan Type],
     SUM(Loan_Amount_INR) AS [Total Loan],
     COUNT(DISTINCT CASE
        WHEN Loan_Status_At_12M = 'Default'
        THEN Loan_ID
    END) AS [Total Defaults],
    SUM(CASE
        WHEN Loan_Status_At_12M = 'Default'
        THEN Loan_Amount_INR
        ELSE 0
    END) AS [Defaulted Loan Value],
     ROUND(
        COUNT(DISTINCT CASE
            WHEN Loan_Status_At_12M = 'Default'
            THEN Loan_ID
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT Loan_ID), 0),
        2
    ) AS [Default Rate],
       ROW_NUMBER() OVER(
                PARTITION BY
                    [Income bracket],
                    [Employment Type],
                    [Credit Score bracket],
                    [Debt to Income bracket]
                ORDER BY
                    SUM(CASE
                        WHEN Loan_Status_At_12M = 'Default'
                        THEN Loan_Amount_INR
                        ELSE 0
                    END) DESC
            ) AS ROWNO
    )
 FROM Tab
 GROUP BY[Income bracket], [Employment Type], [Credit Score bracket], [Debt to Income bracket], [Loan Type]
 )
 SELECT * FROM Tab2
 WHERE ROWNO =1



