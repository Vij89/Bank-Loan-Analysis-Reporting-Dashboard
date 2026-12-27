USE BANK_LOAN_DB;
GO
select*from  BANK_LOAN_DATA
select COUNT(id) as Total_Loan_application from BANK_LOAN_DATA

-- 
select count(id) as MTD_Total_Loan_Applications from BANK_LOAN_DATA 
where MONTH(issue_date)=12 and year(issue_date)=2021

-- CURRENT MO = MTD-PMTD/PMTD(P-PREVIUS MONTH TO DATE
-- Total_Funded Amount

SELECT SUM(loan_amount) as Total_Funded_Amount from BANK_LOAN_DATA
where MONTH(issue_date)=12 and YEAR(issue_date)=2021

-- Total Recevied Amount

select sum(Total_payment) as Total_amount_received from BANK_LOAN_DATA
where MONTH(issue_date)=12 and year(issue_Date)=2021
--- AVG INTEREST RATE
select ROUND(AVG(int_rate),4)*100 as Avg_Interest_Rate from BANK_LOAN_DATA

select ROUND(AVG(int_rate),4)*100 as Avg_Interest_Rate from BANK_LOAN_DATA
WHERE MONTH(ISSUE_DATE)=12 AND YEAR(ISSUE_dATE)=2021

-- AVG DEBT-TO-INCOME RATIO(DTI)
SELECT ROUND(AVG(DTI),4)*100 AS AVG_DTI  FROM BANK_LOAN_DATA

-- FOR CURRENT MONTH
SELECT ROUND(AVG(DTI),4)*100 AS AVG_DTI  FROM BANK_LOAN_DATA
WHERE MONTH(ISSUE_DATE) =11 AND YEAR(ISSUE_dATE)=2021

--- GOOD LOAN VS BAD LOAN KPI'S
SELECT 
(COUNT(CASE WHEN Loan_status ='Fully Paid' or loan_status='Current' then id END)*100)
/COUNT(id) as Good_Loan_Percentage
from BANK_LOAN_DATA

-- good loan appli status

select count(id) as Good_loan_Application from BANK_LOAN_DATA
where loan_status='Fully Paid' or loan_status = 'current'

-- Good Loan funded amount
select sum(loan_amount) as Good_Loan_Funded_Amount from BANK_LOAN_DATA
where loan_status ='Fully Paid' or loan_status= 'Current'

-- Total % of bad loan

select COUNT(case when loan_status ='charged off' then id end)*100/
COUNT(id) as Bad_loan_Percentage
from BANK_LOAN_DATA 

-- TOTAL
SELECT COUNT(ID) AS Bad_Loan_Applications from BANK_LOAN_DATA
where loan_status ='Charged off'

-- BAD_LOAN AMOUNT REC
SELECT SUM(TOTAL_PAYMENT) AS Bad_Loan_Amount_Recieved from BANK_LOAN_DATA
where loan_status ='Charged off'

-- Loan status 
select 
loan_status, 
COUNT(id) as Total_Loan_Application,
SUM(total_payment) as Total_Amount_Received,
SUM(loan_amount) as Total_Funded_Amount,
AVG(int_rate*100) as Interest_Rate,
AVG(dti*100) as DTI
from 
  bank_loan_data
  group by	
  loan_status


  -- 2 OVERVIEW FOR DASHBOARD
  --Monthly trend by issue date (Line chart)

  select 
 MONTH(issue_date) as Month_No, DATENAME(month,issue_date) as All_Months,COUNT(id) as Total_Loan_Applications,
  sum(loan_amount) as Total_Funded_Amount,
  SUM(total_payment) as Total_Received_Amount from BANK_LOAN_DATA
  Group by MONTH(issue_date), DATENAME(month,issue_date)
  order by MONTH(issue_date)



  --Regional analysis by STATE(Filled map)
  select
  address_state AS ADDRESS_STATE,
  COUNT(id) as Total_Loan_Applications,
  sum(loan_amount) as Total_Funded_Amount,
  sum(Total_payment) as Total_Received_Amount
  from BANK_LOAN_DATA
  GROUP by address_state
  order by COUNT(ID) DESC
  
  -- LOAN TERM ANALYSIS (DONUT)
  select
  term as Term,
  count(id) as Total_loan_application,
  Sum(loan_amount) as Total_Funded_Amount,
  SUM(Total_payment) as Total_Received_Amount
  from BANK_LOAN_DATA
  group by term
  Order by term

  --EMployee lenght ana(Bar C)
 select
  emp_length as Emp_Length,
  count(id) as Total_loan_application,
  Sum(loan_amount) as Total_Funded_Amount,
  SUM(Total_payment) as Total_Received_Amount
  from BANK_LOAN_DATA
  group by emp_length
  Order by count(id) desc


  --loan purpose breakdown

   select
  purpose as Purpose,
  count(id) as Total_loan_application,
  Sum(loan_amount) as Total_Funded_Amount,
  SUM(Total_payment) as Total_Received_Amount
  from BANK_LOAN_DATA
  group by purpose
  order by count(id) desc

  -- Home Ownership anal(Tree map)

   select
  home_ownership AS Home_ownership,
  count(id) as Total_loan_application,
  Sum(loan_amount) as Total_Funded_Amount,
  SUM(Total_payment) as Total_Received_Amount
  from BANK_LOAN_DATA
  
  group by home_ownership
  Order by count(id) desc




  

