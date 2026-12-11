-- ============================================================================
-- Module 5: SQL & Database - College Event Registration Database
-- File: 03_reporting_queries.sql
-- Purpose: Analytical, Join, Subquery, and Aggregation SQL scripts
-- ============================================================================

-- 1. List all upcoming scheduled events with organizing department and venue details
SELECT
    e.EventId,
    e.EventTitle,
    e.EventCategory,
    e.EventDate,
    e.StartTime,
    e.EndTime,
    e.RegistrationFee,
    d.DepartmentName AS OrganizingDepartment,
    v.VenueName,
    v.BuildingName
FROM Events e
INNER JOIN Departments d ON e.DepartmentId = d.DepartmentId
INNER JOIN Venues v ON e.VenueId = v.VenueId
WHERE e.Status = 'Scheduled'
ORDER BY e.EventDate ASC, e.StartTime ASC;

-- 2. Event-wise registration count, remaining seats, and total revenue collected
SELECT
    e.EventId,
    e.EventTitle,
    e.MaxParticipants,
    COUNT(er.RegistrationId) AS TotalRegistrations,
    (e.MaxParticipants - COUNT(er.RegistrationId)) AS AvailableSeats,
    SUM(CASE WHEN er.PaymentStatus = 'Paid' THEN e.RegistrationFee ELSE 0 END) AS CollectedRevenue
FROM Events e
LEFT JOIN EventRegistrations er
    ON e.EventId = er.EventId
    AND er.AttendanceStatus <> 'Cancelled'
GROUP BY e.EventId, e.EventTitle, e.MaxParticipants
ORDER BY TotalRegistrations DESC;

-- 3. Department-wise student participation summary
SELECT
    d.DepartmentCode,
    d.DepartmentName,
    COUNT(DISTINCT s.StudentId) AS RegisteredStudentsCount,
    COUNT(er.RegistrationId) AS TotalEventSignups
FROM Departments d
LEFT JOIN Students s ON d.DepartmentId = s.DepartmentId
LEFT JOIN EventRegistrations er ON s.StudentId = er.StudentId
GROUP BY d.DepartmentCode, d.DepartmentName
ORDER BY TotalEventSignups DESC;

-- 4. Student registration history with payment and attendance status
SELECT
    s.RollNumber,
    s.FullName AS StudentName,
    d.DepartmentCode,
    e.EventTitle,
    e.EventDate,
    er.PaymentStatus,
    er.AttendanceStatus
FROM EventRegistrations er
INNER JOIN Students s ON er.StudentId = s.StudentId
INNER JOIN Departments d ON s.DepartmentId = d.DepartmentId
INNER JOIN Events e ON er.EventId = e.EventId
ORDER BY s.RollNumber, e.EventDate;

-- 5. Average feedback rating per completed event (HAVING clause)
SELECT
    e.EventId,
    e.EventTitle,
    COUNT(ef.FeedbackId) AS TotalReviews,
    ROUND(AVG(CAST(ef.Rating AS DECIMAL(3,2))), 2) AS AverageRating
FROM Events e
INNER JOIN EventRegistrations er ON e.EventId = er.EventId
INNER JOIN EventFeedback ef ON er.RegistrationId = ef.RegistrationId
GROUP BY e.EventId, e.EventTitle
HAVING COUNT(ef.FeedbackId) >= 1
ORDER BY AverageRating DESC;

-- 6. Subquery: Find students who have registered for more than one event
SELECT
    s.StudentId,
    s.RollNumber,
    s.FullName,
    s.Email
FROM Students s
WHERE s.StudentId IN (
    SELECT StudentId
    FROM EventRegistrations
    GROUP BY StudentId
    HAVING COUNT(EventId) > 1
);

-- 7. Find registrations with pending payments for follow-up notifications
SELECT
    er.RegistrationId,
    s.RollNumber,
    s.FullName,
    s.Email,
    e.EventTitle,
    e.RegistrationFee,
    er.RegistrationDate
FROM EventRegistrations er
INNER JOIN Students s ON er.StudentId = s.StudentId
INNER JOIN Events e ON er.EventId = e.EventId
WHERE er.PaymentStatus = 'Pending'
ORDER BY er.RegistrationDate ASC;
