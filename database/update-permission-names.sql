-- ============================================================================
-- Update Permission Names to Action_Resource Format (e.g., READ_USERS)
-- ============================================================================

USE assess_assist_db;

-- Clear existing permissions and role-permission assignments
DELETE FROM rolePermission;
DELETE FROM permission;

-- Insert Permissions with new naming convention: ACTION_RESOURCE
INSERT INTO permission (name, resource, action, description) VALUES
-- User permissions
('ALL_USERS', 'users', 'all', 'Full access to user management'),
('READ_USERS', 'users', 'read', 'Can view user information'),
('CREATE_USERS', 'users', 'create', 'Can create new users'),
('UPDATE_USERS', 'users', 'update', 'Can update user information'),
('DELETE_USERS', 'users', 'delete', 'Can delete users'),

-- Role permissions
('ALL_ROLES', 'roles', 'all', 'Full access to role management'),
('READ_ROLES', 'roles', 'read', 'Can view roles'),
('CREATE_ROLES', 'roles', 'create', 'Can create new roles'),
('UPDATE_ROLES', 'roles', 'update', 'Can update roles'),
('DELETE_ROLES', 'roles', 'delete', 'Can delete roles'),

-- Permission permissions
('ALL_PERMISSIONS', 'permissions', 'all', 'Full access to permission management'),
('READ_PERMISSIONS', 'permissions', 'read', 'Can view permissions'),

-- Assessment permissions
('ALL_ASSESSMENTS', 'assessments', 'all', 'Full access to assessment management'),
('READ_ASSESSMENTS', 'assessments', 'read', 'Can view assessments'),
('CREATE_ASSESSMENTS', 'assessments', 'create', 'Can create new assessments'),
('UPDATE_ASSESSMENTS', 'assessments', 'update', 'Can update assessments'),
('DELETE_ASSESSMENTS', 'assessments', 'delete', 'Can delete assessments'),

-- Patient permissions
('ALL_PATIENTS', 'patients', 'all', 'Full access to patient management'),
('READ_PATIENTS', 'patients', 'read', 'Can view patient information'),
('CREATE_PATIENTS', 'patients', 'create', 'Can create new patient records'),
('UPDATE_PATIENTS', 'patients', 'update', 'Can update patient information'),
('DELETE_PATIENTS', 'patients', 'delete', 'Can delete patient records'),

-- Question permissions
('ALL_QUESTIONS', 'questions', 'all', 'Full access to question management'),
('READ_QUESTIONS', 'questions', 'read', 'Can view questions'),
('CREATE_QUESTIONS', 'questions', 'create', 'Can create questions'),
('UPDATE_QUESTIONS', 'questions', 'update', 'Can update questions'),
('DELETE_QUESTIONS', 'questions', 'delete', 'Can delete questions'),

-- Response permissions
('ALL_RESPONSES', 'responses', 'all', 'Full access to response management'),
('READ_RESPONSES', 'responses', 'read', 'Can view responses'),
('CREATE_RESPONSES', 'responses', 'create', 'Can submit responses'),
('UPDATE_RESPONSES', 'responses', 'update', 'Can update responses'),
('DELETE_RESPONSES', 'responses', 'delete', 'Can delete responses');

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
-- Verification
-- ============================================================================

SELECT 'Updated Permissions:' AS Status;
SELECT id, name, resource, action, description FROM permission ORDER BY resource, action;

SELECT 'Role-Permission assignments:' AS Status;
SELECT r.name as role, COUNT(rp.id) as permission_count
FROM role r
LEFT JOIN rolePermission rp ON r.id = rp.roleId
GROUP BY r.id, r.name;

SELECT 'Admin permissions:' AS Status;
SELECT p.name, p.resource, p.action
FROM permission p
JOIN rolePermission rp ON p.id = rp.permissionId
WHERE rp.roleId = 1
ORDER BY p.resource, p.action;

SELECT 'Psychologist permissions:' AS Status;
SELECT p.name, p.resource, p.action
FROM permission p
JOIN rolePermission rp ON p.id = rp.permissionId
WHERE rp.roleId = 2
ORDER BY p.resource, p.action;

SELECT 'Patient permissions:' AS Status;
SELECT p.name, p.resource, p.action
FROM permission p
JOIN rolePermission rp ON p.id = rp.permissionId
WHERE rp.roleId = 3
ORDER BY p.resource, p.action;

SELECT 'Receptionist permissions:' AS Status;
SELECT p.name, p.resource, p.action
FROM permission p
JOIN rolePermission rp ON p.id = rp.permissionId
WHERE rp.roleId = 4
ORDER BY p.resource, p.action;
