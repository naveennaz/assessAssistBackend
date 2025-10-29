# Psychology Assessment Assistant - Backend API

A comprehensive LoopBack 4 backend application for psychologists to manage patient assessments, track treatment progress, and maintain detailed clinical notes.

## Overview

This application is designed specifically for psychology practices to:
- **Manage Psychologist Profiles**: Store credentials, specializations, and practice information
- **Track Patients**: Maintain patient records with medical history and demographics
- **Conduct Assessments**: Create and manage psychological evaluations and sessions
- **Document Progress**: Add detailed notes and observations for each assessment
- **Generate Summaries**: View comprehensive patient assessment histories

## Features

### Core Functionality

1. **Psychologist Management**
   - Profile management with credentials and specializations
   - Clinic information tracking
   - License number validation

2. **Patient Management**
   - Complete patient demographics
   - Medical history tracking
   - Emergency contact information
   - Assignment to primary psychologist

3. **Assessment System**
   - Multiple assessment types (Initial, Follow-up, Evaluations)
   - Status tracking (Scheduled, In-Progress, Completed, Cancelled)
   - Comprehensive data capture:
     - Chief complaint
     - Diagnosis
     - Treatment plans
     - Recommendations
     - Test scores (JSON format)
     - Session summaries

4. **Clinical Notes**
   - Categorized notes (Observation, Diagnosis, Treatment, Progress, General)
   - Confidentiality flags
   - Timestamps for all entries

### API Endpoints

#### Psychologists
- `GET /psychologists` - List all psychologists
- `POST /psychologists` - Create new psychologist
- `GET /psychologists/{id}` - Get psychologist details
- `PATCH /psychologists/{id}` - Update psychologist
- `DELETE /psychologists/{id}` - Delete psychologist

#### Patients
- `GET /patients` - List all patients
- `POST /patients` - Register new patient
- `GET /patients/{id}` - Get patient details
- `GET /patients/{id}/summary` - **Get comprehensive patient assessment summary**
- `PATCH /patients/{id}` - Update patient information
- `DELETE /patients/{id}` - Remove patient

#### Assessments
- `GET /assessments` - List all assessments
- `POST /assessments` - Create new assessment
- `GET /assessments/{id}` - Get assessment details
- `GET /assessments/{id}/full` - **Get complete assessment with psychologist, patient, and notes**
- `PATCH /assessments/{id}` - Update assessment
- `DELETE /assessments/{id}` - Remove assessment

#### Assessment Notes
- `GET /assessment-notes` - List all notes
- `POST /assessment-notes` - Add new note
- `GET /assessment-notes/{id}` - Get note details
- `PATCH /assessment-notes/{id}` - Update note
- `DELETE /assessment-notes/{id}` - Delete note

## Quick Start

### Prerequisites
- Node.js 20 or later
- MySQL 8.0 or later
- npm

### Installation

1. **Clone and Install Dependencies**
   ```bash
   cd assessAssistBckend
   npm install
   ```

2. **Configure Environment**
   ```bash
   cp .env.example .env
   # Edit .env with your MySQL credentials
   ```

3. **Setup Database**
   ```bash
   # Connect to MySQL as root
   mysql -u root -p
   
   # Run setup script
   source database/setup-user.sql
   
   # Load schema and sample data
   mysql -u assessAssist -p'assess123' assess_assist_db < database/schema.sql
   ```

4. **Build and Run**
   ```bash
   npm run build
   npm start
   ```

5. **Access the API**
   - API Explorer: http://localhost:3000/explorer
   - Health Check: http://localhost:3000/ping

## Database Schema

### Main Tables

1. **psychologists** - Psychologist profiles and credentials
2. **patients** - Patient demographics and medical information
3. **assessments** - Psychological evaluations and sessions
4. **assessment_notes** - Detailed clinical notes

### Sample Data

The schema includes sample data with:
- 3 psychologists with different specializations
- 5 patients with various demographics
- 5 assessments in different statuses
- 8 clinical notes across assessments

## Usage Examples

### 1. Create a New Patient

```bash
curl -X POST http://localhost:3000/patients \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Jane",
    "lastName": "Doe",
    "dateOfBirth": "1990-05-15",
    "gender": "female",
    "email": "jane.doe@email.com",
    "phone": "+1-555-0123",
    "psychologistId": 1
  }'
```

### 2. Create an Assessment

```bash
curl -X POST http://localhost:3000/assessments \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Initial Consultation",
    "assessmentType": "Initial Assessment",
    "status": "scheduled",
    "scheduledDate": "2025-11-01T10:00:00Z",
    "psychologistId": 1,
    "patientId": 1,
    "chiefComplaint": "Anxiety and depression"
  }'
```

### 3. Add Assessment Notes

```bash
curl -X POST http://localhost:3000/assessment-notes \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Initial Observations",
    "content": "Patient appeared anxious but cooperative...",
    "noteType": "observation",
    "assessmentId": 1
  }'
```

### 4. Get Patient Summary

```bash
curl http://localhost:3000/patients/1/summary
```

This returns:
- Patient information
- Total number of assessments
- Completed assessments count
- List of all assessments with summaries

### 5. Get Complete Assessment

```bash
curl http://localhost:3000/assessments/1/full
```

Returns assessment with:
- Psychologist information
- Patient details
- All clinical notes
- Complete assessment data

## Data Models

### Psychologist
- Basic Information: Name, email, phone
- Professional: License number, credentials, specialization
- Practice: Clinic name and address
- Status: Active/inactive flag

### Patient
- Demographics: Name, DOB, gender
- Contact: Email, phone, address
- Emergency: Contact name and phone
- Clinical: Medical history, general notes
- Assignment: Primary psychologist

### Assessment
- Session Info: Title, type, scheduled/completed dates
- Clinical Data: Chief complaint, diagnosis, treatment plan
- Outcomes: Recommendations, test scores, summary
- Status: Scheduled, in-progress, completed, cancelled
- Relationships: Linked psychologist and patient

### Assessment Note
- Content: Title and detailed content
- Classification: Note type (observation, diagnosis, treatment, progress, general)
- Privacy: Confidential flag
- Link: Associated assessment

## Development

### Build
```bash
npm run build
```

### Watch Mode
```bash
npm run build:watch
```

### Tests
```bash
npm test
```

### Linting
```bash
npm run lint:fix
```

## API Documentation

Once the application is running, visit:
- **Interactive API Explorer**: http://localhost:3000/explorer
- **OpenAPI Specification**: http://localhost:3000/openapi.json

## Security Considerations

- All sensitive patient data should be encrypted at rest
- Implement authentication and authorization before production
- Use HTTPS in production environments
- Regularly backup the database
- Follow HIPAA compliance guidelines for patient data
- Implement audit logging for all data access

## Future Enhancements

- [ ] User authentication and role-based access control
- [ ] Appointment scheduling system
- [ ] Report generation (PDF)
- [ ] Email notifications
- [ ] File upload for test results
- [ ] Multi-factor authentication
- [ ] Audit trail for all changes
- [ ] Data encryption at rest

## License

Proprietary - For use by authorized psychology practices only.

## Support

For technical support or questions, contact your system administrator.
