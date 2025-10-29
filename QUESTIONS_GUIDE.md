# Assessment Questions & Responses System

## Overview

The psychology assessment system now supports various question types with patient responses, allowing psychologists to create comprehensive assessments with structured questions and track patient answers.

## Question Types Supported

### 1. **Single Select** (`single_select`)
Patient can choose ONE option from a list.

**Example:**
```json
{
  "questionText": "How often have you felt anxious?",
  "questionType": "single_select",
  "options": ["Not at all", "Several days", "More than half the days", "Nearly every day"],
  "category": "Anxiety",
  "orderIndex": 1,
  "isRequired": true,
  "assessmentId": 1
}
```

**Response:**
```json
{
  "questionId": 1,
  "assessmentId": 1,
  "selectedOption": "More than half the days"
}
```

### 2. **Multiple Choice** (`multiple_choice`)
Same as single select - one choice from options.

### 3. **Multi-Select** (`multi_select`)
Patient can choose MULTIPLE options from a list.

**Example:**
```json
{
  "questionText": "Which symptoms have you experienced? (Select all)",
  "questionType": "multi_select",
  "options": ["Racing thoughts", "Difficulty sleeping", "Rapid heartbeat", "Sweating"],
  "category": "Anxiety",
  "orderIndex": 2,
  "assessmentId": 1
}
```

**Response:**
```json
{
  "questionId": 2,
  "assessmentId": 1,
  "selectedOptions": ["Racing thoughts", "Difficulty sleeping", "Rapid heartbeat"]
}
```

### 4. **Rating Scale** (`rating_scale`)
Patient rates on a numeric scale (e.g., 1-10).

**Example:**
```json
{
  "questionText": "Rate your anxiety level:",
  "questionType": "rating_scale",
  "minRating": 1,
  "maxRating": 10,
  "category": "Anxiety",
  "orderIndex": 3,
  "assessmentId": 1
}
```

**Response:**
```json
{
  "questionId": 3,
  "assessmentId": 1,
  "ratingValue": 7
}
```

### 5. **Descriptive** (`descriptive`)
Patient provides free-text answer.

**Example:**
```json
{
  "questionText": "Describe situations that trigger your anxiety:",
  "questionType": "descriptive",
  "category": "Anxiety",
  "orderIndex": 4,
  "assessmentId": 1
}
```

**Response:**
```json
{
  "questionId": 4,
  "assessmentId": 1,
  "textResponse": "Work deadlines and social gatherings make me anxious..."
}
```

### 6. **Yes/No** (`yes_no`)
Simple binary choice.

**Example:**
```json
{
  "questionText": "Are you taking medication?",
  "questionType": "yes_no",
  "options": ["Yes", "No"],
  "category": "Medical History",
  "orderIndex": 5,
  "assessmentId": 1
}
```

**Response:**
```json
{
  "questionId": 5,
  "assessmentId": 1,
  "selectedOption": "No"
}
```

## API Endpoints

### Questions

#### Create a Question
```bash
POST /questions
Content-Type: application/json

{
  "questionText": "How would you rate your mood?",
  "questionType": "rating_scale",
  "minRating": 1,
  "maxRating": 10,
  "category": "Depression",
  "orderIndex": 1,
  "isRequired": true,
  "assessmentId": 1
}
```

#### Get All Questions
```bash
GET /questions
GET /questions?filter[where][assessmentId]=1
GET /questions?filter[order]=orderIndex%20ASC
```

#### Get Questions for an Assessment
```bash
GET /questions?filter={"where":{"assessmentId":1},"order":"orderIndex ASC"}
```

#### Update a Question
```bash
PATCH /questions/{id}
Content-Type: application/json

{
  "questionText": "Updated question text"
}
```

#### Delete a Question
```bash
DELETE /questions/{id}
```

### Responses

#### Submit a Single Response
```bash
POST /responses
Content-Type: application/json

{
  "questionId": 1,
  "assessmentId": 1,
  "selectedOption": "Several days"
}
```

#### Submit Multiple Responses (Bulk)
```bash
POST /responses/bulk
Content-Type: application/json

[
  {
    "questionId": 1,
    "assessmentId": 1,
    "selectedOption": "More than half the days"
  },
  {
    "questionId": 2,
    "assessmentId": 1,
    "ratingValue": 7
  },
  {
    "questionId": 3,
    "assessmentId": 1,
    "selectedOptions": ["Racing thoughts", "Difficulty sleeping"]
  }
]
```

#### Get All Responses for an Assessment
```bash
GET /responses?filter={"where":{"assessmentId":1},"include":["question"]}
```

#### Get Response Details
```bash
GET /responses/{id}?filter={"include":["question","assessment"]}
```

## Workflow Example

### 1. Create an Assessment
```bash
POST /assessments
{
  "title": "Anxiety Screening",
  "assessmentType": "Initial Assessment",
  "status": "scheduled",
  "scheduledDate": "2025-11-05T10:00:00Z",
  "psychologistId": 1,
  "patientId": 1
}
# Returns: { "id": 10, ... }
```

### 2. Add Questions to the Assessment
```bash
POST /questions
{
  "questionText": "How often do you feel anxious?",
  "questionType": "single_select",
  "options": ["Never", "Sometimes", "Often", "Always"],
  "category": "Anxiety",
  "orderIndex": 1,
  "isRequired": true,
  "assessmentId": 10
}

POST /questions
{
  "questionText": "Rate your anxiety level:",
  "questionType": "rating_scale",
  "minRating": 1,
  "maxRating": 10,
  "category": "Anxiety",
  "orderIndex": 2,
  "assessmentId": 10
}
```

### 3. Patient Completes Assessment (Submit Responses)
```bash
POST /responses/bulk
[
  {
    "questionId": 25,
    "assessmentId": 10,
    "selectedOption": "Often"
  },
  {
    "questionId": 26,
    "assessmentId": 10,
    "ratingValue": 8
  }
]
```

### 4. View Assessment with Questions and Responses
```bash
# Get all questions
GET /questions?filter={"where":{"assessmentId":10},"order":"orderIndex ASC"}

# Get all responses
GET /responses?filter={"where":{"assessmentId":10},"include":["question"]}
```

## Database Schema

### questions Table
- `id` - Unique identifier
- `questionText` - The question content
- `questionType` - Type: single_select, multi_select, descriptive, rating_scale, yes_no
- `options` - JSON array of options (for select types)
- `minRating` / `maxRating` - For rating scale questions
- `category` - Question category (Anxiety, Depression, etc.)
- `orderIndex` - Display order
- `isRequired` - Whether answer is mandatory
- `assessmentId` - Links to assessment

### responses Table
- `id` - Unique identifier
- `textResponse` - For descriptive answers
- `selectedOption` - For single select/yes_no
- `selectedOptions` - JSON array for multi-select
- `ratingValue` - For rating scale
- `questionId` - Links to question
- `assessmentId` - Links to assessment

## Sample Data Included

The database includes sample questions and responses for:
1. **Anxiety Assessment** - Various question types about anxiety symptoms
2. **Depression Screening** - Mood and depression-related questions
3. **ADHD Assessment** - Child behavioral questions

## Tips

1. **Use orderIndex** to control question sequence
2. **Use category** to group related questions
3. **Mark critical questions as required**
4. **Use bulk endpoint** to submit all responses at once
5. **Include relations** in queries to get complete data

## Complete Example: Full Assessment Flow

```bash
# 1. Get assessment questions
curl "http://localhost:3000/questions?filter={\"where\":{\"assessmentId\":1},\"order\":\"orderIndex ASC\"}"

# 2. Patient submits all responses
curl -X POST http://localhost:3000/responses/bulk \
  -H "Content-Type: application/json" \
  -d '[
    {"questionId": 1, "assessmentId": 1, "selectedOption": "Often"},
    {"questionId": 2, "assessmentId": 1, "ratingValue": 8},
    {"questionId": 3, "assessmentId": 1, "selectedOptions": ["Racing thoughts", "Difficulty sleeping"]},
    {"questionId": 4, "assessmentId": 1, "textResponse": "Work stress triggers anxiety"}
  ]'

# 3. Psychologist views results
curl "http://localhost:3000/responses?filter={\"where\":{\"assessmentId\":1},\"include\":[\"question\"]}"

# 4. Update assessment status
curl -X PATCH http://localhost:3000/assessments/1 \
  -H "Content-Type: application/json" \
  -d '{"status": "completed", "completedDate": "2025-10-29T15:00:00Z"}'
```

Visit http://localhost:3000/explorer to try these endpoints interactively!
