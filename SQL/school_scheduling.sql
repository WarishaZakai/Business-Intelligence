Use school_scheduling;

SELECT *
FROM Classes;

SELECT BuildingName, NumberOfFloors
From Buildings
Order By BuildingName ASC; 

SELECT Concat(StfFirstName, " ", StfLastName) AS FullName, Salary, Convert(Replace(Salary, ",", ""), Decimal(15,2)) * 0.07 As Proposed_Bonus
FROM Staff;

SELECT Faculty.StaffID, Faculty.Title, Faculty_Classes.ClassID
FROM Faculty LEFT JOIN Faculty_Classes ON Faculty.StaffID = Faculty_Classes.StaffID
WHERE Faculty_Classes.ClassID IS NULL;