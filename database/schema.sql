-- ============================================================================
-- Psychology Assessment Assistant Database Schema
-- MySQL Database Creation Script
-- ============================================================================

-- Create Database
CREATE DATABASE IF NOT EXISTS assess_assist_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE assess_assist_db;

-- ============================================================================
-- RBAC (Role-Based Access Control) Tables
-- ============================================================================

-- Roles Table
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_name (name)
) ENGINE=InnoDB;

-- Permissions Table
CREATE TABLE permission (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    resource VARCHAR(100) NOT NULL COMMENT 'e.g., users, assessments, patients',
    action VARCHAR(50) NOT NULL COMMENT 'e.g., create, read, update, delete, list, all',
    description TEXT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_resource_action (resource, action),
    INDEX idx_name (name)
) ENGINE=InnoDB;

-- Role-Permission Junction Table
CREATE TABLE rolePermission (
    id INT AUTO_INCREMENT PRIMARY KEY,
    roleId INT NOT NULL,
    permissionId INT NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (roleId) REFERENCES role(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (permissionId) REFERENCES permission(id) ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE KEY unique_role_permission (roleId, permissionId),
    INDEX idx_role (roleId),
    INDEX idx_permission (permissionId)
) ENGINE=InnoDB;

-- Users Table (Unified table for all user types with RBAC)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NULL,
    password VARCHAR(255) NOT NULL COMMENT 'Hashed password',
    roleId INT NOT NULL,
    dateOfBirth DATE NULL,
    gender ENUM('male', 'female', 'other', 'prefer_not_to_say') NULL,
    address TEXT NULL,
    
    -- Psychologist specific fields
    licenseNumber VARCHAR(50) NULL,
    specialization VARCHAR(255) NULL,
    credentials VARCHAR(255) NULL,
    clinicName VARCHAR(255) NULL,
    clinicAddress TEXT NULL,
    
    -- Patient specific fields
    emergencyContact VARCHAR(255) NULL,
    emergencyPhone VARCHAR(20) NULL,
    medicalHistory TEXT NULL,
    assignedPsychologistId INT NULL COMMENT 'For patient users',
    
    isActive BOOLEAN DEFAULT TRUE,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (roleId) REFERENCES role(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (assignedPsychologistId) REFERENCES user(id) ON DELETE SET NULL ON UPDATE CASCADE,
    INDEX idx_email (email),
    INDEX idx_role (roleId),
    INDEX idx_license (licenseNumber),
    INDEX idx_active (isActive),
    INDEX idx_assigned_psychologist (assignedPsychologistId)
) ENGINE=InnoDB;

-- ============================================================================
-- Core Tables for Psychology Practice (Legacy - for backward compatibility)
-- ============================================================================

-- Psychologists Table
CREATE TABLE psychologists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NULL,
    licenseNumber VARCHAR(50) NOT NULL,
    specialization VARCHAR(255) NULL COMMENT 'e.g., Clinical Psychology, Child Psychology',
    credentials VARCHAR(255) NULL COMMENT 'e.g., PhD, Licensed Clinical Psychologist',
    clinicName VARCHAR(255) NULL,
    clinicAddress TEXT NULL,
    isActive BOOLEAN DEFAULT TRUE,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_license (licenseNumber),
    INDEX idx_active (isActive)
) ENGINE=InnoDB;

-- Patients Table
CREATE TABLE patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    dateOfBirth DATE NOT NULL,
    gender ENUM('male', 'female', 'other', 'prefer-not-to-say') NOT NULL,
    email VARCHAR(255) NULL,
    phone VARCHAR(20) NULL,
    address TEXT NULL,
    emergencyContact VARCHAR(255) NULL,
    emergencyPhone VARCHAR(20) NULL,
    medicalHistory TEXT NULL COMMENT 'Can store JSON or plain text',
    notes TEXT NULL COMMENT 'General notes about the patient',
    psychologistId INT NOT NULL,
    isActive BOOLEAN DEFAULT TRUE,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (psychologistId) REFERENCES psychologists(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_psychologist (psychologistId),
    INDEX idx_name (lastName, firstName),
    INDEX idx_active (isActive)
) ENGINE=InnoDB;

-- Assessments Table
CREATE TABLE assessments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT NULL,
    assessmentType VARCHAR(100) NULL COMMENT 'e.g., Initial Assessment, Follow-up, Psychological Evaluation',
    status ENUM('scheduled', 'in-progress', 'completed', 'cancelled') NOT NULL DEFAULT 'scheduled',
    scheduledDate DATETIME NULL,
    completedDate DATETIME NULL,
    duration INT NULL COMMENT 'Duration in minutes',
    chiefComplaint TEXT NULL COMMENT 'Main reason for the assessment',
    diagnosis TEXT NULL,
    treatmentPlan TEXT NULL,
    recommendations TEXT NULL,
    scores JSON NULL COMMENT 'For storing test scores and results',
    summary TEXT NULL COMMENT 'Overall assessment summary',
    psychologistId INT NOT NULL,
    patientId INT NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (psychologistId) REFERENCES psychologists(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (patientId) REFERENCES patients(id) ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX idx_psychologist (psychologistId),
    INDEX idx_patient (patientId),
    INDEX idx_status (status),
    INDEX idx_scheduled_date (scheduledDate),
    INDEX idx_completed_date (completedDate)
) ENGINE=InnoDB;

-- Assessment Notes Table
CREATE TABLE assessment_notes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    noteType ENUM('observation', 'diagnosis', 'treatment', 'progress', 'general') DEFAULT 'general',
    isConfidential BOOLEAN DEFAULT FALSE,
    assessmentId INT NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (assessmentId) REFERENCES assessments(id) ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX idx_assessment (assessmentId),
    INDEX idx_note_type (noteType),
    INDEX idx_created_at (createdAt)
) ENGINE=InnoDB;

-- Questions Table
CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    questionText TEXT NOT NULL,
    questionType ENUM('multiple_choice', 'single_select', 'multi_select', 'descriptive', 'rating_scale', 'yes_no') NOT NULL,
    options JSON NULL COMMENT 'Array of options for select/multiple choice questions',
    minRating INT NULL COMMENT 'Minimum value for rating scale',
    maxRating INT NULL COMMENT 'Maximum value for rating scale',
    category VARCHAR(100) NULL COMMENT 'Question category like Anxiety, Depression, etc',
    orderIndex INT DEFAULT 0,
    isRequired BOOLEAN DEFAULT FALSE,
    assessmentId INT NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (assessmentId) REFERENCES assessments(id) ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX idx_assessment (assessmentId),
    INDEX idx_category (category),
    INDEX idx_order (orderIndex)
) ENGINE=InnoDB;

-- Responses Table  
CREATE TABLE responses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    textResponse TEXT NULL COMMENT 'For descriptive answers',
    selectedOption VARCHAR(255) NULL COMMENT 'For single select questions',
    selectedOptions JSON NULL COMMENT 'Array of selected options for multi-select',
    ratingValue INT NULL COMMENT 'Value for rating scale questions',
    questionId INT NOT NULL,
    assessmentId INT NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (questionId) REFERENCES questions(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (assessmentId) REFERENCES assessments(id) ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX idx_question (questionId),
    INDEX idx_assessment (assessmentId)
) ENGINE=InnoDB;

-- ============================================================================
-- Sample Data for Psychology Assessment System
-- ============================================================================

-- Insert Roles
INSERT INTO role (name, description) VALUES
('Admin', 'System administrator with full access to all features'),
('Psychologist', 'Licensed psychologist who can assess patients and manage assessments'),
('Patient', 'Patient who can view their own assessments and respond to questions'),
('Receptionist', 'Front desk staff who can schedule appointments and manage patient records');

-- Insert Permissions
INSERT INTO permission (name, resource, action, description) VALUES
-- User permissions
('Manage Users', 'users', 'all', 'Full access to user management'),
('View Users', 'users', 'read', 'Can view user information'),
('Create Users', 'users', 'create', 'Can create new users'),
('Update Users', 'users', 'update', 'Can update user information'),
('Delete Users', 'users', 'delete', 'Can delete users'),

-- Role permissions
('Manage Roles', 'roles', 'all', 'Full access to role management'),
('View Roles', 'roles', 'read', 'Can view roles'),

-- Permission permissions
('Manage Permissions', 'permissions', 'all', 'Full access to permission management'),
('View Permissions', 'permissions', 'read', 'Can view permissions'),

-- Assessment permissions
('Manage Assessments', 'assessments', 'all', 'Full access to assessment management'),
('View Assessments', 'assessments', 'read', 'Can view assessments'),
('Create Assessments', 'assessments', 'create', 'Can create new assessments'),
('Update Assessments', 'assessments', 'update', 'Can update assessments'),
('Delete Assessments', 'assessments', 'delete', 'Can delete assessments'),

-- Patient permissions
('Manage Patients', 'patients', 'all', 'Full access to patient management'),
('View Patients', 'patients', 'read', 'Can view patient information'),
('Create Patients', 'patients', 'create', 'Can create new patient records'),
('Update Patients', 'patients', 'update', 'Can update patient information'),

-- Question permissions
('Manage Questions', 'questions', 'all', 'Full access to question management'),
('View Questions', 'questions', 'read', 'Can view questions'),
('Create Questions', 'questions', 'create', 'Can create questions'),
('Update Questions', 'questions', 'update', 'Can update questions'),

-- Response permissions
('Manage Responses', 'responses', 'all', 'Full access to response management'),
('View Responses', 'responses', 'read', 'Can view responses'),
('Create Responses', 'responses', 'create', 'Can submit responses'),
('Update Responses', 'responses', 'update', 'Can update responses');

-- Assign Permissions to Roles

-- Admin gets all permissions
INSERT INTO rolePermission (roleId, permissionId)
SELECT 1, id FROM permission;

-- Psychologist permissions
INSERT INTO rolePermission (roleId, permissionId)
SELECT 2, id FROM permission WHERE resource IN ('assessments', 'patients', 'questions', 'responses');

-- Patient permissions (limited to viewing their own data and creating responses)
INSERT INTO rolePermission (roleId, permissionId)
SELECT 3, id FROM permission WHERE 
    (resource = 'assessments' AND action = 'read') OR
    (resource = 'responses' AND action IN ('read', 'create'));

-- Receptionist permissions
INSERT INTO rolePermission (roleId, permissionId)
SELECT 4, id FROM permission WHERE 
    (resource = 'patients' AND action IN ('read', 'create', 'update')) OR
    (resource = 'assessments' AND action IN ('read', 'create'));

-- Insert sample users with RBAC
-- Password for all users: 'password123' (in production, this should be properly hashed)
INSERT INTO user (firstName, lastName, email, phone, password, roleId, licenseNumber, specialization, credentials, clinicName, clinicAddress, isActive) VALUES
('Dr. Sarah', 'Johnson', 'sarah.johnson@psyclinic.com', '+1-555-0101', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 2, 'PSY-12345', 'Clinical Psychology', 'PhD, Licensed Clinical Psychologist', 'Mind & Wellness Clinic', '123 Health St, New York, NY 10001', TRUE),
('Dr. Michael', 'Chen', 'michael.chen@psyclinic.com', '+1-555-0102', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 2, 'PSY-67890', 'Child Psychology', 'PsyD, Board Certified', 'Child Development Center', '456 Care Ave, Los Angeles, CA 90001', TRUE),
('Dr. Emily', 'Rodriguez', 'emily.rodriguez@psyclinic.com', '+1-555-0103', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 2, 'PSY-24680', 'Neuropsychology', 'PhD, ABPP-CN', 'Neuroscience Institute', '789 Brain Blvd, Chicago, IL 60601', TRUE);

INSERT INTO user (firstName, lastName, email, phone, password, roleId, dateOfBirth, gender, address, emergencyContact, emergencyPhone, assignedPsychologistId, isActive) VALUES
('John', 'Smith', 'john.smith@email.com', '+1-555-1001', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '1985-03-15', 'male', '100 Main St, Apt 2B, New York, NY 10002', 'Jane Smith (spouse)', '+1-555-1002', 1, TRUE),
('Maria', 'Garcia', 'maria.garcia@email.com', '+1-555-1003', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '1992-07-22', 'female', '200 Oak Ave, Los Angeles, CA 90002', 'Carlos Garcia (father)', '+1-555-1004', 2, TRUE),
('David', 'Lee', 'david.lee@email.com', '+1-555-1005', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '1978-11-08', 'male', '300 Elm Dr, Chicago, IL 60602', 'Susan Lee (sister)', '+1-555-1006', 1, TRUE),
('Emma', 'Wilson', 'emma.wilson@email.com', '+1-555-1007', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '2010-05-30', 'female', '400 Pine Rd, Los Angeles, CA 90003', 'Robert Wilson (father)', '+1-555-1007', 2, TRUE),
('Robert', 'Brown', 'robert.brown@email.com', '+1-555-1008', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '1965-09-12', 'male', '500 Maple Ln, Chicago, IL 60603', 'Mary Brown (wife)', '+1-555-1009', 3, TRUE);

INSERT INTO user (firstName, lastName, email, phone, password, roleId, isActive) VALUES
('Admin', 'User', 'admin@psyclinic.com', '+1-555-0001', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 1, TRUE),
('Lisa', 'Martinez', 'lisa.martinez@psyclinic.com', '+1-555-0201', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 4, TRUE);

-- Insert sample psychologists (Legacy table)
INSERT INTO psychologists (firstName, lastName, email, phone, licenseNumber, specialization, credentials, clinicName, clinicAddress) VALUES
('Dr. Sarah', 'Johnson', 'sarah.johnson@psyclinic.com', '+1-555-0101', 'PSY-12345', 'Clinical Psychology', 'PhD, Licensed Clinical Psychologist', 'Mind & Wellness Clinic', '123 Health St, New York, NY 10001'),
('Dr. Michael', 'Chen', 'michael.chen@psyclinic.com', '+1-555-0102', 'PSY-67890', 'Child Psychology', 'PsyD, Board Certified', 'Child Development Center', '456 Care Ave, Los Angeles, CA 90001'),
('Dr. Emily', 'Rodriguez', 'emily.rodriguez@psyclinic.com', '+1-555-0103', 'PSY-24680', 'Neuropsychology', 'PhD, ABPP-CN', 'Neuroscience Institute', '789 Brain Blvd, Chicago, IL 60601');

-- Insert sample patients
INSERT INTO patients (firstName, lastName, dateOfBirth, gender, email, phone, address, emergencyContact, emergencyPhone, psychologistId) VALUES
('John', 'Smith', '1985-03-15', 'male', 'john.smith@email.com', '+1-555-1001', '100 Main St, Apt 2B, New York, NY 10002', 'Jane Smith (spouse)', '+1-555-1002', 1),
('Maria', 'Garcia', '1992-07-22', 'female', 'maria.garcia@email.com', '+1-555-1003', '200 Oak Ave, Los Angeles, CA 90002', 'Carlos Garcia (father)', '+1-555-1004', 2),
('David', 'Lee', '1978-11-08', 'male', 'david.lee@email.com', '+1-555-1005', '300 Elm Dr, Chicago, IL 60602', 'Susan Lee (sister)', '+1-555-1006', 1),
('Emma', 'Wilson', '2010-05-30', 'female', 'parent.wilson@email.com', '+1-555-1007', '400 Pine Rd, Los Angeles, CA 90003', 'Robert Wilson (father)', '+1-555-1007', 2),
('Robert', 'Brown', '1965-09-12', 'male', 'robert.brown@email.com', '+1-555-1008', '500 Maple Ln, Chicago, IL 60603', 'Mary Brown (wife)', '+1-555-1009', 3);

-- Insert sample assessments
INSERT INTO assessments (title, description, assessmentType, status, scheduledDate, psychologistId, patientId, chiefComplaint) VALUES
('Initial Psychological Evaluation', 'Comprehensive psychological assessment', 'Initial Assessment', 'completed', '2025-10-15 10:00:00', 1, 1, 'Anxiety and stress management'),
('Follow-up Session', 'Progress review and treatment adjustment', 'Follow-up', 'completed', '2025-10-22 14:00:00', 1, 1, 'Follow-up on anxiety treatment'),
('Child Behavioral Assessment', 'Assessment of behavioral concerns in school setting', 'Behavioral Evaluation', 'completed', '2025-10-18 09:00:00', 2, 4, 'Difficulty focusing in class, hyperactive behavior'),
('Cognitive Assessment', 'Neuropsychological evaluation for memory concerns', 'Neuropsychological Evaluation', 'in-progress', '2025-10-25 11:00:00', 3, 5, 'Memory loss and cognitive decline'),
('Depression Screening', 'Initial screening for depression symptoms', 'Initial Assessment', 'scheduled', '2025-10-30 15:00:00', 1, 3, 'Persistent sadness and loss of interest');

-- Update completed assessments with full data
UPDATE assessments SET 
    completedDate = '2025-10-15 11:30:00',
    duration = 90,
    diagnosis = 'Generalized Anxiety Disorder (GAD), Moderate',
    treatmentPlan = 'Cognitive Behavioral Therapy (CBT) - 12 weekly sessions\nStress management techniques\nRelaxation exercises',
    recommendations = 'Continue with weekly therapy sessions\nPractice mindfulness daily\nConsider medication consultation if symptoms persist',
    summary = 'Patient presents with moderate anxiety symptoms affecting daily functioning. Shows good insight and motivation for treatment. Recommended CBT with possible pharmacological support.'
WHERE id = 1;

UPDATE assessments SET 
    completedDate = '2025-10-22 15:00:00',
    duration = 60,
    diagnosis = 'Generalized Anxiety Disorder (GAD), Improving',
    treatmentPlan = 'Continue CBT sessions\nIncrease exposure therapy exercises',
    recommendations = 'Patient showing positive response to treatment\nContinue current therapeutic approach',
    summary = 'Significant improvement noted. Patient reports reduced anxiety levels and better coping mechanisms.'
WHERE id = 2;

UPDATE assessments SET 
    completedDate = '2025-10-18 11:00:00',
    duration = 120,
    diagnosis = 'Attention-Deficit/Hyperactivity Disorder (ADHD), Combined Type',
    treatmentPlan = 'Behavioral intervention plan for school\nParent training sessions\nCoordination with school counselor',
    recommendations = 'Implement structured daily routine\nRegular follow-ups every 2 weeks\nConsider medication evaluation',
    summary = 'Child exhibits classic ADHD symptoms. Comprehensive treatment plan developed involving parents and school.'
WHERE id = 3;

-- Insert sample assessment notes
INSERT INTO assessment_notes (title, content, noteType, assessmentId) VALUES
('Initial Observations', 'Patient appeared anxious but cooperative. Good eye contact maintained throughout session. Spoke clearly about symptoms and their impact on daily life.', 'observation', 1),
('Symptom Assessment', 'GAD-7 Score: 14 (Moderate anxiety)\nReports difficulty sleeping, constant worry, muscle tension\nSymptoms present for approximately 6 months', 'diagnosis', 1),
('Treatment Goals', 'Short-term: Reduce anxiety symptoms by 30% within 4 weeks\nLong-term: Develop sustainable coping mechanisms\nLearn to identify and challenge anxious thoughts', 'treatment', 1),
('Session 2 Progress', 'Patient reports practicing deep breathing exercises daily. Noticed slight improvement in sleep quality. Still experiencing worry but feeling more in control.', 'progress', 2),
('Homework Assignment', 'Assigned thought record worksheet to identify automatic negative thoughts. Practice progressive muscle relaxation twice daily.', 'treatment', 2),
('Behavioral Observations', 'Child demonstrated difficulty sitting still during assessment. Frequently interrupted. Showed impulsivity in responses. Unable to complete tasks requiring sustained attention.', 'observation', 3),
('Parent Interview Notes', 'Parents report similar behaviors at home. Struggles with homework completion. Often forgets instructions. Has trouble organizing belongings.', 'observation', 3),
('School Report Review', 'Teacher reports academic performance below potential. Disruptive in class. Difficulty following multi-step instructions. Positive peer relationships.', 'observation', 3);

-- Insert sample questions for Assessment #1 (Anxiety Assessment)
INSERT INTO questions (questionText, questionType, options, category, orderIndex, isRequired, assessmentId) VALUES
('Over the last 2 weeks, how often have you felt nervous, anxious, or on edge?', 'single_select', '["Not at all", "Several days", "More than half the days", "Nearly every day"]', 'Anxiety', 1, TRUE, 1),
('How would you rate your overall anxiety level on a scale of 1-10?', 'rating_scale', NULL, 'Anxiety', 2, TRUE, 1),
('Which of the following symptoms have you experienced? (Select all that apply)', 'multi_select', '["Racing thoughts", "Difficulty sleeping", "Rapid heartbeat", "Sweating", "Trembling", "Difficulty concentrating", "Muscle tension", "Restlessness"]', 'Anxiety', 3, TRUE, 1),
('Please describe any specific situations or triggers that make your anxiety worse:', 'descriptive', NULL, 'Anxiety', 4, FALSE, 1),
('Are you currently taking any medication for anxiety or depression?', 'yes_no', '["Yes", "No"]', 'Medical History', 5, TRUE, 1),
('How much does anxiety interfere with your daily activities?', 'single_select', '["Not at all", "Somewhat", "Moderately", "Severely"]', 'Functional Impact', 6, TRUE, 1);

-- Set rating scale min/max values
UPDATE questions SET minRating = 1, maxRating = 10 WHERE questionType = 'rating_scale' AND assessmentId = 1;

-- Insert sample responses for Assessment #1
INSERT INTO responses (questionId, assessmentId, selectedOption) VALUES
(1, 1, 'More than half the days'),
(5, 1, 'No'),
(6, 1, 'Moderately');

INSERT INTO responses (questionId, assessmentId, ratingValue) VALUES
(2, 1, 7);

INSERT INTO responses (questionId, assessmentId, selectedOptions) VALUES
(3, 1, '["Racing thoughts", "Difficulty sleeping", "Difficulty concentrating", "Muscle tension"]');

INSERT INTO responses (questionId, assessmentId, textResponse) VALUES
(4, 1, 'Work deadlines and presentations make me very anxious. Also feel anxious in crowded social settings like parties or large gatherings. Sometimes wake up feeling anxious without any specific trigger.');

-- Insert sample questions for Assessment #2 (Depression Screening)
INSERT INTO questions (questionText, questionType, options, category, orderIndex, isRequired, assessmentId) VALUES
('Over the last 2 weeks, how often have you felt down, depressed, or hopeless?', 'single_select', '["Not at all", "Several days", "More than half the days", "Nearly every day"]', 'Depression', 1, TRUE, 2),
('How would you rate your current mood on a scale of 1-10? (1=Very sad, 10=Very happy)', 'rating_scale', NULL, 'Depression', 2, TRUE, 2),
('Have you experienced any of the following? (Select all that apply)', 'multi_select', '["Loss of interest in hobbies", "Changes in appetite", "Sleep problems", "Fatigue or low energy", "Difficulty concentrating", "Feelings of worthlessness", "Moving or speaking slowly"]', 'Depression', 3, TRUE, 2),
('Have you had any thoughts of self-harm or suicide?', 'yes_no', '["Yes", "No"]', 'Safety Assessment', 4, TRUE, 2),
('Describe any recent major life changes or stressors:', 'descriptive', NULL, 'Psychosocial', 5, FALSE, 2);

UPDATE questions SET minRating = 1, maxRating = 10 WHERE questionType = 'rating_scale' AND assessmentId = 2;

-- Insert sample questions for Assessment #3 (Child ADHD Assessment)
INSERT INTO questions (questionText, questionType, options, category, orderIndex, isRequired, assessmentId) VALUES
('How often does the child have difficulty sustaining attention in tasks or play?', 'single_select', '["Never", "Rarely", "Sometimes", "Often", "Very Often"]', 'Attention', 1, TRUE, 3),
('Rate the severity of hyperactivity symptoms (1=Minimal, 10=Severe):', 'rating_scale', NULL, 'Hyperactivity', 2, TRUE, 3),
('Which behaviors have you observed? (Select all that apply)', 'multi_select', '["Fidgets with hands or feet", "Difficulty remaining seated", "Interrupts others", "Difficulty waiting turn", "Talks excessively", "Loses things", "Easily distracted", "Forgetful"]', 'ADHD Symptoms', 3, TRUE, 3),
('Does the child have any previous diagnoses or currently taking medication?', 'yes_no', '["Yes", "No"]', 'Medical History', 4, TRUE, 3),
('Describe the child''s performance in school and social interactions:', 'descriptive', NULL, 'Functional Assessment', 5, FALSE, 3);

UPDATE questions SET minRating = 1, maxRating = 10 WHERE questionType = 'rating_scale' AND assessmentId = 3;

-- ============================================================================
-- Useful Queries for Psychology Practice
-- ============================================================================

-- View all patients for a specific psychologist with their assessment count
/*
SELECT 
    p.id,
    CONCAT(p.firstName, ' ', p.lastName) as patientName,
    p.dateOfBirth,
    p.gender,
    p.email,
    p.phone,
    COUNT(a.id) as totalAssessments,
    SUM(CASE WHEN a.status = 'completed' THEN 1 ELSE 0 END) as completedAssessments,
    MAX(a.scheduledDate) as lastAssessmentDate
FROM patients p
LEFT JOIN assessments a ON p.id = a.patientId
WHERE p.psychologistId = 1 AND p.isActive = TRUE
GROUP BY p.id
ORDER BY lastAssessmentDate DESC;
*/

-- Get complete patient assessment history with summary
/*
SELECT 
    CONCAT(pat.firstName, ' ', pat.lastName) as patientName,
    CONCAT(psy.firstName, ' ', psy.lastName) as psychologistName,
    a.title,
    a.assessmentType,
    a.status,
    a.scheduledDate,
    a.completedDate,
    a.diagnosis,
    a.summary,
    COUNT(an.id) as notesCount
FROM assessments a
JOIN patients pat ON a.patientId = pat.id
JOIN psychologists psy ON a.psychologistId = psy.id
LEFT JOIN assessment_notes an ON a.id = an.assessmentId
WHERE pat.id = 1
GROUP BY a.id
ORDER BY a.scheduledDate DESC;
*/

-- Get assessment with all related notes
/*
SELECT 
    a.id as assessmentId,
    a.title,
    a.status,
    a.diagnosis,
    a.summary,
    an.id as noteId,
    an.title as noteTitle,
    an.content as noteContent,
    an.noteType,
    an.createdAt as noteDate
FROM assessments a
LEFT JOIN assessment_notes an ON a.id = an.assessmentId
WHERE a.id = 1
ORDER BY an.createdAt;
*/

-- Psychologist's upcoming appointments
/*
SELECT 
    a.id,
    CONCAT(p.firstName, ' ', p.lastName) as patientName,
    a.title,
    a.assessmentType,
    a.scheduledDate,
    a.duration,
    p.phone as patientPhone
FROM assessments a
JOIN patients p ON a.patientId = p.id
WHERE a.psychologistId = 1 
    AND a.status = 'scheduled'
    AND a.scheduledDate >= NOW()
ORDER BY a.scheduledDate ASC;
*/

-- Patient summary report
/*
SELECT 
    CONCAT(p.firstName, ' ', p.lastName) as patientName,
    p.dateOfBirth,
    TIMESTAMPDIFF(YEAR, p.dateOfBirth, CURDATE()) as age,
    p.gender,
    COUNT(a.id) as totalAssessments,
    MIN(a.scheduledDate) as firstVisit,
    MAX(a.scheduledDate) as lastVisit,
    GROUP_CONCAT(DISTINCT a.diagnosis SEPARATOR '; ') as diagnoses
FROM patients p
LEFT JOIN assessments a ON p.id = a.patientId
WHERE p.id = 1
GROUP BY p.id;
*/