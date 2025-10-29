-- ============================================================================
-- Add RBAC Tables to Existing Database
-- Run this to add Role-Based Access Control to assess_assist_db
-- ============================================================================

USE assess_assist_db;

-- ============================================================================
-- RBAC (Role-Based Access Control) Tables
-- ============================================================================

-- Roles Table
CREATE TABLE IF NOT EXISTS role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_name (name)
) ENGINE=InnoDB;

-- Permissions Table
CREATE TABLE IF NOT EXISTS permission (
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
CREATE TABLE IF NOT EXISTS rolePermission (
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
CREATE TABLE IF NOT EXISTS user (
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
-- Seed Data for RBAC System
-- ============================================================================

-- Insert Roles
INSERT INTO role (name, description) VALUES
('Admin', 'System administrator with full access to all features'),
('Psychologist', 'Licensed psychologist who can assess patients and manage assessments'),
('Patient', 'Patient who can view their own assessments and respond to questions'),
('Receptionist', 'Front desk staff who can schedule appointments and manage patient records')
ON DUPLICATE KEY UPDATE description=VALUES(description);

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
('Update Responses', 'responses', 'update', 'Can update responses')
ON DUPLICATE KEY UPDATE description=VALUES(description);

-- Clear existing role-permission assignments
DELETE FROM rolePermission;

-- Assign Permissions to Roles

-- Admin (roleId=1) gets all permissions
INSERT INTO rolePermission (roleId, permissionId)
SELECT 1, id FROM permission;

-- Psychologist (roleId=2) permissions
INSERT INTO rolePermission (roleId, permissionId)
SELECT 2, id FROM permission WHERE resource IN ('assessments', 'patients', 'questions', 'responses');

-- Patient (roleId=3) permissions (limited to viewing their own data and creating responses)
INSERT INTO rolePermission (roleId, permissionId)
SELECT 3, id FROM permission WHERE 
    (resource = 'assessments' AND action = 'read') OR
    (resource = 'responses' AND action IN ('read', 'create'));

-- Receptionist (roleId=4) permissions
INSERT INTO rolePermission (roleId, permissionId)
SELECT 4, id FROM permission WHERE 
    (resource = 'patients' AND action IN ('read', 'create', 'update')) OR
    (resource = 'assessments' AND action IN ('read', 'create'));

-- ============================================================================
-- Sample Users with RBAC
-- ============================================================================

-- Insert sample users with RBAC
-- Password for all users: 'password123' (in production, this should be properly hashed)

-- Admin user
INSERT INTO user (firstName, lastName, email, phone, password, roleId, isActive) VALUES
('Admin', 'User', 'admin@psyclinic.com', '+1-555-0001', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 1, TRUE)
ON DUPLICATE KEY UPDATE firstName=VALUES(firstName);

-- Psychologist users
INSERT INTO user (firstName, lastName, email, phone, password, roleId, licenseNumber, specialization, credentials, clinicName, clinicAddress, isActive) VALUES
('Dr. Sarah', 'Johnson', 'sarah.johnson@psyclinic.com', '+1-555-0101', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 2, 'PSY-12345', 'Clinical Psychology', 'PhD, Licensed Clinical Psychologist', 'Mind & Wellness Clinic', '123 Health St, New York, NY 10001', TRUE),
('Dr. Michael', 'Chen', 'michael.chen@psyclinic.com', '+1-555-0102', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 2, 'PSY-67890', 'Child Psychology', 'PsyD, Board Certified', 'Child Development Center', '456 Care Ave, Los Angeles, CA 90001', TRUE),
('Dr. Emily', 'Rodriguez', 'emily.rodriguez@psyclinic.com', '+1-555-0103', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 2, 'PSY-24680', 'Neuropsychology', 'PhD, ABPP-CN', 'Neuroscience Institute', '789 Brain Blvd, Chicago, IL 60601', TRUE)
ON DUPLICATE KEY UPDATE firstName=VALUES(firstName);

-- Get psychologist IDs for patient assignment
SET @psychologist1_id = (SELECT id FROM user WHERE email = 'sarah.johnson@psyclinic.com');
SET @psychologist2_id = (SELECT id FROM user WHERE email = 'michael.chen@psyclinic.com');
SET @psychologist3_id = (SELECT id FROM user WHERE email = 'emily.rodriguez@psyclinic.com');

-- Patient users
INSERT INTO user (firstName, lastName, email, phone, password, roleId, dateOfBirth, gender, address, emergencyContact, emergencyPhone, assignedPsychologistId, isActive) VALUES
('John', 'Smith', 'john.smith@email.com', '+1-555-1001', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '1985-03-15', 'male', '100 Main St, Apt 2B, New York, NY 10002', 'Jane Smith (spouse)', '+1-555-1002', @psychologist1_id, TRUE),
('Maria', 'Garcia', 'maria.garcia@email.com', '+1-555-1003', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '1992-07-22', 'female', '200 Oak Ave, Los Angeles, CA 90002', 'Carlos Garcia (father)', '+1-555-1004', @psychologist2_id, TRUE),
('David', 'Lee', 'david.lee@email.com', '+1-555-1005', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '1978-11-08', 'male', '300 Elm Dr, Chicago, IL 60602', 'Susan Lee (sister)', '+1-555-1006', @psychologist1_id, TRUE),
('Emma', 'Wilson', 'emma.wilson@email.com', '+1-555-1007', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '2010-05-30', 'female', '400 Pine Rd, Los Angeles, CA 90003', 'Robert Wilson (father)', '+1-555-1007', @psychologist2_id, TRUE),
('Robert', 'Brown', 'robert.brown@email.com', '+1-555-1008', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 3, '1965-09-12', 'male', '500 Maple Ln, Chicago, IL 60603', 'Mary Brown (wife)', '+1-555-1009', @psychologist3_id, TRUE)
ON DUPLICATE KEY UPDATE firstName=VALUES(firstName);

-- Receptionist user
INSERT INTO user (firstName, lastName, email, phone, password, roleId, isActive) VALUES
('Lisa', 'Martinez', 'lisa.martinez@psyclinic.com', '+1-555-0201', '$2b$10$abcdefghijklmnopqrstuvwxyz123456', 4, TRUE)
ON DUPLICATE KEY UPDATE firstName=VALUES(firstName);

-- ============================================================================
-- Verification Queries
-- ============================================================================

SELECT 'Roles created:' AS Status;
SELECT * FROM role;

SELECT 'Permissions created:' AS Status;
SELECT COUNT(*) as total_permissions FROM permission;

SELECT 'Role-Permission assignments:' AS Status;
SELECT r.name as role, COUNT(rp.id) as permission_count
FROM role r
LEFT JOIN rolePermission rp ON r.id = rp.roleId
GROUP BY r.id, r.name;

SELECT 'Users created:' AS Status;
SELECT u.id, u.firstName, u.lastName, u.email, r.name as role
FROM user u
JOIN role r ON u.roleId = r.id
ORDER BY r.id, u.id;
