-- ============================================================================
-- Module 5: SQL & Database - College Event Registration Database
-- File: 01_create_tables.sql
-- Purpose: Creates normalized relational tables with PK, FK, UNIQUE, and CHECK constraints
-- ============================================================================

DROP TABLE IF EXISTS EventFeedback;
DROP TABLE IF EXISTS EventRegistrations;
DROP TABLE IF EXISTS Events;
DROP TABLE IF EXISTS Venues;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Departments;

-- 1. Departments Table
CREATE TABLE Departments (
    DepartmentId INT PRIMARY KEY IDENTITY(1,1),
    DepartmentCode VARCHAR(10) NOT NULL UNIQUE,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE,
    HeadOfDepartment VARCHAR(100) NOT NULL
);

-- 2. Students Table
CREATE TABLE Students (
    StudentId INT PRIMARY KEY IDENTITY(1,1),
    RollNumber VARCHAR(20) NOT NULL UNIQUE,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    PhoneNumber VARCHAR(15) NULL,
    AcademicYear INT NOT NULL CHECK (AcademicYear BETWEEN 1 AND 4),
    DepartmentId INT NOT NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Students_Departments FOREIGN KEY (DepartmentId)
        REFERENCES Departments(DepartmentId)
);

-- 3. Venues Table
CREATE TABLE Venues (
    VenueId INT PRIMARY KEY IDENTITY(1,1),
    VenueName VARCHAR(100) NOT NULL UNIQUE,
    BuildingName VARCHAR(100) NOT NULL,
    MaxCapacity INT NOT NULL CHECK (MaxCapacity > 0),
    HasProjector BIT NOT NULL DEFAULT 1
);

-- 4. Events Table
CREATE TABLE Events (
    EventId INT PRIMARY KEY IDENTITY(1,1),
    EventTitle VARCHAR(150) NOT NULL,
    EventCategory VARCHAR(50) NOT NULL CHECK (EventCategory IN ('Technical', 'Cultural', 'Workshop', 'Sports', 'Seminar')),
    EventDate DATE NOT NULL,
    StartTime TIME NOT NULL,
    EndTime TIME NOT NULL,
    RegistrationFee DECIMAL(8, 2) NOT NULL DEFAULT 0.00 CHECK (RegistrationFee >= 0),
    MaxParticipants INT NOT NULL CHECK (MaxParticipants > 0),
    Status VARCHAR(20) NOT NULL DEFAULT 'Scheduled' CHECK (Status IN ('Scheduled', 'Completed', 'Cancelled')),
    DepartmentId INT NOT NULL,
    VenueId INT NOT NULL,
    CONSTRAINT FK_Events_Departments FOREIGN KEY (DepartmentId)
        REFERENCES Departments(DepartmentId),
    CONSTRAINT FK_Events_Venues FOREIGN KEY (VenueId)
        REFERENCES Venues(VenueId),
    CONSTRAINT CK_Events_TimeRange CHECK (EndTime > StartTime)
);

-- 5. EventRegistrations Table (Junction table resolving M:N between Students and Events)
CREATE TABLE EventRegistrations (
    RegistrationId INT PRIMARY KEY IDENTITY(1,1),
    StudentId INT NOT NULL,
    EventId INT NOT NULL,
    RegistrationDate DATETIME2 NOT NULL DEFAULT GETDATE(),
    PaymentStatus VARCHAR(20) NOT NULL DEFAULT 'Pending' CHECK (PaymentStatus IN ('Paid', 'Pending', 'Free', 'Refunded')),
    AttendanceStatus VARCHAR(20) NOT NULL DEFAULT 'Registered' CHECK (AttendanceStatus IN ('Registered', 'Attended', 'Absent', 'Cancelled')),
    CONSTRAINT FK_Registrations_Students FOREIGN KEY (StudentId)
        REFERENCES Students(StudentId),
    CONSTRAINT FK_Registrations_Events FOREIGN KEY (EventId)
        REFERENCES Events(EventId),
    CONSTRAINT UQ_Student_Event UNIQUE (StudentId, EventId)
);

-- 6. EventFeedback Table
CREATE TABLE EventFeedback (
    FeedbackId INT PRIMARY KEY IDENTITY(1,1),
    RegistrationId INT NOT NULL UNIQUE,
    Rating INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comments VARCHAR(500) NULL,
    SubmittedAt DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Feedback_Registrations FOREIGN KEY (RegistrationId)
        REFERENCES EventRegistrations(RegistrationId)
);

-- Indexes for frequent join and filter columns
CREATE INDEX IX_Students_DepartmentId ON Students(DepartmentId);
CREATE INDEX IX_Events_EventDate ON Events(EventDate);
CREATE INDEX IX_EventRegistrations_EventId ON EventRegistrations(EventId);
CREATE INDEX IX_EventRegistrations_StudentId ON EventRegistrations(StudentId);
