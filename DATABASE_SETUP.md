# Assessment Assistant Backend - Database Setup

## Prerequisites

1. **MySQL Server**: Install MySQL 8.0 or later
2. **Node.js**: Version 16 or later
3. **npm**: Comes with Node.js

## Database Setup

### 1. Install MySQL (if not already installed)

#### macOS (using Homebrew)
```bash
brew install mysql
brew services start mysql
```

#### Ubuntu/Debian
```bash
sudo apt update
sudo apt install mysql-server
sudo systemctl start mysql
sudo systemctl enable mysql
```

#### Windows
Download and install from [MySQL Official Website](https://dev.mysql.com/downloads/installer/)

### 2. Create Database and Tables

1. **Connect to MySQL**:
   ```bash
   mysql -u root -p
   ```

2. **Run the schema script**:
   ```sql
   source /path/to/your/project/database/schema.sql
   ```

   Or copy and paste the content from `database/schema.sql` into your MySQL client.

### 3. Configure Environment Variables

1. **Copy the example environment file**:
   ```bash
   cp .env.example .env
   ```

2. **Update the `.env` file with your MySQL credentials**:
   ```env
   DB_HOST=localhost
   DB_PORT=3306
   DB_USER=root
   DB_PASSWORD=your_mysql_password
   DB_DATABASE=assess_assist_db
   PORT=3000
   NODE_ENV=development
   ```

### 4. Install Dependencies

```bash
npm install
```

### 5. Build and Start the Application

```bash
# Build the application
npm run build

# Start the application
npm start
```

The API will be available at `http://localhost:3000`

## Database Schema Overview

### Core Tables

1. **users**: Stores user information
   - `id` (Primary Key)
   - `firstName`, `lastName`, `email`, `phone`
   - `createdAt`, `updatedAt`

2. **assessments**: Stores assessment information
   - `id` (Primary Key)
   - `title`, `description`, `status`, `duration`, `totalMarks`
   - `createdBy` (Foreign Key to users)
   - `createdAt`, `updatedAt`

### Extended Tables

3. **questions**: Assessment questions
4. **question_options**: Multiple choice options
5. **user_assessments**: User assessment attempts
6. **user_answers**: User responses to questions

## API Endpoints

Once the application is running, you can access:

- **API Explorer**: `http://localhost:3000/explorer`
- **Health Check**: `http://localhost:3000/ping`
- **OpenAPI Spec**: `http://localhost:3000/openapi.json`

## Development Commands

```bash
# Build in watch mode
npm run build:watch

# Run tests
npm test

# Lint and format code
npm run lint:fix

# Generate OpenAPI specification
npm run openapi-spec
```

## Docker Support

The application includes Docker support:

```bash
# Build Docker image
npm run docker:build

# Run in Docker
npm run docker:run
```

## Troubleshooting

### Common Issues

1. **Connection refused**: Make sure MySQL is running
2. **Access denied**: Check your MySQL credentials in `.env`
3. **Database doesn't exist**: Run the schema.sql script first
4. **Port already in use**: Change the PORT in `.env` file

### Verify Database Connection

You can test the connection by starting the application and checking the logs for any database connection errors.

## Sample Data

The schema includes sample data:
- 3 sample users
- 3 sample assessments
- Sample questions and options

You can use these for testing the API endpoints.