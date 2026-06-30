CREATE DATABASE hospital_db;
USE hospital_db;

#1. Identify the physicians who are department heads
SELECT p.name
FROM physician p
JOIN department d
ON p.employeeid = d.head;

#2. Locate the floor and block where room number 212 is located
SELECT blockfloor, blockcode
FROM room
WHERE roomnumber = 212;

#3. Count the number of unavailable rooms
SELECT COUNT(*) AS 'Number of unavailable rooms'
FROM room
WHERE unavailable = 't';

#4. Identify the physician and department with which he/she is affiliated
SELECT p.name AS physician_name,
       d.name AS department_name
FROM physician p
JOIN affiliated_with a
ON p.employeeid = a.physician
JOIN department d
ON a.department = d.departmentid;	

#5. Find physicians who received special training
SELECT DISTINCT p.name
FROM physician p
JOIN trained_in t
ON p.employeeid = t.physician;
			
#6. Identify patients and number of physicians with whom they have appointments
SELECT pt.name,
       COUNT(DISTINCT a.physician) AS physician_count
FROM patient pt
JOIN appointment a
ON pt.ssn = a.patient
GROUP BY pt.name;			

#7. Count unique patients scheduled in examination room C
SELECT COUNT(DISTINCT patient) AS total_patients
FROM appointment
WHERE examinationroom = 'C';

#8. Count available rooms for each floor and block
SELECT blockfloor,
       blockcode,
       COUNT(*) AS available_rooms
FROM room
WHERE unavailable = 0
GROUP BY blockfloor, blockcode
ORDER BY blockfloor, blockcode;

#9. Create a view showing patient name, block, floor and room number
CREATE OR REPLACE VIEW Patient_Room_Details AS
SELECT 
    p.name AS Patient_Name,
    r.blockcode AS Block,
    r.blockfloor AS Floor,
    r.roomnumber AS Room_Number
FROM patient p
JOIN stay s ON p.ssn = s.patient
JOIN room r ON s.room = r.roomnumber;

SELECT * FROM Patient_Room_Details;

#10. Patients who underwent procedure costing more than $5000 and their PCP
SELECT pt.name AS patient_name,
       ph.name AS physician_name
FROM patient pt
JOIN undergoes u
ON pt.ssn = u.patient
JOIN `procedure` pr
ON u.procedure = pr.code
JOIN physician ph
ON pt.pcp = ph.employeeid
WHERE pr.cost > 5000;

#11. Write a SQL query to identify those patients whose primary care is provided by a physician who is not the head of any department
SELECT p.name
FROM patient p
WHERE p.pcp NOT IN
(SELECT head FROM department);

#12. Retrieve the names of patients who have been prescribed at least one medication by a physician from the Psychiatry department using a subquery.
SELECT DISTINCT p.name
FROM patient p, prescribes pr
WHERE p.ssn = pr.patient
AND pr.physician IN (
    SELECT physician
    FROM affiliated_with
    WHERE department =
    (SELECT departmentid
     FROM department
     WHERE name='Psychiatry')
);


#13. Trigger to prevent appointment if physician has no primary affiliation
DELIMITER //

CREATE TRIGGER check_physician_affiliation
BEFORE INSERT ON appointment
FOR EACH ROW
BEGIN
   IF NOT EXISTS
   (
      SELECT *
      FROM affiliated_with
       WHERE physician = NEW.physician
      AND primaryaffiliation = 1
   )
   THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Physician has no primary affiliation';
   END IF;
END//

DELIMITER ;

#14. Update insurance ID of patients whose PCP is John Dorian
SET SQL_SAFE_UPDATES = 0;

UPDATE patient
SET insuranceid = 99999999
WHERE pcp =
(
   SELECT employeeid
   FROM physician
   WHERE name = 'John Dorian'
);
SELECT *
FROM patient
WHERE insuranceid = 99999999;

#Physician name, total appointments and ranking
Select * ,rank()over(order by appointmentid desc) as top_rank from appointment;