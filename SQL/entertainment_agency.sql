Use entertainment_agency;

SELECT EntStageName, EntCity
FROM Entertainers
ORDER BY EntStageName ASC, EntCity ASC;

SELECT  DISTINCT StartDate
FROM Engagements;

SELECT EngagementNumber, StartDate, EndDate, DateDiff(str_to_date (EndDate, "%d/%m/%Y"), str_to_date (StartDate, "%d/%m/%Y")) + 1 As EngagementwillLast 
FROM Engagements;

SELECT AgtFirstName, AgtLastName, DateHired,Date_Add(STR_TO_DATE (DateHired, "%d/%m/%Y"), INTERVAL 6 MONTH) As PerformanceReviewDate
FROM Agents;

SELECT AgtFirstName, AgtLastName, DateHired
FROM Agents
WHERE STR_TO_DATE (DateHired, "%d/%m/%Y") = "2000-02-05";

SELECT CustFirstName, CustFirstName, CustZipCode
FROM Customers
WHERE CustZipCode <> 98033;

SELECT Entertainers.EntStageName, Engagements.StartDate, Engagements.EndDate, Engagements.ContractPrice
FROM Entertainers INNER JOIN Engagements ON Entertainers.EntertainerID = Engagements.EntertainerID;

SELECT Entertainers.EntStageName, Engagements.CustomerID, Customers.CustFirstName, Customers.CustLastName
FROM Entertainers INNER JOIN Engagements ON Entertainers.EntertainerID = Engagements.EntertainerID
				  INNER JOIN Customers ON Engagements.CustomerID = Customers.CustomerID
WHERE Customers.CustLastName IN ("Hallmark", "Berg") ;

SELECT Entertainers.EntertainerID, Entertainers.EntStageName, Engagements.EngagementNumber
FROM Entertainers LEFT JOIN Engagements ON Entertainers.EntertainerID = Engagements.EntertainerID
WHERE  Engagements.EngagementNumbeR IS NULL;