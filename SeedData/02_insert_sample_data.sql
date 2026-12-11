-- ============================================================================
-- Module 5: SQL & Database - College Event Registration Database
-- File: 02_insert_sample_data.sql
-- Purpose: Populates realistic sample data across all normalized tables
-- ============================================================================

INSERT INTO Departments (DepartmentCode, DepartmentName, HeadOfDepartment)
VALUES
    ('CSE', 'Computer Science and Engineering', 'Dr. R. Subramanian'),
    ('IT',  'Information Technology',           'Dr. S. Kavitha'),
    ('ECE', 'Electronics and Communication',    'Dr. M. Venkatesh'),
    ('MECH','Mechanical Engineering',           'Dr. K. Balasubramanian');

INSERT INTO Venues (VenueName, BuildingName, MaxCapacity, HasProjector)
VALUES
    ('Main Auditorium',      'Dr. APJ Abdul Kalam Block', 300, 1),
    ('Seminar Hall A',       'IT Park Wing',              120, 1),
    ('Innovation Lab 2',     'CSE Research Center',        60, 1),
    ('Open Air Amphitheatre','Central Campus Plaza',      500, 0);

INSERT INTO Students (RollNumber, FullName, Email, PhoneNumber, AcademicYear, DepartmentId)
VALUES
    ('22CSE101', 'Kavya Krishnan',    'kavya.k@college.edu',     '9876543210', 3, 1),
    ('22CSE102', 'Arjun Nair',        'arjun.nair@college.edu',  '9876543211', 3, 1),
    ('23IT201',  'Divya Bharathi',    'divya.b@college.edu',     '9876543212', 2, 2),
    ('23IT202',  'Siddharth Menon',   'siddharth.m@college.edu', '9876543213', 2, 2),
    ('21ECE301', 'Nandini Sharma',    'nandini.s@college.edu',   '9876543214', 4, 3),
    ('24MECH401','Pranav Sundar',     'pranav.s@college.edu',    '9876543215', 1, 4),
    ('22CSE103', 'Harini Rajagopal',  'harini.r@college.edu',    '9876543216', 3, 1),
    ('23ECE302', 'Vikramaditya Rao',  'vikram.r@college.edu',    '9876543217', 2, 3);

INSERT INTO Events (EventTitle, EventCategory, EventDate, StartTime, EndTime, RegistrationFee, MaxParticipants, Status, DepartmentId, VenueId)
VALUES
    ('CodeSprint 2026 Hackathon',      'Technical', '2026-03-15', '09:30:00', '16:30:00', 150.00, 100, 'Completed', 1, 1),
    ('Cloud & .NET Hands-On Workshop', 'Workshop',  '2026-03-22', '10:00:00', '15:00:00', 100.00,  60, 'Completed', 2, 3),
    ('AI in Healthcare Seminar',       'Seminar',   '2026-04-05', '11:00:00', '13:00:00',   0.00, 120, 'Scheduled', 1, 2),
    ('Rhythm & Beats Cultural Fest',   'Cultural',  '2026-04-18', '17:00:00', '21:00:00',  50.00, 400, 'Scheduled', 3, 4),
    ('Robotics & IoT Expo',            'Technical', '2026-04-25', '10:00:00', '16:00:00', 120.00, 120, 'Scheduled', 3, 2);

INSERT INTO EventRegistrations (StudentId, EventId, RegistrationDate, PaymentStatus, AttendanceStatus)
VALUES
    (1, 1, '2026-03-01 10:15:00', 'Paid',    'Attended'),
    (2, 1, '2026-03-02 11:20:00', 'Paid',    'Attended'),
    (3, 1, '2026-03-03 14:05:00', 'Paid',    'Absent'),
    (1, 2, '2026-03-10 09:45:00', 'Paid',    'Attended'),
    (4, 2, '2026-03-11 16:30:00', 'Paid',    'Attended'),
    (7, 2, '2026-03-12 12:10:00', 'Pending', 'Registered'),
    (2, 3, '2026-03-25 10:00:00', 'Free',    'Registered'),
    (5, 3, '2026-03-26 15:20:00', 'Free',    'Registered'),
    (6, 4, '2026-03-28 17:40:00', 'Paid',    'Registered'),
    (8, 4, '2026-03-29 18:10:00', 'Pending', 'Registered'),
    (1, 5, '2026-04-01 11:00:00', 'Paid',    'Registered'),
    (5, 5, '2026-04-02 13:30:00', 'Paid',    'Registered');

INSERT INTO EventFeedback (RegistrationId, Rating, Comments)
VALUES
    (1, 5, 'Well-organized hackathon with challenging problem statements.'),
    (2, 4, 'Great mentoring support and smooth Wi-Fi throughout the day.'),
    (4, 5, 'Very practical .NET and SQL session with clear hands-on labs.'),
    (5, 4, 'Good pace and helpful instructors.');
