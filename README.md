# Course Management System

A dynamic web application for managing courses, teachers, and students using Java Servlet, JSP, MySQL, and Maven.

## Requirements
- **Java**: JDK 8 or higher
- **Server**: Apache Tomcat 9 (Servlet 4.0)
- **Database**: MySQL 8.0
- **Build Tool**: Maven

## Setup Instructions

### 1. Database Setup
1.  Open your MySQL client (Workbench, Command Line, etc.).
2.  Create the database and tables by running the script located at:
    `database/schema.sql`
3.  **Crucial**: Update the database credentials in the code if they differ from default (`root`/`root`).
    -   File: `src/main/java/com/courseman/util/DBConnection.java`
    -   Lines 8-9: Update `USERNAME` and `PASSWORD`.

### 2. Import Project
-   **Eclipse**: File -> Import -> Maven -> Existing Maven Projects -> Select this folder.
-   **IntelliJ IDEA**: Open -> Select `pom.xml` -> Open as Project.

### 3. Build
Open a terminal in the project root and run:
```bash
mvn clean package
```
This will generate `course-management-system.war` in the `target/` folder.

### 4. Run on Tomcat
-   **Eclipse**:
    1.  Right-click project -> Run As -> Run on Server.
    2.  Select Tomcat v9.0 Server.
-   **Manual**:
    1.  Copy `target/course-management-system.war` to your Tomcat's `webapps/` directory.
    2.  Start Tomcat (`bin/startup.sh` or `bin/startup.bat`).
    3.  Access at `http://localhost:8080/course-management-system/`.

## Features
-   **Admin**: Login (admin/admin123), Create Courses, Create Teachers/Students.
-   **Student**: Register, Login, View Available Courses, Enroll in Courses.
-   **Teacher**: Login, View Assigned Courses, View Enrolled Students.
