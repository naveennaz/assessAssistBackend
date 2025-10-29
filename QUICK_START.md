# Quick Start Guide - Psychology Assessment Application

## ✅ Your Application is Ready!

The Psychology Assessment Assistant backend is now fully configured and running.

### 🌐 Access Points

- **API Explorer**: http://127.0.0.1:3000/explorer
- **Health Check**: http://127.0.0.1:3000/ping
- **OpenAPI Spec**: http://127.0.0.1:3000/openapi.json

## 📋 What You Can Do Now

### 1. Explore the API
Open http://127.0.0.1:3000/explorer in your browser to see all available endpoints.

### 2. View Sample Data
The database already includes:
- ✅ 3 Psychologists
- ✅ 5 Patients  
- ✅ 5 Assessments (with various statuses)
- ✅ 8 Clinical Notes

### 3. Test the Endpoints

#### Get All Psychologists
```bash
curl http://localhost:3000/psychologists
```

#### Get Patient Summary
```bash
curl http://localhost:3000/patients/1/summary
```

This returns:
- Patient demographic information
- Total and completed assessments count
- List of all assessments with diagnoses and summaries

#### Get Complete Assessment
```bash
curl http://localhost:3000/assessments/1/full
```

Returns the full assessment including:
- Psychologist details
- Patient information
- All clinical notes
- Diagnosis, treatment plan, and recommendations

### 4. Create New Records

#### Create a New Psychologist
```bash
curl -X POST http://localhost:3000/psychologists \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Dr. Anna",
    "lastName": "Williams",
    "email": "anna.williams@clinic.com",
    "phone": "+1-555-0200",
    "licenseNumber": "PSY-99999",
    "specialization": "Family Therapy",
    "credentials": "PhD, LMFT"
  }'
```

#### Create a New Patient
```bash
curl -X POST http://localhost:3000/patients \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Alice",
    "lastName": "Johnson",
    "dateOfBirth": "1995-08-20",
    "gender": "female",
    "email": "alice.j@email.com",
    "phone": "+1-555-2001",
    "psychologistId": 1
  }'
```

#### Schedule a New Assessment
```bash
curl -X POST http://localhost:3000/assessments \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Initial Consultation",
    "assessmentType": "Initial Assessment",
    "status": "scheduled",
    "scheduledDate": "2025-11-05T14:00:00Z",
    "psychologistId": 1,
    "patientId": 1,
    "chiefComplaint": "Seeking help with work-related stress"
  }'
```

#### Add Clinical Notes
```bash
curl -X POST http://localhost:3000/assessment-notes \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Session Notes",
    "content": "Patient presented with symptoms of...",
    "noteType": "observation",
    "assessmentId": 1
  }'
```

## 🗂️ Database Information

- **Database**: assess_assist_db
- **User**: assessAssist
- **Tables**: psychologists, patients, assessments, assessment_notes

### Access Database
```bash
mysql -u assessAssist -p'assess123' assess_assist_db
```

### Useful Queries

#### View all patients with their psychologist
```sql
SELECT 
    CONCAT(p.firstName, ' ', p.lastName) as patient,
    CONCAT(psy.firstName, ' ', psy.lastName) as psychologist,
    p.email,
    p.phone
FROM patients p
JOIN psychologists psy ON p.psychologistId = psy.id
WHERE p.isActive = TRUE;
```

#### View upcoming assessments
```sql
SELECT 
    a.scheduledDate,
    CONCAT(p.firstName, ' ', p.lastName) as patient,
    CONCAT(psy.firstName, ' ', psy.lastName) as psychologist,
    a.title,
    a.status
FROM assessments a
JOIN patients p ON a.patientId = p.id
JOIN psychologists psy ON a.psychologistId = psy.id
WHERE a.status = 'scheduled'
ORDER BY a.scheduledDate;
```

## 🔧 Development Commands

### Start Application
```bash
npm start
```

### Build
```bash
npm run build
```

### Watch Mode (for development)
```bash
npm run build:watch
# In another terminal:
npm start
```

### Run Tests
```bash
npm test
```

## 📚 Documentation

- **Full Documentation**: See `README_PSYCHOLOGY.md`
- **Database Setup**: See `DATABASE_SETUP.md`
- **Schema Details**: See `database/schema.sql`

## 🎯 Key Features

1. **Psychologist Management** - Track credentials, specializations, and practice info
2. **Patient Records** - Complete demographics and medical history
3. **Assessment Tracking** - Full lifecycle from scheduling to completion
4. **Clinical Notes** - Detailed observations and progress tracking
5. **Summary Reports** - Patient assessment history at a glance

## 🔐 Next Steps for Production

- [ ] Implement authentication (JWT, OAuth)
- [ ] Add role-based access control
- [ ] Enable HTTPS
- [ ] Set up data encryption
- [ ] Configure automated backups
- [ ] Add audit logging
- [ ] Implement HIPAA compliance features

## 📞 Need Help?

- Check the API Explorer for endpoint documentation
- Review the schema file for data structure
- See sample data for examples
- Refer to README_PSYCHOLOGY.md for detailed information

---

**Your Psychology Assessment Assistant is ready to use! 🚀**

Visit http://127.0.0.1:3000/explorer to get started.
