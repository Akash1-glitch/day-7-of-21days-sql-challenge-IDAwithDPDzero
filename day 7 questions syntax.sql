-- 1. Find services that have admitted more than 500 patients in total.
use hospital;
select service, count(*) as admited
from patients
group by service
having count(*)>500;
-- 2. Show services where average patient satisfaction is below 75.
select service, avg(patient_satisfaction) 
from services_weekly
group by service
having avg(patient_satisfaction) < 75;
-- 3. List weeks where total staff presence across all services was less than 50.
select service,week, sum(present) as attendence
from staff_schedule 
group by service,week
having sum(present)<50;

-- ### Daily Challenge:

-- **Question:** Identify services that refused more than 100 patients in total and had
--  an average patient satisfaction below 80. Show service name, total refused,
--  and average satisfaction.
SELECT service,SUM(patients_refused),AVG(patient_satisfaction) FROM services_weekly 
 GROUP BY service HAVING SUM(patients_refused) > 100 and AVG(patient_satisfaction)<80 ;