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

String adminUsername = (String) session.getAttribute("adminUsername");
java.util.Date loginTime = (java.util.Date) session.getAttribute("loginTime");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Student Result Management System</title>
    <link rel="stylesheet" href="CSS/style.css">
    <style>
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin: 20px 0;
        }
        .dashboard-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: transform 0.3s ease;
            border-left: 5px solid;
        }
        .dashboard-card:hover {
            transform: translateY(-5px);
        }
        .admin-header {
            background: linear-gradient(135deg, #FF5722, #FF8A65);
            color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>
    <div class="container fade-in">
        <div class="admin-header">
            <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap;">
                <div>
                    <h1>👨‍💼 Admin Dashboard</h1>
                    <p>Welcome back, <strong><%= adminUsername %></strong>!</p>
                </div>
                <div style="text-align: right;">
                    <p><strong>Current Time:</strong><br>
                    <span id="current-time"><%= new java.text.SimpleDateFormat("dd-MM-yyyy HH:mm:ss").format(new java.util.Date()) %></span></p>
                    <a href="logout.jsp" class="btn btn-danger" style="margin-top: 10px;">
                        🚪 Logout
                    </a>
                </div>
            </div>
        </div>

        <%
        int totalStudents = 0;
        int totalResults = 0;

        try {
            Connection con = ConnectionProvider.getCon();
            if (con != null) {
                PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM student");
                ResultSet rs1 = ps1.executeQuery();
                if (rs1.next()) {
                    totalStudents = rs1.getInt(1);
                }
                rs1.close();
                ps1.close();

                PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM result");
                ResultSet rs2 = ps2.executeQuery();
                if (rs2.next()) {
                    totalResults = rs2.getInt(1);
                }
                rs2.close();
                ps2.close();
            }
        } catch (Exception e) {
            out.println("<div class='error-message'>Error fetching statistics: " + e.getMessage() + "</div>");
        }
        %>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin: 20px 0;">
            <div style="background: linear-gradient(135deg, #4CAF50, #45a049); color: white; padding: 20px; border-radius: 8px; text-align: center;">
                <h2><%= totalStudents %></h2>
                <p>Total Students</p>
            </div>
            <div style="background: linear-gradient(135deg, #2196F3, #1976D2); color: white; padding: 20px; border-radius: 8px; text-align: center;">
                <h2><%= totalResults %></h2>
                <p>Results Available</p>
            </div>
            <div style="background: linear-gradient(135deg, #FF9800, #F57C00); color: white; padding: 20px; border-radius: 8px; text-align: center;">
                <h2><%= (totalResults > 0 ? Math.round((float)totalResults/totalStudents*100) : 0) %>%</h2>
                <p>Result Completion</p>
            </div>
            <div style="background: linear-gradient(135deg, #9C27B0, #7B1FA2); color: white; padding: 20px; border-radius: 8px; text-align: center;">
                <h2>Active</h2>
                <p>System Status</p>
            </div>
        </div>

        <div class="dashboard-grid">
            <div class="dashboard-card" style="border-left-color: #4CAF50;">
                <div style="font-size: 3em; margin-bottom: 15px;">👥</div>
                <h3 style="color: #4CAF50;">Add New Student</h3>
                <p>Register new students in the system with their personal and academic details.</p>
                <form action="addNewStudent.jsp" method="get" style="margin-top: 15px;">
                    <button type="submit" class="btn" style="width: 100%;">
                        ➕ Add Student
                    </button>
                </form>
            </div>

            <div class="dashboard-card" style="border-left-color: #2196F3;">
                <div style="font-size: 3em; margin-bottom: 15px;">📊</div>
                <h3 style="color: #2196F3;">Insert New Result</h3>
                <p>Add examination results for registered students with subject-wise marks.</p>
                <form action="insertNewResult.jsp" method="get" style="margin-top: 15px;">
                    <button type="submit" class="btn btn-info" style="width: 100%;">
                        📝 Insert Results
                    </button>
                </form>
            </div>

            <div class="dashboard-card" style="border-left-color: #FF9800;">
                <div style="font-size: 3em; margin-bottom: 15px;">👨‍🎓</div>
                <h3 style="color: #FF9800;">Registered Students</h3>
                <p>View and manage all registered students in the system.</p>
                <button onclick="showRegisteredStudents()" class="btn btn-warning" style="width: 100%; margin-top: 15px;">
                    👀 View Students
                </button>
            </div>

            <div class="dashboard-card" style="border-left-color: #9C27B0;">
                <div style="font-size: 3em; margin-bottom: 15px;">📋</div>
                <h3 style="color: #9C27B0;">All Student Results</h3>
                <p>View and analyze all student results and generate reports.</p>
                <button onclick="showAllResults()" class="btn" style="width: 100%; margin-top: 15px; background: linear-gradient(135deg, #9C27B0, #7B1FA2);">
                    📊 View Results
                </button>
            </div>
        </div>

        <div id="students-section" class="form-container" style="display: none;">
            <h3 style="color: #4CAF50; text-align: center; margin-bottom: 20px;">
                👥 Registered Students
            </h3>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Course</th>
                            <th>Branch</th>
                            <th>Roll Number</th>
                            <th>Name</th>
                            <th>Father's Name</th>
                            <th>Gender</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        try {
                            Connection con = ConnectionProvider.getCon();
                            if (con != null) {
                                Statement st = con.createStatement();
                                ResultSet rs = st.executeQuery("SELECT * FROM student ORDER BY rollnumber");

                                boolean hasData = false;
                                while (rs.next()) {
                                    hasData = true;
                        %>
                        <tr>
                            <td><%= rs.getString("course") %></td>
                            <td><%= rs.getString("branch") %></td>
                            <td><%= rs.getString("rollnumber") %></td>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("fathername") %></td>
                            <td><%= rs.getString("gender") %></td>
                        </tr>
                        <%
                                }

                                if (!hasData) {
                                    out.println("<tr><td colspan='6' style='text-align: center; color: #666;'>No students registered yet.</td></tr>");
                                }

                                rs.close();
                                st.close();
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='6' class='error-message'>Error loading students: " + e.getMessage() + "</td></tr>");
                        }
                        %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="form-container" style="text-align: center;">
            <h3 style="color: #4CAF50; margin-bottom: 20px;">⚡ Quick Actions</h3>
            <div style="display: flex; justify-content: center; gap: 15px; flex-wrap: wrap;">
                <a href="index.jsp" class="btn btn-info">🏠 Home</a>
                <a href="studentHome.jsp" class="btn btn-warning">🎓 Student Portal</a>
                <button onclick="location.reload()" class="btn">🔄 Refresh</button>
            </div>
        </div>
    </div>

    <script>
        function updateTime() {
            const now = new Date();
            document.getElementById('current-time').textContent = 
                now.toLocaleDateString('en-IN') + ' ' + now.toLocaleTimeString('en-IN');
        }

        setInterval(updateTime, 1000);

        function showRegisteredStudents() {
            const section = document.getElementById('students-section');

            if (section.style.display === 'none' || section.style.display === '') {
                section.style.display = 'block';
                section.scrollIntoView({ behavior: 'smooth' });
            } else {
                section.style.display = 'none';
            }
        }

        function showAllResults() {
            alert('Results view functionality can be expanded here');
        }

        console.log('Admin Dashboard loaded successfully');
    </script>
</body>
</html>