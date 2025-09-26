-- Count of patients by gender
SELECT
    Gender,
    COUNT(PatientID) AS NumberOfPatients
FROM
    Patients
GROUP BY
    Gender;

-- Average age of all patients
SELECT 
    AVG(Age) AS AverageAge
FROM
    Patients;
    
    
SELECT 
    H.HospitalName, COUNT(A.AdmissionID) AS NumberOfAdmissions
FROM
    Hospitals H
        JOIN
    Admissions A ON H.HospitalID = A.HospitalID
GROUP BY H.HospitalName
ORDER BY NumberOfAdmissions DESC;

SELECT
    H.HospitalName,
    SUM(T.Cost) AS TotalTreatmentCost
FROM
    Hospitals H
JOIN
    Admissions A ON H.HospitalID = A.HospitalID
JOIN
    Treatments T ON A.AdmissionID = T.AdmissionID
GROUP BY
    H.HospitalName
ORDER BY
    TotalTreatmentCost DESC;
    
    
SELECT
    P.FullName,
    H.HospitalName,
    DATEDIFF(A.DischargeDate, A.AdmissionDate) AS LengthOfStay
FROM
    Patients P
JOIN
    Admissions A ON P.PatientID = A.PatientID
JOIN
    Hospitals H ON A.HospitalID = H.HospitalID
WHERE
    DATEDIFF(A.DischargeDate, A.AdmissionDate) > 7;
    
SELECT
    ProcedureName,
    COUNT(TreatmentID) AS Frequency
FROM
    Treatments
GROUP BY
    ProcedureName
HAVING
    COUNT(TreatmentID) >= 5;


SELECT
    P.FullName,
    H.HospitalName,
    A.AdmissionDate,
    A.DischargeDate,
    A.ReasonForAdmission,
    T.ProcedureName,
    T.Cost,
    T.Outcome
FROM
    Patients P
JOIN
    Admissions A ON P.PatientID = A.PatientID
JOIN
    Hospitals H ON A.HospitalID = H.HospitalID
JOIN
    Treatments T ON A.AdmissionID = T.AdmissionID
ORDER BY
    P.FullName, A.AdmissionDate;
    
    
SELECT DISTINCT
    P.FullName,
    A.ReasonForAdmission
FROM
    Patients P
JOIN
    Admissions A ON P.PatientID = A.PatientID
WHERE
    A.ReasonForAdmission IN ('Surgery', 'Therapy')
ORDER BY
    P.FullName;
    
    
SELECT
    H.HospitalName,
    AVG(T.Cost) AS AverageTreatmentCost
FROM
    Hospitals H
JOIN
    Admissions A ON H.HospitalID = A.HospitalID
JOIN
    Treatments T ON A.AdmissionID = T.AdmissionID
GROUP BY
    H.HospitalName
ORDER BY
    AverageTreatmentCost DESC
LIMIT 1;
    
    
CREATE VIEW HospitalPerformance AS
SELECT
    H.HospitalName,
    COUNT(DISTINCT A.AdmissionID) AS TotalAdmissions,
    AVG(DATEDIFF(A.DischargeDate, A.AdmissionDate)) AS AverageLengthOfStay,
    SUM(T.Cost) AS TotalRevenue
FROM
    Hospitals H
LEFT JOIN
    Admissions A ON H.HospitalID = A.HospitalID
LEFT JOIN
    Treatments T ON A.AdmissionID = T.AdmissionID
GROUP BY
    H.HospitalName;
-- TO VIEW THE VIEW 
SELECT * FROM HospitalPerformance;


SELECT
    HospitalName,
    TotalRevenue,
    RANK() OVER (ORDER BY TotalRevenue DESC) as RevenueRank
FROM (
    SELECT
        H.HospitalName,
        SUM(T.Cost) AS TotalRevenue
    FROM
        Hospitals H
    JOIN
        Admissions A ON H.HospitalID = A.HospitalID
    JOIN
        Treatments T ON A.AdmissionID = T.AdmissionID
    GROUP BY
        H.HospitalName
) AS HospitalRevenues;


SELECT
    ProcedureName,
    Frequency,
    DENSE_RANK() OVER (ORDER BY Frequency DESC) as FrequencyRank
FROM (
    SELECT
        ProcedureName,
        COUNT(TreatmentID) AS Frequency
    FROM
        Treatments
    GROUP BY
        ProcedureName
) AS TreatmentFrequencies;    
    
    
    
    