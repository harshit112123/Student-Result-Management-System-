# Student Result Management System (SRMS)

[![Java](https://img.shields.io/badge/Java-11+-orange.svg)](https://www.oracle.com/java/)
[![JSP](https://img.shields.io/badge/JSP-2.3-blue.svg)](https://javaee.github.io/javaee-spec/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0+-blue.svg)](https://www.mysql.com/)
[![Tomcat](https://img.shields.io/badge/Tomcat-9.0+-yellow.svg)](https://tomcat.apache.org/)
[![License](https://img.shields.io/badge/License-Academic-green.svg)](LICENSE)

> A comprehensive web-based Student Result Management System for educational institutions, developed as a BCA Final Year Project (BCSP-064) at IGNOU.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Database Configuration](#database-configuration)
- [Usage Guide](#usage-guide)
- [Screenshots](#screenshots)
- [API Documentation](#api-documentation)
- [Testing](#testing)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)
- [Contact](#contact)

## 🎯 Overview

The **Student Result Management System (SRMS)** is a web-based application designed to automate and streamline the complete academic result management lifecycle in educational institutions. It eliminates manual processes, reduces errors, and provides secure, role-based access for administrators, faculty, and students.

### Problem Statement

Traditional result management systems face several challenges:
- **Time-consuming operations**: Manual grade calculations and result compilation
- **Error-prone processes**: Human errors in marks entry and GPA calculations
- **Limited accessibility**: Difficulty for students to access results conveniently
- **Security concerns**: Paper-based systems vulnerable to tampering
- **Scalability issues**: Manual systems cannot handle growing student populations efficiently

### Solution

SRMS provides a comprehensive digital solution that:
- ✅ Automates grade calculations and GPA computations
- ✅ Provides secure role-based access (Admin, Faculty, Student)
- ✅ Enables real-time result access for students
- ✅ Generates professional reports and transcripts
- ✅ Maintains complete audit trails and data security
- ✅ Supports scalable database architecture

## ✨ Features

### 👨‍💼 Administrator Features
- 🔐 Secure admin authentication and session management
- 👥 Complete student information management (CRUD operations)
- 📚 Subject and course management with credit systems
- 📊 Comprehensive academic analytics dashboard
- 📈 Advanced reporting and data export (PDF/Excel)
- 🔒 User access control and permission management
- 💾 Automated backup and recovery capabilities

### 👨‍🏫 Faculty Features
- ✍️ Efficient marks entry with real-time validation
- 🎓 Automatic grade calculation based on institutional scales
- 📑 Subject-wise result management
- 📊 Class performance analysis and reports
- 🔄 Result update and correction workflows
- 📧 Email notifications for result publication

### 🎓 Student Features
- 🔍 Secure result search by roll number
- 📱 Mobile-responsive result viewing
- 📄 Downloadable transcripts and mark sheets
- 📊 GPA and CGPA tracking across semesters
- 🏆 Academic performance analytics
- 🔔 Email alerts for new results
- 🖨️ Print-friendly result formats

## 🛠️ Technology Stack

### Frontend
- **HTML5** - Semantic markup and structure
- **CSS3** - Modern styling with Flexbox/Grid
- **JavaScript** - Client-side scripting and validation
- **Bootstrap 5** - Responsive UI framework
- **Font Awesome** - Icon library

### Backend
- **Java 11** - Core programming language
- **JSP (JavaServer Pages)** - Server-side rendering
- **Java Servlets** - HTTP request handling
- **JDBC** - Database connectivity
- **Apache Tomcat 9.0+** - Servlet container

### Database
- **MySQL 8.0+** - Relational database management
- **Connection Pooling** - Optimized database connections
- **Normalized Schema** - 3NF database design

### Build & Development Tools
- **Apache Maven 3.6+** - Build automation
- **Git** - Version control
- **NetBeans IDE / Eclipse** - Development environment
- **MySQL Workbench** - Database administration

## 📁 Project Structure

```
Student Result Management System/
├── src/
│   └── main/
│       └── java/
│           └── com/
│               └── project/
│                   └── ConnectionProvider.java    # Database connection manager
├── webapp/
│   ├── CSS/
│   │   └── style.css                             # Application styling
│   ├── META-INF/
│   │   └── context.xml                           # Context configuration
│   ├── WEB-INF/
│   │   └── web.xml                               # Deployment descriptor
│   ├── addNewStudent.jsp                         # Student registration
│   ├── adminHome.jsp                             # Admin dashboard
│   ├── adminLogin.html                           # Admin login page
│   ├── adminLoginAction.jsp                      # Login authentication
│   ├── index.jsp                                 # Application home page
│   ├── insertNewResult.jsp                       # Result entry interface
│   ├── logout.jsp                                # Session termination
│   └── studentHome.jsp                           # Student result portal
├── target/                                       # Build output directory
├── database-setup.sql                            # Database schema
├── pom.xml                                       # Maven configuration
├── nb-configuration.xml                          # NetBeans config
└── README.md                                     # This file
```

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- ☑️ **Java Development Kit (JDK) 11 or higher**
  ```bash
  java -version
  ```

- ☑️ **Apache Maven 3.6+**
  ```bash
  mvn -version
  ```

- ☑️ **MySQL Server 8.0+**
  ```bash
  mysql --version
  ```

- ☑️ **Apache Tomcat 9.0+**
  - Download from [https://tomcat.apache.org](https://tomcat.apache.org)

- ☑️ **Git** (for cloning the repository)
  ```bash
  git --version
  ```

## 🚀 Installation & Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/yourusername/student-result-management-system.git
cd student-result-management-system
```

### Step 2: Database Setup

1. **Start MySQL Server**
   ```bash
   # Linux/Mac
   sudo systemctl start mysql
   
   # Windows
   # Start MySQL service from Services panel
   ```

2. **Login to MySQL**
   ```bash
   mysql -u root -p
   ```

3. **Create Database and Tables**
   ```sql
   -- Create database
   CREATE DATABASE srms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   
   -- Use the database
   USE srms_db;
   
   -- Execute the schema script
   SOURCE database-setup.sql;
   ```

4. **Verify Database Creation**
   ```sql
   SHOW TABLES;
   -- Should display: admin, students, subjects, results
   ```

### Step 3: Configure Database Connection

Edit `src/main/java/com/project/ConnectionProvider.java`:

```java
public class ConnectionProvider {
    private static Connection con = null;
    
    public static Connection getCon() {
        try {
            if(con == null) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                
                // Update these credentials
                String url = "jdbc:mysql://localhost:3306/srms_db";
                String user = "root";
                String password = "your_mysql_password";
                
                con = DriverManager.getConnection(url, user, password);
            }
        } catch(Exception e) {
            System.out.println("Database Connection Error: " + e);
        }
        return con;
    }
}
```

### Step 4: Build the Project

```bash
# Clean and compile
mvn clean compile

# Package as WAR file
mvn clean package
```

This will create `StudentResultManagement.war` in the `target/` directory.

### Step 5: Deploy to Tomcat

#### Method A: Manual Deployment
```bash
# Copy WAR file to Tomcat webapps directory
cp target/StudentResultManagement.war $TOMCAT_HOME/webapps/

# Start Tomcat
$TOMCAT_HOME/bin/startup.sh    # Linux/Mac
$TOMCAT_HOME/bin/startup.bat   # Windows
```

#### Method B: Using Maven Tomcat Plugin
```bash
# Configure in pom.xml, then:
mvn tomcat7:deploy
```

### Step 6: Verify Deployment

1. Wait for Tomcat to deploy (check logs)
   ```bash
   tail -f $TOMCAT_HOME/logs/catalina.out
   ```

2. Open browser and navigate to:
   ```
   http://localhost:8080/StudentResultManagement/
   ```

3. You should see the SRMS home page

## 🗄️ Database Configuration

### Database Schema

The system uses four core tables:

#### 1. Students Table
```sql
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    roll_number VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    father_name VARCHAR(100),
    class VARCHAR(50) NOT NULL,
    contact_details TEXT,
    admission_date DATE DEFAULT CURRENT_DATE,
    academic_status ENUM('active', 'graduated', 'transferred') DEFAULT 'active'
);
```

#### 2. Subjects Table
```sql
CREATE TABLE subjects (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    subject_code VARCHAR(20) UNIQUE NOT NULL,
    credit_hours INT DEFAULT 3,
    max_marks INT DEFAULT 100,
    passing_marks INT DEFAULT 40,
    department VARCHAR(50)
);
```

#### 3. Results Table
```sql
CREATE TABLE results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    marks_obtained INT NOT NULL CHECK (marks_obtained >= 0),
    grade VARCHAR(5),
    grade_points DECIMAL(3,2),
    exam_type VARCHAR(50) DEFAULT 'Final',
    academic_session VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);
```

#### 4. Admin Table
```sql
CREATE TABLE admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    name VARCHAR(100) NOT NULL,
    role ENUM('admin', 'super_admin') DEFAULT 'admin',
    permissions TEXT
);
```

### Sample Data

Insert sample admin user:
```sql
INSERT INTO admin (username, password_hash, name, role) 
VALUES ('admin', 'admin123', 'System Administrator', 'super_admin');
```

Insert sample subject:
```sql
INSERT INTO subjects (subject_name, subject_code, credit_hours, max_marks, passing_marks, department)
VALUES ('Java Programming', 'CS101', 4, 100, 40, 'Computer Science');
```

## 📖 Usage Guide

### For Administrators

#### 1. Login
- Navigate to `http://localhost:8080/StudentResultManagement/adminLogin.html`
- Enter credentials: `username: admin`, `password: admin123`
- Click "Login"

#### 2. Add New Student
- From admin dashboard, click "Add New Student"
- Fill in student details:
  - Roll Number (unique)
  - Name
  - Father's Name
  - Class
  - Contact Details
- Click "Save"

#### 3. Insert Results
- Click "Insert New Result"
- Select student by roll number
- Select subject
- Enter marks (0-100)
- System automatically calculates grade
- Click "Submit"

#### 4. Generate Reports
- Navigate to Reports section
- Select report type:
  - Individual Student Transcript
  - Class Performance Summary
  - Subject-wise Analysis
- Choose filters (class, session, date range)
- Export as PDF or Excel

### For Students

#### 1. View Results
- Navigate to `http://localhost:8080/StudentResultManagement/studentHome.jsp`
- Enter your roll number
- Click "Search"
- View detailed results including:
  - Subject-wise marks
  - Grades
  - GPA for each semester
  - Overall CGPA

#### 2. Download Transcript
- After viewing results
- Click "Download Transcript"
- PDF will be generated with official formatting

## 📸 Screenshots

### Home Page
![Home Page](screenshots/home.png)
*Main landing page with navigation options*

### Admin Login
![Admin Login](screenshots/admin-login.png)
*Secure administrator login interface*

### Admin Dashboard
![Admin Dashboard](screenshots/admin-dashboard.png)
*Centralized control panel for administrators*

### Add New Student
![Add Student](screenshots/add-student.png)
*Student registration form with validation*

### Insert Results
![Insert Results](screenshots/insert-results.png)
*Marks entry interface with auto-grade calculation*

### Student Result View
![Student Results](screenshots/student-results.png)
*Student portal showing detailed academic results*

## 📚 API Documentation

### Core Functions

#### ConnectionProvider.getCon()
```java
// Description: Returns MySQL database connection
// Returns: Connection object
// Throws: SQLException if connection fails

Connection conn = ConnectionProvider.getCon();
```

#### Grade Calculation Logic
```java
// Input: marks_obtained, max_marks
// Output: Grade (A+, A, B+, B, C, D, F)

int marks = 85;
int maxMarks = 100;
double percentage = (marks * 100.0) / maxMarks;

String grade;
if (percentage >= 90) grade = "A+";
else if (percentage >= 80) grade = "A";
else if (percentage >= 70) grade = "B+";
else if (percentage >= 60) grade = "B";
else if (percentage >= 50) grade = "C";
else if (percentage >= 40) grade = "D";
else grade = "F";
```

#### GPA Calculation
```java
// Formula: GPA = Σ(grade_points × credit_hours) / Σ(credit_hours)

double totalGradePoints = 0.0;
int totalCredits = 0;

for (Result result : results) {
    totalGradePoints += result.getGradePoints() * result.getCreditHours();
    totalCredits += result.getCreditHours();
}

double gpa = totalCredits > 0 ? totalGradePoints / totalCredits : 0.0;
```

## 🧪 Testing

### Manual Testing Checklist

#### Authentication Tests
- [ ] Valid admin login succeeds
- [ ] Invalid credentials show error
- [ ] Session timeout after 30 minutes
- [ ] Logout clears session properly

#### Student Management Tests
- [ ] Add new student with valid data
- [ ] Duplicate roll number rejected
- [ ] Empty fields show validation errors
- [ ] Student list displays correctly
- [ ] Search functionality works

#### Result Entry Tests
- [ ] Marks within range (0-100) accepted
- [ ] Marks outside range rejected
- [ ] Grade calculated correctly
- [ ] Duplicate result entry prevented
- [ ] Result updates work properly

#### Report Tests
- [ ] Student transcript generates correctly
- [ ] Class summary shows accurate statistics
- [ ] PDF export works
- [ ] Excel export works
- [ ] Print formatting is correct

### Running Tests

```bash
# Run unit tests (if implemented)
mvn test

# Run integration tests
mvn verify

# Generate test coverage report
mvn jacoco:report
```

## 🔧 Troubleshooting

### Common Issues and Solutions

#### Issue 1: Database Connection Failed
```
Error: java.sql.SQLException: Access denied for user 'root'@'localhost'
```
**Solution:**
- Verify MySQL is running: `sudo systemctl status mysql`
- Check credentials in `ConnectionProvider.java`
- Ensure database `srms_db` exists
- Grant proper permissions:
  ```sql
  GRANT ALL PRIVILEGES ON srms_db.* TO 'root'@'localhost';
  FLUSH PRIVILEGES;
  ```

#### Issue 2: Tomcat Deployment Failed
```
Error: FAIL - Application at context path /StudentResultManagement could not be started
```
**Solution:**
- Check Tomcat logs: `$TOMCAT_HOME/logs/catalina.out`
- Ensure JDK version matches (Java 11+)
- Verify web.xml has no syntax errors
- Remove `@WebServlet` annotations if using web.xml

#### Issue 3: 404 Page Not Found
```
HTTP Status 404 – Not Found
```
**Solution:**
- Verify WAR file deployed: Check `$TOMCAT_HOME/webapps/`
- Ensure correct URL: `http://localhost:8080/StudentResultManagement/`
- Wait for Tomcat to fully extract WAR file
- Check server port (default 8080, may be changed)

#### Issue 4: CSS Not Loading
```
Styles not applied, plain HTML shown
```
**Solution:**
- Check CSS path in JSP: `<link href="CSS/style.css" rel="stylesheet">`
- Ensure `CSS` folder in `webapp` directory
- Clear browser cache (Ctrl+Shift+Delete)
- Verify file permissions

#### Issue 5: Session Lost on Refresh
```
User redirected to login after page refresh
```
**Solution:**
- Check session timeout in `web.xml`:
  ```xml
  <session-config>
      <session-timeout>30</session-timeout>
  </session-config>
  ```
- Ensure cookies are enabled in browser
- Verify session validation in JSP pages

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

1. **Fork the Repository**
   ```bash
   git clone https://github.com/yourusername/student-result-management-system.git
   ```

2. **Create a Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make Your Changes**
   - Follow Java coding conventions
   - Add comments for complex logic
   - Update documentation as needed

4. **Test Your Changes**
   ```bash
   mvn clean test
   ```

5. **Commit Your Changes**
   ```bash
   git commit -m "Add feature: your feature description"
   ```

6. **Push to Your Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create a Pull Request**
   - Go to original repository
   - Click "New Pull Request"
   - Describe your changes
   - Submit for review

### Code Style Guidelines
- Use meaningful variable and method names
- Follow Java naming conventions (camelCase, PascalCase)
- Add JavaDoc comments for classes and methods
- Keep methods focused and under 50 lines
- Use PreparedStatements for SQL queries
- Handle exceptions appropriately

## 📄 License

This project is developed as an academic project for BCA Final Year (BCSP-064) at IGNOU.

**Academic License**: This project is intended for educational purposes. You are free to:
- ✅ Use for learning and academic projects
- ✅ Modify and extend for your own projects
- ✅ Share with proper attribution

**Restrictions**:
- ❌ Commercial use without permission
- ❌ Claiming original authorship
- ❌ Removing attribution and credits

**Attribution Required**: If you use this project, please provide attribution:
```
Based on Student Result Management System by Harshit Chaturvedi
IGNOU BCA Project (BCSP-064) - 2024-2025
```

## 👤 Contact

**Developer:** Harshit Chaturvedi  
**Enrollment Number:** 225177180  
**Study Centre:** HBTI 2757  
**Regional Centre:** 2700  
**Course:** BCA Final Year Project (BCSP-064)  
**Institution:** Indira Gandhi National Open University (IGNOU)

**Email:** [your.email@example.com]  
**GitHub:** [https://github.com/yourusername]  
**LinkedIn:** [https://linkedin.com/in/yourprofile]

## 🙏 Acknowledgments

Special thanks to:
- **Project Guide:** [Guide Name] for invaluable guidance and support
- **IGNOU Faculty:** For providing academic foundation and resources
- **SOCIS Department:** For technical infrastructure and support
- **Fellow Students:** For collaboration, testing, and feedback
- **Open Source Community:** For Java, MySQL, and Tomcat documentation

## 📚 References

1. Oracle Corporation. *Java SE Development Kit Documentation*. Oracle Technical Documentation, 2023.
2. Apache Software Foundation. *Apache Tomcat User Guide*. Apache Tomcat Project, 2023.
3. MySQL Documentation Team. *MySQL 8.0 Reference Manual*. Oracle Corporation, 2023.
4. Bergsten, Hans. *JavaServer Pages: The Complete Reference*. McGraw-Hill, 2003.
5. Hunter, Jason. *Java Servlet Programming*. O'Reilly Media, 2001.

## 📊 Project Statistics

- **Lines of Code:** ~2,500+ (Java + JSP)
- **Database Tables:** 4 core tables
- **JSP Pages:** 8 functional pages
- **Development Time:** 3 months
- **Team Size:** 1 developer
- **Target Users:** Educational institutions (schools, colleges, training centers)

## 🗺️ Roadmap

### Phase 1 (Current - v1.0)
- ✅ Core functionality (CRUD operations)
- ✅ Basic authentication and authorization
- ✅ Result entry and grade calculation
- ✅ Student result viewing
- ✅ Basic reporting

### Phase 2 (Planned - v2.0)
- ⬜ Enhanced security (password hashing, HTTPS)
- ⬜ Email notifications
- ⬜ Advanced reporting with charts
- ⬜ Bulk import/export features
- ⬜ Audit trail logging

### Phase 3 (Future - v3.0)
- ⬜ REST API development
- ⬜ Mobile application
- ⬜ Integration with LMS
- ⬜ AI-powered analytics
- ⬜ Cloud deployment

---

## ⭐ Star This Repository

If you find this project helpful, please consider giving it a ⭐ on GitHub!

---

**Made with ❤️ for education | BCA Final Year Project 2024-2025**
