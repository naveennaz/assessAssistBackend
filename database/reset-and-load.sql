-- Drop existing tables in reverse order of dependencies
DROP TABLE IF EXISTS user_answers;
DROP TABLE IF EXISTS user_assessments;
DROP TABLE IF EXISTS question_options;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS assessment_notes;
DROP TABLE IF EXISTS assessments;
DROP TABLE IF EXISTS patients;
DROP TABLE IF EXISTS psychologists;
DROP TABLE IF EXISTS users;

-- Now run the new schema
SOURCE /Users/naveennazemutheen/Projects/assessAssist/assessAssistBckend/database/schema.sql;
