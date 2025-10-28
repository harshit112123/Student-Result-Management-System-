<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="project.ConnectionProvider" %>
<%
// Check if admin is logged in
if (session.getAttribute("adminLoggedIn") == null || 
    !(Boolean) session.getAttribute("adminLoggedIn")) {
    response.sendRedirect("adminLogin.html");
    return;
}

String message = "";
String messageType = "";

// Handle form submission
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String course = request.getParameter("course");
    String branch = request.getParameter("branch");
    String rollnumber = request.getParameter("rollnumber");
    String name = request.getParameter("name");
    String fathername = request.getParameter("fathername");
    String gender = request.getParameter("gender");

    if (course != null && branch != null && rollnumber != null && name != null && 
        fathername != null && gender != null &&
        !course.trim().isEmpty() && !branch.trim().isEmpty() && !rollnumber.trim().isEmpty() &&
        !name.trim().isEmpty() && !fathername.trim().isEmpty() && !gender.trim().isEmpty()) {

        try {
            Connection con = ConnectionProvider.getCon();
            if (con != null) {
                PreparedStatement checkPs = con.prepareStatement("SELECT rollnumber FROM student WHERE rollnumber = ?");
                checkPs.setString(1, rollnumber.trim());
                ResultSet rs = checkPs.executeQuery();

                if (rs.next()) {
                    message = "Roll number '" + rollnumber + "' already exists!";
                    messageType = "error";
                } else {
                    PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO student (course, branch, rollnumber, name, fathername, gender) VALUES (?, ?, ?, ?, ?, ?)"
                    );
                    ps.setString(1, course.trim());
                    ps.setString(2, branch.trim());
                    ps.setString(3, rollnumber.trim());
                    ps.setString(4, name.trim());
                    ps.setString(5, fathername.trim());
                    ps.setString(6, gender.trim());

                    int result = ps.executeUpdate();
                    if (result > 0) {
                        message = "Student '" + name + "' registered successfully!";
                        messageType = "success";
                    } else {
                        message = "Failed to register student.";
                        messageType = "error";
                    }
                    ps.close();
                }
                rs.close();
                checkPs.close();
            } else {
                message = "Database connection error.";
                messageType = "error";
            }
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
            messageType = "error";
        }
    } else {
        message = "All fields are required.";
        messageType = "error";
    }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Student - Admin Panel</title>
    <link rel="stylesheet" href="CSS/style.css">
    <style>
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="container fade-in">
        <div class="header">
            <h1>👥 Add New Student</h1>
            <p>Register a new student in the system</p>
        </div>

        <div style="text-align: center; margin-bottom: 20px;">
            <a href="adminHome.jsp" class="btn btn-info">← Back to Dashboard</a>
            <a href="insertNewResult.jsp" class="btn btn-warning">📝 Insert Results</a>
        </div>

        <% if (!message.isEmpty()) { %>
            <div class="<%= messageType.equals("success") ? "success-message" : "error-message" %>">
                <%= messageType.equals("success") ? "✅" : "❌" %> <%= message %>
            </div>
        <% } %>

        <div class="form-container">
            <h3 style="text-align: center; color: #4CAF50; margin-bottom: 25px;">
                📝 Student Registration Form
            </h3>

            <form method="post" onsubmit="return validateForm()">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="course">🎓 Course: *</label>
                        <select id="course" name="course" required>
                            <option value="">Select Course</option>
                            <option value="BCA">BCA</option>
                            <option value="MCA">MCA</option>
                            <option value="BTech">BTech</option>
                            <option value="MTech">MTech</option>
                            <option value="BSc">BSc</option>
                            <option value="MSc">MSc</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="branch">🏢 Branch: *</label>
                        <select id="branch" name="branch" required>
                            <option value="">Select Branch</option>
                            <option value="Computer Science">Computer Science</option>
                            <option value="Information Technology">Information Technology</option>
                            <option value="Civil Engineering">Civil Engineering</option>
                            <option value="Mechanical Engineering">Mechanical Engineering</option>
                            <option value="Electrical Engineering">Electrical Engineering</option>
                        </select>
                    </div>
                </div>

                <div class="form-grid">
                    <div class="form-group">
                        <label for="rollnumber">🎯 Roll Number: *</label>
                        <input type="text" id="rollnumber" name="rollnumber" required 
                               placeholder="e.g., 10101" maxlength="10">
                    </div>

                    <div class="form-group">
                        <label for="name">👤 Student Name: *</label>
                        <input type="text" id="name" name="name" required 
                               placeholder="Enter full name" maxlength="100">
                    </div>
                </div>

                <div class="form-grid">
                    <div class="form-group">
                        <label for="fathername">👨 Father's Name: *</label>
                        <input type="text" id="fathername" name="fathername" required 
                               placeholder="Enter father's name" maxlength="100">
                    </div>

                    <div class="form-group">
                        <label>⚧ Gender: *</label>
                        <div class="radio-group">
                            <label style="font-weight: normal;">
                                <input type="radio" name="gender" value="Male" required> Male
                            </label>
                            <label style="font-weight: normal;">
                                <input type="radio" name="gender" value="Female" required> Female
                            </label>
                            <label style="font-weight: normal;">
                                <input type="radio" name="gender" value="Other" required> Other
                            </label>
                        </div>
                    </div>
                </div>

                <div class="form-group" style="margin-top: 30px; text-align: center;">
                    <button type="submit" class="btn" style="padding: 15px 40px;">
                        ✅ Register Student
                    </button>
                    <button type="reset" class="btn btn-warning" style="padding: 15px 40px; margin-left: 10px;">
                        🔄 Reset Form
                    </button>
                </div>
            </form>
        </div>

        <div class="form-container">
            <h3 style="text-align: center; color: #4CAF50; margin-bottom: 20px;">
                📋 Recently Added Students
            </h3>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Roll Number</th>
                            <th>Name</th>
                            <th>Course</th>
                            <th>Branch</th>
                            <th>Gender</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        try {
                            Connection con = ConnectionProvider.getCon();
                            if (con != null) {
                                PreparedStatement ps = con.prepareStatement(
                                    "SELECT * FROM student ORDER BY rollnumber DESC LIMIT 5"
                                );
                                ResultSet rs = ps.executeQuery();

                                boolean hasData = false;
                                while (rs.next()) {
                                    hasData = true;
                        %>
                        <tr>
                            <td><strong><%= rs.getString("rollnumber") %></strong></td>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("course") %></td>
                            <td><%= rs.getString("branch") %></td>
                            <td><%= rs.getString("gender") %></td>
                        </tr>
                        <%
                                }

                                if (!hasData) {
                                    out.println("<tr><td colspan='5' style='text-align: center;'>No students found.</td></tr>");
                                }

                                rs.close();
                                ps.close();
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='5' class='error-message'>Error: " + e.getMessage() + "</td></tr>");
                        }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script>
        function validateForm() {
            const course = document.getElementById('course').value;
            const branch = document.getElementById('branch').value;
            const rollnumber = document.getElementById('rollnumber').value.trim();
            const name = document.getElementById('name').value.trim();
            const fathername = document.getElementById('fathername').value.trim();
            const gender = document.querySelector('input[name="gender"]:checked');

            if (!course || !branch || !rollnumber || !name || !fathername || !gender) {
                alert('❌ Please fill in all required fields!');
                return false;
            }

            if (confirm('✅ Register this student?\n\nRoll: ' + rollnumber + '\nName: ' + name)) {
                return true;
            }
            return false;
        }

        document.getElementById('rollnumber').addEventListener('input', function() {
            this.value = this.value.toUpperCase();
        });

        console.log('Add New Student page loaded successfully');
    </script>
</body>
</html>