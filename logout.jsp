<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
/**
 * Logout JSP - Handles admin logout and session cleanup
 */

String adminUsername = (String) session.getAttribute("adminUsername");
java.util.Date loginTime = (java.util.Date) session.getAttribute("loginTime");

if (adminUsername != null) {
    System.out.println("Admin logout - Username: " + adminUsername + 
                      " - Logout Time: " + new java.util.Date());
}

// Invalidate the session
session.invalidate();

// Clear any cached data
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);

// Redirect to home page
response.sendRedirect("index.jsp");
%>