<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Student Result Management System - Home</title>
    <link rel="stylesheet" href="CSS/style.css">
    <link rel="icon" type="image/x-icon" href="images/favicon.ico">
</head>
<body>
    <div class="container fade-in">
        <!-- Header Section -->
        <div class="header">
            <h1>Student Result Management System</h1>
            <p>BCA Final Year Project - Comprehensive Result Portal</p>
        </div>

        <!-- College Information Section -->
        <div class="college-info">
            <img src="images/college-logo.png" alt="College Logo" class="college-logo" 
                 onerror="this.style.display='none'">
            <h2>ABC Institute of Technology</h2>
            <p><strong>Address:</strong> 123 Education Street, Knowledge City, State - 123456</p>
            <p><strong>Contact:</strong> +91-98765-43210 | <strong>Email:</strong> info@abctech.edu.in</p>
            <p><strong>Website:</strong> www.abctech.edu.in</p>
        </div>

        <!-- Navigation Buttons -->
        <div class="nav-buttons">
            <a href="adminLogin.html" class="nav-btn admin-btn">
                <strong>👨‍💼 Admin Login</strong><br>
                <small>Manage Students & Results</small>
            </a>
            <a href="studentHome.jsp" class="nav-btn">
                <strong>🎓 Student Portal</strong><br>
                <small>Check Your Results</small>
            </a>
        </div>

        <!-- Features Section -->
        <div class="form-container">
            <h3 style="text-align: center; color: #4CAF50; margin-bottom: 20px;">
                🚀 System Features
            </h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 20px;">
                <div style="background: #f8f9fa; padding: 20px; border-radius: 8px; border-left: 5px solid #4CAF50;">
                    <h4 style="color: #4CAF50;">👨‍💼 Admin Module</h4>
                    <ul style="margin: 10px 0; padding-left: 20px;">
                        <li>Secure admin authentication</li>
                        <li>Add new student records</li>
                        <li>Insert student results</li>
                        <li>View all registered students</li>
                        <li>View all student results</li>
                        <li>Generate reports</li>
                    </ul>
                </div>
                <div style="background: #f8f9fa; padding: 20px; border-radius: 8px; border-left: 5px solid #2196F3;">
                    <h4 style="color: #2196F3;">🎓 Student Module</h4>
                    <ul style="margin: 10px 0; padding-left: 20px;">
                        <li>Search results by roll number</li>
                        <li>View detailed result cards</li>
                        <li>Check subject-wise marks</li>
                        <li>View total marks and percentage</li>
                        <li>Print result cards</li>
                        <li>Mobile-friendly interface</li>
                    </ul>
                </div>
            </div>
        </div>

        <!-- Technical Information -->
        <div class="form-container">
            <h3 style="text-align: center; color: #4CAF50; margin-bottom: 20px;">
                ⚙️ Technical Specifications
            </h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; text-align: center;">
                <div style="background: #e3f2fd; padding: 15px; border-radius: 8px;">
                    <strong>Frontend</strong><br>
                    HTML5, CSS3, JSP
                </div>
                <div style="background: #e8f5e8; padding: 15px; border-radius: 8px;">
                    <strong>Backend</strong><br>
                    Java, JDBC
                </div>
                <div style="background: #fff3e0; padding: 15px; border-radius: 8px;">
                    <strong>Database</strong><br>
                    MySQL
                </div>
                <div style="background: #fce4ec; padding: 15px; border-radius: 8px;">
                    <strong>Server</strong><br>
                    Apache Tomcat
                </div>
            </div>
        </div>

        <!-- Quick Links -->
        <div class="form-container" style="text-align: center;">
            <h3 style="color: #4CAF50; margin-bottom: 20px;">🔗 Quick Links</h3>
            <div style="display: flex; justify-content: center; gap: 15px; flex-wrap: wrap;">
                <a href="mailto:admin@abctech.edu.in" class="btn btn-info">📧 Contact Admin</a>
                <a href="tel:+919876543210" class="btn btn-warning">📞 Call Support</a>
                <a href="#" onclick="window.print()" class="btn">🖨️ Print Page</a>
            </div>
        </div>

        <!-- Footer -->
        <div class="footer">
            <p>&copy; <%= new java.util.Date().getYear() + 1900 %> Student Result Management System</p>
            <p>Developed by <strong>BCA Students</strong> | Final Year Project</p>
            <p style="font-size: 0.9em; margin-top: 10px;">
                <strong>Version:</strong> 1.0 | 
                <strong>Last Updated:</strong> <%= new java.text.SimpleDateFormat("dd-MM-yyyy").format(new java.util.Date()) %>
            </p>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            console.log('Student Result Management System - Homepage Loaded Successfully');
        });
    </script>
</body>
</html>