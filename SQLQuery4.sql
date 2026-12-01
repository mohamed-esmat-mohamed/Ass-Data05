--Ass 05
-- Q1
SELECT P.Name AS PatientName, W.Name AS WardName
FROM Patients P
INNER JOIN Wards W
ON P.WardId = W.Id;


-- Q2
SELECT P.Name AS PatientName, DA.DrugCode
FROM DrugAdministrations DA
INNER JOIN Patients P
ON DA.PatientId = P.Id;


-- Q3
SELECT P.Name AS PatientName, C.Name AS ConsultantName
FROM Patients P
INNER JOIN PatientExaminations PE
ON P.Id = PE.PatientId
INNER JOIN Consultants C
ON PE.ConsultantId = C.Id;


-- Q4
SELECT P.Name AS PatientName, W.Name AS WardName
FROM Patients P
LEFT JOIN Wards W
ON P.WardId = W.Id;


-- Q5
SELECT W.Name AS WardName, P.Name AS PatientName
FROM Wards W
LEFT JOIN Patients P
ON W.Id = P.WardId;


-- Q6
SELECT C.Name AS ConsultantName, P.Name AS PatientName
FROM Consultants C
LEFT JOIN PatientExaminations PE
ON C.Id = PE.ConsultantId
LEFT JOIN Patients P
ON PE.PatientId = P.Id;


-- Q7
SELECT W.Name AS WardName, P.Name AS PatientName
FROM Wards W
LEFT JOIN Patients P
ON W.Id = P.WardId;


-- Q8
SELECT C.Name AS ConsultantName, P.Name AS PatientName
FROM Consultants C
LEFT JOIN PatientConsultantAssignments PCA
ON C.Id = PCA.ConsultantId
LEFT JOIN Patients P
ON PCA.PatientId = P.Id;


-- Q9
SELECT P.Name AS PatientName, W.Name AS WardName
FROM Patients P
FULL OUTER JOIN Wards W
ON P.WardId = W.Id;


-- Q10
SELECT C.Name AS ConsultantName, P.Name AS PatientName
FROM Consultants C
FULL OUTER JOIN PatientConsultantAssignments PCA
ON C.Id = PCA.ConsultantId
LEFT JOIN Patients P
ON PCA.PatientId = P.Id;


-- Q11
SELECT N.Name AS NurseName, M.Name AS ManagerName
FROM Nurses N
LEFT JOIN Nurses M
ON N.ManagerId = M.Number;


-- Q12
SELECT N.Name AS NurseName, M.Name AS ManagerName
FROM Nurses N
INNER JOIN Nurses M
ON N.ManagerId = M.Number;


-- Q13
WITH Managers AS
(
    SELECT DISTINCT ManagerId
    FROM Nurses
    WHERE ManagerId IS NOT NULL
)
SELECT M.Name AS ManagerName, N.Name AS NurseName
FROM Managers MG
INNER JOIN Nurses M
ON MG.ManagerId = M.Number
LEFT JOIN Nurses N
ON M.Number = N.ManagerId;


-- Q14
SELECT P.Name AS PatientName, C.Name AS ConsultantName
FROM Patients P
CROSS JOIN Consultants C;


-- Q15
SELECT W.Name AS WardName, C.Name AS ConsultantName
FROM Wards W
CROSS JOIN Consultants C;


-- Q16
SELECT P.Name AS PatientName,
       W.Name AS WardName,
       C.Name AS ConsultantName
FROM Patients P
INNER JOIN Wards W
ON P.WardId = W.Id
INNER JOIN PatientExaminations PE
ON P.Id = PE.PatientId
INNER JOIN Consultants C
ON PE.ConsultantId = C.Id;


-- Q17
SELECT P.Name AS PatientName,
       N.Name AS NurseName,
       DA.DrugCode
FROM DrugAdministrations DA
INNER JOIN Patients P
ON DA.PatientId = P.Id
INNER JOIN Nurses N
ON DA.NurseId = N.Number;


-- Q18
SELECT P.Name AS PatientName,
       W.Name AS WardName,
       N.Name AS NurseName,
       DA.Dosage
FROM DrugAdministrations DA
INNER JOIN Patients P
ON DA.PatientId = P.Id
LEFT JOIN Wards W
ON P.WardId = W.Id
INNER JOIN Nurses N
ON DA.NurseId = N.Number;


-- Q19
SELECT P.Name AS PatientName,
       C.Name AS ConsultantName,
       W.Name AS WardName
FROM Patients P
INNER JOIN PatientExaminations PE
ON P.Id = PE.PatientId
INNER JOIN Consultants C
ON PE.ConsultantId = C.Id
LEFT JOIN Wards W
ON P.WardId = W.Id;


-- Q20
SELECT P.Name AS PatientName,
       N.Name AS NurseName,
       DA.DrugCode,
       DA.Dosage,
       DA.[DATE],
       DA.[Time]
FROM DrugAdministrations DA
INNER JOIN Patients P
ON DA.PatientId = P.Id
INNER JOIN Nurses N
ON DA.NurseId = N.Number;


-- Q21
SELECT Name, Salary,
       ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum
FROM Consultants;


-- Q22
SELECT Name, Salary,
       ROW_NUMBER() OVER (ORDER BY Salary ASC) AS RowNum
FROM Consultants;


-- Q23
SELECT Name, Salary,
       ROW_NUMBER() OVER (ORDER BY Salary DESC, Name ASC) AS RowNum
FROM Consultants;


-- Q24
SELECT Name, Salary,
       RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Consultants;


-- Q25
SELECT Name, Salary,
       RANK() OVER (ORDER BY Salary ASC) AS SalaryRank
FROM Consultants;


-- Q26
SELECT Name, Salary,
       RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Consultants
ORDER BY Salary DESC;


-- Q27
SELECT Name, Salary,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank
FROM Consultants;


-- Q28
SELECT Salary,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank
FROM Consultants
ORDER BY Salary DESC;


-- Q29
SELECT Name,
       Salary,
       RANK() OVER (ORDER BY Salary DESC) AS SalaryRank,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank
FROM Consultants;


-- Q30
SELECT Name, Salary,
       NTILE(2) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM Consultants;


-- Q31
SELECT Name, Salary,
       NTILE(3) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM Consultants;


-- Q32
SELECT Name, Salary,
       NTILE(4) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM Consultants
ORDER BY SalaryGroup ASC;


-- Q33
SELECT Name, ServesInWardId, Salary,
       RANK() OVER (
           PARTITION BY ServesInWardId
           ORDER BY Salary DESC
       ) AS SalaryRank
FROM Nurses;


-- Q34
SELECT Name, ServesInWardId, Salary,
       ROW_NUMBER() OVER (
           PARTITION BY ServesInWardId
           ORDER BY Salary DESC
       ) AS RowNum
FROM Nurses;


-- Q35
SELECT Name, ServesInWardId, Salary,
       DENSE_RANK() OVER (
           PARTITION BY ServesInWardId
           ORDER BY Salary DESC
       ) AS DenseRank
FROM Nurses;


-- Q36
SELECT Name, ServesInWardId, Salary,
       NTILE(2) OVER (
           PARTITION BY ServesInWardId
           ORDER BY Salary DESC
       ) AS SalaryGroup
FROM Nurses;


-- Q37
SELECT N.Name AS NurseName,
       W.Name AS WardName,
       N.Salary,
       RANK() OVER (
           PARTITION BY N.ServesInWardId
           ORDER BY N.Salary DESC
       ) AS SalaryRank
FROM Nurses N
LEFT JOIN Wards W
ON N.ServesInWardId = W.Id;


-- Q38
WITH ConsultantRanks AS
(
    SELECT Id,
           Name,
           Salary,
           RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
    FROM Consultants
)
SELECT P.Name AS PatientName,
       W.Name AS WardName,
       CR.Name AS ConsultantName,
       CR.SalaryRank
FROM Patients P
LEFT JOIN Wards W
ON P.WardId = W.Id
LEFT JOIN PatientExaminations PE
ON P.Id = PE.PatientId
LEFT JOIN ConsultantRanks CR
ON PE.ConsultantId = CR.Id;


-- Q39
WITH NurseRanks AS
(
    SELECT Number,
           Name,
           ServesInWardId,
           Salary,
           RANK() OVER (
               PARTITION BY ServesInWardId
               ORDER BY Salary DESC
           ) AS SalaryRank
    FROM Nurses
)
SELECT P.Name AS PatientName,
       NR.Name AS NurseName,
       DA.Dosage,
       NR.SalaryRank
FROM DrugAdministrations DA
INNER JOIN Patients P
ON DA.PatientId = P.Id
INNER JOIN NurseRanks NR
ON DA.NurseId = NR.Number;
--=========================================================================================



