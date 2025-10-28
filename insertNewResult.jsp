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
    String rollnumber = request.getParameter("rollnumber");
    String s1 = request.getParameter("s1");
    String s2 = request.getParameter("s2");
    String s3 = request.getParameter("s3");
    String s4 = request.getParameter("s4");
    String s5 = request.getParameter("s5");
    String s6 = request.getParameter("s6");
    String s7 = request.getParameter("s7");

    if (rollnumber != null && s1 != null && s2 != null && s3 != null && 
        s4 != null && s5 != null && s6 != null && s7 != null &&
        !rollnumber.trim().isEmpty()) {

        try {
            int marks1 = Integer.parseInt(s1.trim());
            int marks2 = Integer.parseInt(s2.trim());
            int marks3 = Integer.parseInt(s3.trim());
            int marks4 = Integer.parseInt(s4.trim());
            int marks5 = Integer.parseInt(s5.trim());
            int marks6 = Integer.parseInt(s6.trim());
            int marks7 = Integer.parseInt(s7.trim());

            if ((marks1 < 0 || marks1 > 80) || (marks2 < 0 || marks2 > 80) || 
                (marks3 < 0 || marks3 > 80) || (marks4 < 0 || marks4 > 80) || 
                (marks5 < 0 || marks5 > 80) || (marks6 < 0 || marks6 > 30) || 
                (marks7 < 0 || marks7 > 30)) {
                message = "Invalid marks! Theory: 0-80, Lab: 0-30";
                messageType = "error";
            } else {
                Connection con = ConnectionProvider.getCon();
                if (con != null) {
                    PreparedStatement checkStudent = con.prepareStatement("SELECT name FROM student WHERE rollnumber = ?");
                    checkStudent.setString(1, rollnumber.trim());
                    ResultSet studentRs = checkStudent.executeQuery();

                    if (!studentRs.next()) {
                        message = "Student not found! Please register first.";
                        messageType = "error";
                    } else {
                        String studentName = studentRs.getString("name");

                        PreparedStatement checkResult = con.prepareStatement("SELECT rollnumber FROM result WHERE rollnumber = ?");
                        checkResult.setString(1, rollnumber.trim());
                        ResultSet resultRs = checkResult.executeQuery();

                        if (resultRs.next()) {
                            PreparedStatement updatePs = con.prepareStatement(
                                "UPDATE result SET s1=?, s2=?, s3=?, s4=?, s5=?, s6=?, s7=? WHERE rollnumber=?"
                            );
                            updatePs.setInt(1, marks1);
                            updatePs.setInt(2, marks2);
                            updatePs.setInt(3, marks3);
                            updatePs.setInt(4, marks4);
                            updatePs.setInt(5, marks5);
                            updatePs.setInt(6, marks6);
                            updatePs.setInt(7, marks7);
                            updatePs.setString(8, rollnumber.trim());

                            int result = updatePs.executeUpdate();
                            if (result > 0) {
                                int total = marks1 + marks2 + marks3 + marks4 + marks5 + marks6 + marks7;
                                double percentage = (total * 100.0) / 560;
                                message = "Result updated for " + studentName + "! Total: " + total + "/560";
                                messageType = "success";
                            }
                            updatePs.close();
                        } else {
                            PreparedStatement insertPs = con.prepareStatement(
                                "INSERT INTO result (rollnumber, s1, s2, s3, s4, s5, s6, s7) VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
                            );
                            insertPs.setString(1, rollnumber.trim());
                            insertPs.setInt(2, marks1);
                            insertPs.setInt(3, marks2);
                            insertPs.setInt(4, marks3);
                            insertPs.setInt(5, marks4);
                            insertPs.setInt(6, marks5);
                            insertPs.setInt(7, marks6);
                            insertPs.setInt(8, marks7);

                            int result = insertPs.executeUpdate();
                            if (result > 0) {
                                int total = marks1 + marks2 + marks3 + marks4 + marks5 + marks6 + marks7;
                                double percentage = (total * 100.0) / 560;
                                message = "Result added for " + studentName + "! Total: " + total + "/560";
                                messageType = "success";
                            }
                            insertPs.close();
                        }

                        resultRs.close();
                        checkResult.close();
                    }
                    studentRs.close();
                    checkStudent.close();
                }
            }
        } catch (NumberFormatException e) {
            message = "Invalid marks format!";
            messageType = "error";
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
    <title>Insert New Result - Admin Panel</title>
    <link rel="stylesheet" href="CSS/style.css">
    <style>
        .subjects-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin: 20px 0;
        }
        .subject-card {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            border-left: 5px solid #4CAF50;
        }
        .marks-input {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 10px;
        }
        .marks-input input {
            width: 80px;
            text-align: center;
            font-weight: bold;
            font-size: 16px;
        }
    </style>
</head>
<body>
    <div class="container fade-in">
        <div class="header">
            <h1>📝 Insert Student Result</h1>
            <p>Add or update examination marks for students</p>
        </div>

        <div style="text-align: center; margin-bottom: 20px;">
            <a href="adminHome.jsp" class="btn btn-info">← Back to Dashboard</a>
            <a href="addNewStudent.jsp" class="btn btn-warning">👥 Add Student</a>
        </div>

        <% if (!message.isEmpty()) { %>
            <div class="<%= messageType.equals("success") ? "success-message" : "error-message" %>">
                <%= messageType.equals("success") ? "✅" : "❌" %> <%= message %>
            </div>
        <% } %>

        <div class="form-container">
            <h3 style="text-align: center; color: #4CAF50; margin-bottom: 25px;">
                📊 Examination Marks Entry
            </h3>

            <form method="post" onsubmit="return validateMarks()">
                <div class="form-group">
                    <label for="rollnumber">🎯 Student Roll Number: *</label>
                    <input type="text" id="rollnumber" name="rollnumber" required 
                           placeholder="Enter student roll number" maxlength="10"
                           style="font-weight: bold; text-transform: uppercase;">
                </div>

                <div class="subjects-grid">
                    <div class="subject-card">
                        <h4 style="color: #4CAF50; margin-bottom: 10px;">📚 Physics</h4>
                        <div class="marks-input">
                            <input type="number" id="s1" name="s1" required min="0" max="80" 
                                   placeholder="0" onchange="calculateTotal()">
                            <span>/ 80</span>
                        </div>
                    </div>

                    <div class="subject-card">
                        <h4 style="color: #4CAF50; margin-bottom: 10px;">⚗️ Chemistry</h4>
                        <div class="marks-input">
                            <input type="number" id="s2" name="s2" required min="0" max="80" 
                                   placeholder="0" onchange="calculateTotal()">
                            <span>/ 80</span>
                        </div>
                    </div>

                    <div class="subject-card">
                        <h4 style="color: #4CAF50; margin-bottom: 10px;">🔢 Mathematics</h4>
                        <div class="marks-input">
                            <input type="number" id="s3" name="s3" required min="0" max="80" 
                                   placeholder="0" onchange="calculateTotal()">
                            <span>/ 80</span>
                        </div>
                    </div>

                    <div class="subject-card">
                        <h4 style="color: #4CAF50; margin-bottom: 10px;">💻 Computer Science</h4>
                        <div class="marks-input">
                            <input type="number" id="s4" name="s4" required min="0" max="80" 
                                   placeholder="0" onchange="calculateTotal()">
                            <span>/ 80</span>
                        </div>
                    </div>

                    <div class="subject-card">
                        <h4 style="color: #4CAF50; margin-bottom: 10px;">📖 English</h4>
                        <div class="marks-input">
                            <input type="number" id="s5" name="s5" required min="0" max="80" 
                                   placeholder="0" onchange="calculateTotal()">
                            <span>/ 80</span>
                        </div>
                    </div>

                    <div class="subject-card" style="border-left-color: #FF9800;">
                        <h4 style="color: #FF9800; margin-bottom: 10px;">🧪 Physics Lab</h4>
                        <div class="marks-input">
                            <input type="number" id="s6" name="s6" required min="0" max="30" 
                                   placeholder="0" onchange="calculateTotal()">
                            <span>/ 30</span>
                        </div>
                    </div>

                    <div class="subject-card" style="border-left-color: #FF9800;">
                        <h4 style="color: #FF9800; margin-bottom: 10px;">⚗️ Chemistry Lab</h4>
                        <div class="marks-input">
                            <input type="number" id="s7" name="s7" required min="0" max="30" 
                                   placeholder="0" onchange="calculateTotal()">
                            <span>/ 30</span>
                        </div>
                    </div>
                </div>

                <div class="total-marks" style="margin: 30px 0;">
                    <h3 style="margin-bottom: 15px;">📊 Result Summary</h3>
                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
                        <div>
                            <strong>Total Marks:</strong><br>
                            <span id="totalMarks" style="font-size: 24px;">0</span> / 560
                        </div>
                        <div>
                            <strong>Percentage:</strong><br>
                            <span id="percentage" style="font-size: 24px;">0.00%</span>
                        </div>
                        <div>
                            <strong>Status:</strong><br>
                            <span id="status" style="font-size: 24px;">-</span>
                        </div>
                    </div>
                </div>

                <div class="form-group" style="text-align: center;">
                    <button type="submit" class="btn" style="padding: 15px 40px;">
                        💾 Save Result
                    </button>
                    <button type="reset" class="btn btn-warning" style="padding: 15px 40px; margin-left: 10px;" 
                            onclick="resetCalculations()">
                        🔄 Reset Form
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function calculateTotal() {
            const marks = [];
            for (let i = 1; i <= 7; i++) {
                const input = document.getElementById('s' + i);
                const value = parseInt(input.value) || 0;
                marks.push(value);
            }

            const total = marks.reduce((sum, mark) => sum + mark, 0);
            const percentage = (total * 100) / 560;

            document.getElementById('totalMarks').textContent = total;
            document.getElementById('percentage').textContent = percentage.toFixed(2) + '%';

            let status;
            if (percentage >= 40) {
                status = 'Pass';
                document.getElementById('status').style.color = '#4CAF50';
            } else {
                status = 'Fail';
                document.getElementById('status').style.color = '#f44336';
            }

            document.getElementById('status').textContent = status;
        }

        function validateMarks() {
            const rollnumber = document.getElementById('rollnumber').value.trim();
            if (!rollnumber) {
                alert('❌ Please enter student roll number!');
                return false;
            }

            for (let i = 1; i <= 7; i++) {
                const input = document.getElementById('s' + i);
                const value = parseInt(input.value);
                const maxMarks = i <= 5 ? 80 : 30;

                if (isNaN(value) || value < 0 || value > maxMarks) {
                    alert(`❌ Invalid marks for subject ${i}! Must be 0-${maxMarks}`);
                    input.focus();
                    return false;
                }
            }

            const total = parseInt(document.getElementById('totalMarks').textContent);

            if (confirm(`✅ Save result?\n\nRoll: ${rollnumber}\nTotal: ${total}/560`)) {
                return true;
            }

            return false;
        }

        function resetCalculations() {
            document.getElementById('totalMarks').textContent = '0';
            document.getElementById('percentage').textContent = '0.00%';
            document.getElementById('status').textContent = '-';
            document.getElementById('status').style.color = '';
        }

        document.getElementById('rollnumber').addEventListener('input', function() {
            this.value = this.value.toUpperCase();
        });

        document.addEventListener('DOMContentLoaded', function() {
            for (let i = 1; i <= 7; i++) {
                document.getElementById('s' + i).addEventListener('input', calculateTotal);
            }
            calculateTotal();
        });

        console.log('Insert New Result page loaded successfully');
    </script>
</body>
</html>