<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="project.ConnectionProvider" %>
<%
String searchRoll = request.getParameter("rollnumber");
boolean showResult = false;
String studentName = "", course = "", branch = "", fatherName = "", gender = "";
int[] marks = new int[7];
int totalMarks = 0;
double percentage = 0.0;
String errorMessage = "";

if (searchRoll != null && !searchRoll.trim().isEmpty()) {
    searchRoll = searchRoll.trim().toUpperCase();
    try {
        Connection con = ConnectionProvider.getCon();
        if (con != null) {
            PreparedStatement ps = con.prepareStatement(
                "SELECT s.course, s.branch, s.rollnumber, s.name, s.fathername, s.gender, " +
                "r.s1, r.s2, r.s3, r.s4, r.s5, r.s6, r.s7 " +
                "FROM student s INNER JOIN result r ON s.rollnumber = r.rollnumber " +
                "WHERE s.rollnumber = ?"
            );
            ps.setString(1, searchRoll);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                showResult = true;
                course = rs.getString("course");
                branch = rs.getString("branch");
                studentName = rs.getString("name");
                fatherName = rs.getString("fathername");
                gender = rs.getString("gender");

                for (int i = 0; i < 7; i++) {
                    marks[i] = rs.getInt("s" + (i + 1));
                    totalMarks += marks[i];
                }

                percentage = (totalMarks * 100.0) / 560;
            } else {
                PreparedStatement studentCheck = con.prepareStatement("SELECT name FROM student WHERE rollnumber = ?");
                studentCheck.setString(1, searchRoll);
                ResultSet studentRs = studentCheck.executeQuery();

                if (studentRs.next()) {
                    errorMessage = "Student found but results not yet published for roll number: " + searchRoll;
                } else {
                    errorMessage = "No student found with roll number: " + searchRoll;
                }
                studentRs.close();
                studentCheck.close();
            }
            rs.close();
            ps.close();
        } else {
            errorMessage = "Database connection error. Please try again later.";
        }
    } catch (Exception e) {
        errorMessage = "Error retrieving results: " + e.getMessage();
    }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Portal - Check Results</title>
    <link rel="stylesheet" href="CSS/style.css">
    <style>
        .search-container {
            max-width: 500px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        .search-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #2196F3, #21CBF3);
            border-radius: 50%;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container fade-in">
        <div class="header no-print">
            <h1>🎓 Student Portal</h1>
            <p>Check Your Examination Results</p>
        </div>

        <div class="no-print" style="text-align: center; margin-bottom: 30px;">
            <a href="index.jsp" class="btn btn-info">🏠 Home</a>
            <a href="adminLogin.html" class="btn admin-btn">👨‍💼 Admin Login</a>
        </div>

        <% if (!showResult && errorMessage.isEmpty()) { %>
        <div class="search-container no-print">
            <div class="search-icon">🔍</div>
            <h2 style="color: #4CAF50; margin-bottom: 15px;">Check Your Results</h2>

            <form method="get">
                <div class="form-group">
                    <label for="rollnumber">🎯 Roll Number:</label>
                    <input type="text" id="rollnumber" name="rollnumber" required 
                           placeholder="Enter your roll number" 
                           style="text-align: center; font-weight: bold; font-size: 18px;">
                </div>
                <button type="submit" class="btn" style="width: 100%; padding: 15px;">
                    🚀 Get My Results
                </button>
            </form>

            <div style="margin-top: 30px; padding: 20px; background: #f8f9fa; border-radius: 8px;">
                <h4 style="color: #4CAF50; margin-bottom: 15px;">📋 Sample Roll Numbers</h4>
                <div style="display: flex; justify-content: center; gap: 10px; flex-wrap: wrap;">
                    <button onclick="document.getElementById('rollnumber').value='10101'" 
                            class="btn btn-info" style="padding: 5px 10px; font-size: 12px;">10101</button>
                    <button onclick="document.getElementById('rollnumber').value='10102'" 
                            class="btn btn-info" style="padding: 5px 10px; font-size: 12px;">10102</button>
                    <button onclick="document.getElementById('rollnumber').value='20101'" 
                            class="btn btn-info" style="padding: 5px 10px; font-size: 12px;">20101</button>
                </div>
            </div>
        </div>
        <% } %>

        <% if (!errorMessage.isEmpty()) { %>
        <div class="error-message" style="text-align: center;">
            <h3>❌ Result Not Found</h3>
            <p><%= errorMessage %></p>
            <div style="margin-top: 20px;">
                <a href="studentHome.jsp" class="btn">🔄 Try Again</a>
                <a href="index.jsp" class="btn btn-info">🏠 Go Home</a>
            </div>
        </div>
        <% } %>

        <% if (showResult) { %>
        <div class="result-card">
            <div class="student-info">
                <h3 style="text-align: center; color: #4CAF50; margin-bottom: 20px;">
                    📋 Student Result Card
                </h3>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
                    <div><strong>Name:</strong> <%= studentName %></div>
                    <div><strong>Roll Number:</strong> <%= searchRoll %></div>
                    <div><strong>Father's Name:</strong> <%= fatherName %></div>
                    <div><strong>Course:</strong> <%= course %></div>
                    <div><strong>Branch:</strong> <%= branch %></div>
                    <div><strong>Gender:</strong> <%= gender %></div>
                </div>
            </div>

            <h4 style="color: #4CAF50; margin: 25px 0 15px;">📚 Subject-wise Marks</h4>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
                <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; display: flex; justify-content: space-between;">
                    <div><strong>📚 Physics</strong></div>
                    <div><span style="font-size: 18px; font-weight: bold;"><%= marks[0] %></span> / 80</div>
                </div>
                <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; display: flex; justify-content: space-between;">
                    <div><strong>⚗️ Chemistry</strong></div>
                    <div><span style="font-size: 18px; font-weight: bold;"><%= marks[1] %></span> / 80</div>
                </div>
                <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; display: flex; justify-content: space-between;">
                    <div><strong>🔢 Mathematics</strong></div>
                    <div><span style="font-size: 18px; font-weight: bold;"><%= marks[2] %></span> / 80</div>
                </div>
                <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; display: flex; justify-content: space-between;">
                    <div><strong>💻 Computer Science</strong></div>
                    <div><span style="font-size: 18px; font-weight: bold;"><%= marks[3] %></span> / 80</div>
                </div>
                <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; display: flex; justify-content: space-between;">
                    <div><strong>📖 English</strong></div>
                    <div><span style="font-size: 18px; font-weight: bold;"><%= marks[4] %></span> / 80</div>
                </div>
                <div style="background: #fff3e0; padding: 15px; border-radius: 8px; display: flex; justify-content: space-between;">
                    <div><strong>🧪 Physics Lab</strong></div>
                    <div><span style="font-size: 18px; font-weight: bold;"><%= marks[5] %></span> / 30</div>
                </div>
                <div style="background: #fff3e0; padding: 15px; border-radius: 8px; display: flex; justify-content: space-between;">
                    <div><strong>⚗️ Chemistry Lab</strong></div>
                    <div><span style="font-size: 18px; font-weight: bold;"><%= marks[6] %></span> / 30</div>
                </div>
            </div>

            <div class="total-marks" style="margin: 30px 0; text-align: center;">
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div>
                        <h3>📊 Total Marks</h3>
                        <div class="percentage" style="font-size: 2em;"><%= totalMarks %></div>
                        <p>out of 560</p>
                    </div>
                    <div>
                        <h3>📈 Percentage</h3>
                        <div class="percentage" style="font-size: 2em;"><%= String.format("%.2f", percentage) %>%</div>
                        <p style="color: <%= percentage >= 40 ? "#4CAF50" : "#f44336" %>;">
                            <strong><%= percentage >= 40 ? "PASS" : "FAIL" %></strong>
                        </p>
                    </div>
                </div>
            </div>

            <div class="no-print" style="text-align: center; margin-top: 30px;">
                <button onclick="window.print()" class="btn">🖨️ Print Result Card</button>
                <a href="studentHome.jsp" class="btn btn-warning">🔍 Search Again</a>
                <a href="index.jsp" class="btn btn-info">🏠 Home</a>
            </div>
        </div>
        <% } %>
    </div>
</body>
</html>