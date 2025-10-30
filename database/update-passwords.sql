-- Update user passwords with bcrypt hashed version of 'password123'
-- Bcrypt hash for 'password123' (cost factor 10)
-- You can generate this by running: node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('password123', 10).then(console.log)"

UPDATE user SET password = '$2b$10$YourHashedPasswordHere' WHERE password LIKE '$2b$10$abcdefghijklmnopqrstuvwxyz123456';

-- For testing purposes, we'll use a simple approach
-- In production, you should properly hash passwords before inserting

SELECT 'User passwords need to be properly hashed. Please use the password hasher service when creating users.' AS Note;
SELECT id, email, firstName, lastName FROM user;
