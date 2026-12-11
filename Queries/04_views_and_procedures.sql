-- ============================================================================
-- Module 5: SQL & Database - College Event Registration Database
-- File: 04_views_and_procedures.sql
-- Purpose: Reusable database view and stored procedure for event registration
-- ============================================================================

CREATE OR ALTER VIEW vw_EventRegistrationSummary AS
SELECT
    e.EventId,
    e.EventTitle,
    e.EventCategory,
    e.EventDate,
    e.Status,
    d.DepartmentCode AS HostDepartment,
    v.VenueName,
    e.MaxParticipants,
    COUNT(er.RegistrationId) AS EnrolledCount,
    SUM(CASE WHEN er.AttendanceStatus = 'Attended' THEN 1 ELSE 0 END) AS AttendedCount
FROM Events e
INNER JOIN Departments d ON e.DepartmentId = d.DepartmentId
INNER JOIN Venues v ON e.VenueId = v.VenueId
LEFT JOIN EventRegistrations er ON e.EventId = er.EventId
GROUP BY
    e.EventId, e.EventTitle, e.EventCategory, e.EventDate,
    e.Status, d.DepartmentCode, v.VenueName, e.MaxParticipants;
GO

CREATE OR ALTER PROCEDURE sp_RegisterStudentForEvent
    @StudentId INT,
    @EventId INT,
    @PaymentStatus VARCHAR(20) = 'Pending'
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Students WHERE StudentId = @StudentId)
    BEGIN
        THROW 50001, 'Invalid StudentId: Student does not exist.', 1;
    END

    IF NOT EXISTS (SELECT 1 FROM Events WHERE EventId = @EventId AND Status = 'Scheduled')
    BEGIN
        THROW 50002, 'Event does not exist or is not open for registration.', 1;
    END

    IF EXISTS (SELECT 1 FROM EventRegistrations WHERE StudentId = @StudentId AND EventId = @EventId)
    BEGIN
        THROW 50003, 'Student is already registered for this event.', 1;
    END

    DECLARE @MaxCapacity INT;
    DECLARE @CurrentCount INT;

    SELECT @MaxCapacity = MaxParticipants FROM Events WHERE EventId = @EventId;
    SELECT @CurrentCount = COUNT(*) FROM EventRegistrations
    WHERE EventId = @EventId AND AttendanceStatus <> 'Cancelled';

    IF @CurrentCount >= @MaxCapacity
    BEGIN
        THROW 50004, 'Registration closed: Event has reached maximum capacity.', 1;
    END

    INSERT INTO EventRegistrations (StudentId, EventId, PaymentStatus, AttendanceStatus)
    VALUES (@StudentId, @EventId, @PaymentStatus, 'Registered');

    SELECT SCOPE_IDENTITY() AS NewRegistrationId;
END;
GO
