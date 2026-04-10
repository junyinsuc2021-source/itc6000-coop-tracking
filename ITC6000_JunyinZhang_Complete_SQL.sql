-- =====================================================
-- Co-op Application Tracking System - Complete Database Implementation
-- Student: Junyin Zhang
-- Course: ITC6000
-- Date: December 9, 2025
-- =====================================================

-- =====================================================
-- PART 1: CREATE TABLE STATEMENTS
-- =====================================================

BEGIN TRANSACTION;

-- Table: STUDENT
-- Stores student information including program and contact details
CREATE TABLE IF NOT EXISTS "STUDENT" (
	"student_id"	INTEGER,
	"name"	TEXT NOT NULL,
	"program"	TEXT NOT NULL,
	"year_of_study"	INTEGER NOT NULL,
	"email"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("student_id")
);

-- Table: EMPLOYER
-- Stores employer/company information
CREATE TABLE IF NOT EXISTS "EMPLOYER" (
	"employer_id"	INTEGER,
	"company_name"	TEXT NOT NULL,
	"industry"	TEXT NOT NULL,
	"contact_email"	TEXT,
	PRIMARY KEY("employer_id")
);

-- Table: JOB_POSTING
-- Stores job posting details from employers
CREATE TABLE IF NOT EXISTS "JOB_POSTING" (
	"job_id"	INTEGER,
	"employer_id"	INTEGER NOT NULL,
	"title"	TEXT NOT NULL,
	"location"	TEXT NOT NULL,
	"deadline"	DATE NOT NULL,
	"description"	TEXT,
	PRIMARY KEY("job_id"),
	FOREIGN KEY("employer_id") REFERENCES "EMPLOYER"("employer_id")
);

-- Table: APPLICATION
-- Tracks student applications to job postings
CREATE TABLE IF NOT EXISTS "APPLICATION" (
	"application_id"	INTEGER,
	"student_id"	INTEGER NOT NULL,
	"job_id"	INTEGER NOT NULL,
	"status"	TEXT NOT NULL DEFAULT 'Submitted',
	"submitted_date"	DATE NOT NULL,
	"notes"	TEXT,
	PRIMARY KEY("application_id"),
	FOREIGN KEY("job_id") REFERENCES "JOB_POSTING"("job_id"),
	FOREIGN KEY("student_id") REFERENCES "STUDENT"("student_id"),
	CHECK("status" IN ('Submitted', 'Interviewing', 'Offer', 'Rejected', 'Withdrawn'))
);

-- Table: APPLICATION_HISTORY
-- Records status changes for applications
CREATE TABLE IF NOT EXISTS "APPLICATION_HISTORY" (
	"history_id"	INTEGER,
	"application_id"	INTEGER NOT NULL,
	"old_status"	TEXT NOT NULL,
	"new_status"	TEXT NOT NULL,
	"changed_at"	DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("history_id"),
	FOREIGN KEY("application_id") REFERENCES "APPLICATION"("application_id")
);

-- Table: REMINDER
-- Stores reminders for upcoming deadlines and interviews
CREATE TABLE IF NOT EXISTS "REMINDER" (
	"reminder_id"	INTEGER,
	"application_id"	INTEGER NOT NULL,
	"due_date"	DATE NOT NULL,
	"message"	TEXT NOT NULL,
	"is_completed"	INTEGER DEFAULT 0,
	PRIMARY KEY("reminder_id"),
	FOREIGN KEY("application_id") REFERENCES "APPLICATION"("application_id")
);

-- =====================================================
-- PART 2: INSERT TABLE STATEMENTS
-- =====================================================

-- Insert Students
INSERT INTO "STUDENT" VALUES (1,'Junyin Zhang','Information Technology',3,'zhang.ju@northeastern.edu');
INSERT INTO "STUDENT" VALUES (2,'Sarah Johnson','Computer Science',2,'johnson.s@northeastern.edu');
INSERT INTO "STUDENT" VALUES (3,'Michael Chen','Data Analytics',3,'chen.m@northeastern.edu');
INSERT INTO "STUDENT" VALUES (4,'Emily Rodriguez','Business Administration',2,'rodriguez.e@northeastern.edu');
INSERT INTO "STUDENT" VALUES (5,'David Kim','Computer Science',4,'kim.d@northeastern.edu');
INSERT INTO "STUDENT" VALUES (6,'Jessica Taylor','Information Systems',3,'taylor.j@northeastern.edu');
INSERT INTO "STUDENT" VALUES (7,'Ryan Patel','Data Science',2,'patel.r@northeastern.edu');
INSERT INTO "STUDENT" VALUES (8,'Amanda Lee','Cybersecurity',3,'lee.a@northeastern.edu');

-- Insert Employers
INSERT INTO "EMPLOYER" VALUES (1,'Google','Technology','recruit@google.com');
INSERT INTO "EMPLOYER" VALUES (2,'Microsoft','Technology','careers@microsoft.com');
INSERT INTO "EMPLOYER" VALUES (3,'Amazon','E-commerce/Technology','jobs@amazon.com');
INSERT INTO "EMPLOYER" VALUES (4,'Goldman Sachs','Finance','hr@goldmansachs.com');
INSERT INTO "EMPLOYER" VALUES (5,'Deloitte','Consulting','recruitment@deloitte.com');
INSERT INTO "EMPLOYER" VALUES (6,'Meta','Technology','careers@meta.com');
INSERT INTO "EMPLOYER" VALUES (7,'Apple','Technology','jobs@apple.com');
INSERT INTO "EMPLOYER" VALUES (8,'JPMorgan Chase','Finance','careers@jpmorgan.com');
INSERT INTO "EMPLOYER" VALUES (9,'Salesforce','Technology','jobs@salesforce.com');
INSERT INTO "EMPLOYER" VALUES (10,'IBM','Technology','recruit@ibm.com');

-- Insert Job Postings
INSERT INTO "JOB_POSTING" VALUES (1,1,'Software Engineering Intern','Mountain View, CA','2025-12-15','Develop scalable applications');
INSERT INTO "JOB_POSTING" VALUES (2,2,'Data Analytics Co-op','Redmond, WA','2025-12-20','Analyze business data and create reports');
INSERT INTO "JOB_POSTING" VALUES (3,3,'Cloud Engineering Intern','Seattle, WA','2025-12-18','Work with AWS infrastructure');
INSERT INTO "JOB_POSTING" VALUES (4,4,'Investment Banking Analyst','New York, NY','2025-12-10','Financial modeling and analysis');
INSERT INTO "JOB_POSTING" VALUES (5,5,'Technology Consulting Intern','Boston, MA','2025-12-22','Digital transformation projects');
INSERT INTO "JOB_POSTING" VALUES (6,6,'Product Management Intern','Menlo Park, CA','2025-12-25','Product strategy and roadmap');
INSERT INTO "JOB_POSTING" VALUES (7,7,'iOS Development Co-op','Cupertino, CA','2025-12-12','Build innovative iOS applications');
INSERT INTO "JOB_POSTING" VALUES (8,8,'Quantitative Analyst Intern','New York, NY','2025-12-16','Develop trading algorithms');
INSERT INTO "JOB_POSTING" VALUES (9,9,'Marketing Analytics Intern','San Francisco, CA','2025-12-28','Customer data analysis');
INSERT INTO "JOB_POSTING" VALUES (10,10,'AI/ML Research Intern','Yorktown Heights, NY','2025-12-30','Machine learning research');
INSERT INTO "JOB_POSTING" VALUES (11,1,'UI/UX Design Intern','New York, NY','2025-12-14','Design user interfaces');
INSERT INTO "JOB_POSTING" VALUES (12,3,'DevOps Engineer Co-op','Austin, TX','2025-12-19','CI/CD pipeline development');

-- Insert Applications
INSERT INTO "APPLICATION" VALUES (1,1,1,'Interviewing','2025-11-01','Phone screening completed, technical interview scheduled');
INSERT INTO "APPLICATION" VALUES (2,1,5,'Submitted','2025-11-15','Applied through university portal');
INSERT INTO "APPLICATION" VALUES (3,2,2,'Offer','2025-10-28','Received offer letter, deadline Dec 15');
INSERT INTO "APPLICATION" VALUES (4,2,3,'Rejected','2025-11-05','Did not pass technical assessment');
INSERT INTO "APPLICATION" VALUES (5,3,4,'Withdrawn','2025-11-10','Accepted another offer');
INSERT INTO "APPLICATION" VALUES (6,3,8,'Interviewing','2025-11-12','Second round interview next week');
INSERT INTO "APPLICATION" VALUES (7,4,6,'Submitted','2025-11-18','Strong referral from alumni');
INSERT INTO "APPLICATION" VALUES (8,5,7,'Interviewing','2025-11-08','Final round with hiring manager');
INSERT INTO "APPLICATION" VALUES (9,5,1,'Rejected','2025-11-02','Highly competitive process');
INSERT INTO "APPLICATION" VALUES (10,6,9,'Submitted','2025-11-20','Tailored resume for marketing role');
INSERT INTO "APPLICATION" VALUES (11,7,10,'Interviewing','2025-11-14','Research presentation scheduled');
INSERT INTO "APPLICATION" VALUES (12,8,11,'Submitted','2025-11-22','Portfolio submitted');
INSERT INTO "APPLICATION" VALUES (13,1,12,'Submitted','2025-11-25','DevOps experience highlighted');
INSERT INTO "APPLICATION" VALUES (14,4,5,'Interviewing','2025-11-16','Case study interview completed');
INSERT INTO "APPLICATION" VALUES (15,6,2,'Submitted','2025-11-23','Strong data analytics background');

-- Insert Application History
INSERT INTO "APPLICATION_HISTORY" VALUES (1,1,'Submitted','Interviewing','2025-11-10 14:30:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (2,3,'Submitted','Interviewing','2025-11-05 09:15:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (3,3,'Interviewing','Offer','2025-11-18 16:45:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (4,4,'Submitted','Interviewing','2025-11-12 10:00:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (5,4,'Interviewing','Rejected','2025-11-20 11:30:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (6,5,'Submitted','Interviewing','2025-11-15 13:20:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (7,5,'Interviewing','Withdrawn','2025-11-22 08:00:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (8,6,'Submitted','Interviewing','2025-11-19 15:00:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (9,8,'Submitted','Interviewing','2025-11-14 12:00:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (10,9,'Submitted','Rejected','2025-11-09 17:00:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (11,11,'Submitted','Interviewing','2025-11-21 10:30:00');
INSERT INTO "APPLICATION_HISTORY" VALUES (12,14,'Submitted','Interviewing','2025-11-24 14:00:00');

-- Insert Reminders
INSERT INTO "REMINDER" VALUES (1,1,'2025-12-13','Technical interview with Google - Prepare coding questions',0);
INSERT INTO "REMINDER" VALUES (2,2,'2025-12-20','Deloitte application deadline approaching',0);
INSERT INTO "REMINDER" VALUES (3,3,'2025-12-15','Microsoft offer decision deadline',0);
INSERT INTO "REMINDER" VALUES (4,6,'2025-12-14','JPMorgan second round interview',0);
INSERT INTO "REMINDER" VALUES (5,7,'2025-12-23','Meta application deadline approaching',0);
INSERT INTO "REMINDER" VALUES (6,8,'2025-12-11','Apple final round interview - Prepare portfolio',0);
INSERT INTO "REMINDER" VALUES (7,10,'2025-12-26','Salesforce application deadline approaching',0);
INSERT INTO "REMINDER" VALUES (8,11,'2025-12-12','IBM research presentation - Review findings',0);
INSERT INTO "REMINDER" VALUES (9,13,'2025-12-17','Amazon DevOps application deadline approaching',0);
INSERT INTO "REMINDER" VALUES (10,14,'2025-12-20','Deloitte case study follow-up',0);

COMMIT;

-- =====================================================
-- PART 3: SELECT STATEMENTS (Complex Queries)
-- =====================================================

-- -----------------------------------------------------
-- Query 1: Student Application Overview with Company Details
-- Purpose: Shows all applications with student names, job titles, companies, 
--          and current status. Useful for advisors to see overall application landscape.
-- Tables Used: APPLICATION, STUDENT, JOB_POSTING, EMPLOYER (4 tables)
-- -----------------------------------------------------
SELECT 
    s.name AS student_name,
    s.program,
    e.company_name,
    j.title AS job_title,
    j.location,
    a.status,
    a.submitted_date,
    j.deadline
FROM APPLICATION a
JOIN STUDENT s ON a.student_id = s.student_id
JOIN JOB_POSTING j ON a.job_id = j.job_id
JOIN EMPLOYER e ON j.employer_id = e.employer_id
ORDER BY s.name, a.submitted_date DESC;

-- -----------------------------------------------------
-- Query 2: Students with Active Interviews and Upcoming Deadlines
-- Purpose: Identifies students currently interviewing with reminder details.
--          Critical for time-sensitive follow-ups and interview preparation.
-- Tables Used: APPLICATION, STUDENT, JOB_POSTING, EMPLOYER, REMINDER (5 tables)
-- -----------------------------------------------------
SELECT 
    s.name AS student_name,
    s.email,
    e.company_name,
    j.title AS job_title,
    a.status,
    r.due_date AS reminder_date,
    r.message AS reminder_message
FROM APPLICATION a
JOIN STUDENT s ON a.student_id = s.student_id
JOIN JOB_POSTING j ON a.job_id = j.job_id
JOIN EMPLOYER e ON j.employer_id = e.employer_id
JOIN REMINDER r ON a.application_id = r.application_id
WHERE a.status = 'Interviewing' 
  AND r.is_completed = 0
  AND r.due_date >= date('now')
ORDER BY r.due_date;

-- -----------------------------------------------------
-- Query 3: Application Success Rate by Industry
-- Purpose: Analyzes which industries have highest offer rates.
--          Helps students understand competitive landscape and focus efforts.
-- Tables Used: APPLICATION, JOB_POSTING, EMPLOYER (3 tables)
-- -----------------------------------------------------
SELECT 
    e.industry,
    COUNT(DISTINCT a.application_id) AS total_applications,
    SUM(CASE WHEN a.status = 'Offer' THEN 1 ELSE 0 END) AS offers_received,
    SUM(CASE WHEN a.status = 'Interviewing' THEN 1 ELSE 0 END) AS currently_interviewing,
    SUM(CASE WHEN a.status = 'Rejected' THEN 1 ELSE 0 END) AS rejections,
    ROUND(CAST(SUM(CASE WHEN a.status = 'Offer' THEN 1 ELSE 0 END) AS FLOAT) / 
          COUNT(DISTINCT a.application_id) * 100, 2) AS offer_rate_percentage
FROM APPLICATION a
JOIN JOB_POSTING j ON a.job_id = j.job_id
JOIN EMPLOYER e ON j.employer_id = e.employer_id
GROUP BY e.industry
ORDER BY offer_rate_percentage DESC;

-- -----------------------------------------------------
-- Query 4: Student Activity Report with Application History
-- Purpose: Tracks each student's progression through application stages.
--          Shows engagement level and success patterns for advisor monitoring.
-- Tables Used: STUDENT, APPLICATION, APPLICATION_HISTORY (3 tables)
-- -----------------------------------------------------
SELECT 
    s.name AS student_name,
    s.program,
    COUNT(DISTINCT a.application_id) AS total_applications,
    COUNT(DISTINCT ah.history_id) AS total_status_changes,
    SUM(CASE WHEN a.status = 'Offer' THEN 1 ELSE 0 END) AS offers,
    SUM(CASE WHEN a.status = 'Interviewing' THEN 1 ELSE 0 END) AS active_interviews,
    MAX(a.submitted_date) AS most_recent_application
FROM STUDENT s
LEFT JOIN APPLICATION a ON s.student_id = a.student_id
LEFT JOIN APPLICATION_HISTORY ah ON a.application_id = ah.application_id
GROUP BY s.student_id, s.name, s.program
HAVING COUNT(DISTINCT a.application_id) > 0
ORDER BY total_applications DESC;

-- -----------------------------------------------------
-- Query 5: Urgent Action Items Dashboard
-- Purpose: Combines applications and reminders needing immediate attention.
--          Critical for students to prioritize their work and avoid missing deadlines.
-- Tables Used: APPLICATION, STUDENT, JOB_POSTING, EMPLOYER, REMINDER (5 tables)
-- -----------------------------------------------------
SELECT 
    s.name AS student_name,
    s.email,
    e.company_name,
    j.title AS job_title,
    a.status,
    CASE 
        WHEN r.due_date IS NOT NULL THEN r.due_date
        WHEN j.deadline < date('now', '+7 days') THEN j.deadline
        ELSE NULL
    END AS action_date,
    CASE 
        WHEN r.message IS NOT NULL THEN r.message
        WHEN j.deadline < date('now', '+7 days') THEN 'Application deadline approaching!'
        ELSE 'No urgent action'
    END AS action_item,
    CASE 
        WHEN r.due_date < date('now') OR j.deadline < date('now') THEN 'OVERDUE'
        WHEN r.due_date <= date('now', '+3 days') OR j.deadline <= date('now', '+3 days') THEN 'URGENT'
        ELSE 'UPCOMING'
    END AS priority
FROM APPLICATION a
JOIN STUDENT s ON a.student_id = s.student_id
JOIN JOB_POSTING j ON a.job_id = j.job_id
JOIN EMPLOYER e ON j.employer_id = e.employer_id
LEFT JOIN REMINDER r ON a.application_id = r.application_id AND r.is_completed = 0
WHERE a.status IN ('Submitted', 'Interviewing')
  AND (r.due_date IS NOT NULL OR j.deadline <= date('now', '+14 days'))
ORDER BY 
    CASE priority
        WHEN 'OVERDUE' THEN 1
        WHEN 'URGENT' THEN 2
        ELSE 3
    END,
    action_date;

-- -----------------------------------------------------
-- Query 6: Employer Popularity and Application Distribution
-- Purpose: Shows which companies are most popular among students.
--          Helps understand market trends and competitive positions.
-- Tables Used: EMPLOYER, JOB_POSTING, APPLICATION (3 tables)
-- -----------------------------------------------------
SELECT 
    e.company_name,
    e.industry,
    COUNT(DISTINCT j.job_id) AS total_job_postings,
    COUNT(DISTINCT a.application_id) AS total_applications,
    ROUND(CAST(COUNT(DISTINCT a.application_id) AS FLOAT) / 
          COUNT(DISTINCT j.job_id), 2) AS avg_applications_per_job,
    SUM(CASE WHEN a.status = 'Offer' THEN 1 ELSE 0 END) AS offers_made
FROM EMPLOYER e
JOIN JOB_POSTING j ON e.employer_id = j.employer_id
LEFT JOIN APPLICATION a ON j.job_id = a.job_id
GROUP BY e.employer_id, e.company_name, e.industry
ORDER BY total_applications DESC;

-- -----------------------------------------------------
-- Query 7: Application Timeline Analysis
-- Purpose: Shows conversion rates from submission to interview to offer.
--          Useful for understanding typical timelines and planning follow-ups.
-- Tables Used: APPLICATION, STUDENT, JOB_POSTING, EMPLOYER, APPLICATION_HISTORY (5 tables)
-- -----------------------------------------------------
SELECT 
    a.application_id,
    s.name AS student_name,
    e.company_name,
    j.title,
    a.submitted_date,
    MIN(CASE WHEN ah.new_status = 'Interviewing' THEN ah.changed_at END) AS first_interview_date,
    MIN(CASE WHEN ah.new_status = 'Offer' THEN ah.changed_at END) AS offer_date,
    a.status AS current_status,
    JULIANDAY(MIN(CASE WHEN ah.new_status = 'Interviewing' THEN ah.changed_at END)) - 
        JULIANDAY(a.submitted_date) AS days_to_interview,
    JULIANDAY(MIN(CASE WHEN ah.new_status = 'Offer' THEN ah.changed_at END)) - 
        JULIANDAY(a.submitted_date) AS days_to_offer
FROM APPLICATION a
JOIN STUDENT s ON a.student_id = s.student_id
JOIN JOB_POSTING j ON a.job_id = j.job_id
JOIN EMPLOYER e ON j.employer_id = e.employer_id
LEFT JOIN APPLICATION_HISTORY ah ON a.application_id = ah.application_id
GROUP BY a.application_id, s.name, e.company_name, j.title, a.submitted_date, a.status
HAVING a.status IN ('Interviewing', 'Offer', 'Rejected')
ORDER BY a.submitted_date DESC;

-- =====================================================
-- END OF SQL FILE
-- =====================================================