<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
/**
 * Admin Login Action JSP
 * This page handles admin authentication
 * Default credentials: admin/admin (for demonstration purposes)
 */

// Get form parameters
String username = request.getParameter("username");
String password = request.getParameter("password");

// Basic input validation
if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
    response.sendRedirect("adminLogin.html?error=invalid");
    return;
}

// Trim inputs to remove extra spaces
username = username.trim();
password = password.trim();

try {
    // Simple hardcoded authentication (for demo purposes)
    if (username.equals("admin") && password.equals("admin")) {
        // Successful login
        session.setAttribute("adminLoggedIn", true);
        session.setAttribute("adminUsername", username);
        session.setAttribute("loginTime", new java.util.Date());
        session.setMaxInactiveInterval(30 * 60); // 30 minutes

        System.out.println("Admin login successful - Username: " + username + 
                          " - Time: " + new java.util.Date());

        response.sendRedirect("adminHome.jsp");

    } else {
        // Invalid credentials
        System.out.println("Admin login failed - Username: " + username + 
                          " - Time: " + new java.util.Date() + 
                          " - IP: " + request.getRemoteAddr());

        response.sendRedirect("adminLogin.html?error=invalid");
    }

} catch (Exception e) {
    System.out.println("Error in admin login: " + e.getMessage());
    e.printStackTrace();
    response.sendRedirect("adminLogin.html?error=system");
}
%>