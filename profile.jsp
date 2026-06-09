<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.bookstore.*" %>
<%
    user user = (user) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <style>
        body { font-family: Arial; background: #f5f5f5; margin: 0; }
        .container { max-width: 500px; margin: 50px auto; background: white; padding: 25px; border-radius: 8px; }
        h1 { margin-top: 0; color: #333; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        .btn { padding: 10px 20px; background: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .btn:hover { background: #0056b3; }
        .success { background: #d4edda; color: #155724; padding: 10px; border-radius: 4px; margin-bottom: 15px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 4px; margin-bottom: 15px; }
        .info { background: #cce5ff; color: #004085; padding: 10px; border-radius: 4px; margin-bottom: 15px; }
        .links { margin-top: 15px; }
        .links a { color: #007bff; margin-right: 15px; }
    </style>
</head>
<body>
<div class="container">
    <h1>My Profile</h1>

    <% if (request.getAttribute("success") != null) { %>
    <div class="success">${success}</div>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error">${error}</div>
    <% } %>

    <div class="info">
        <strong>Current Info:</strong><br>
        Username: <%= user.getUsername() %><br>
        Email: <%= user.getEmail() %><br>
        Role: <%= user.getRole() %>
    </div>

    <form action="<%= request.getContextPath() %>/user" method="post">
        <input type="hidden" name="action" value="updateProfile">

        <div class="form-group">
            <label>Username:</label>
            <input type="text" name="username" value="<%= user.getUsername() %>" required>
        </div>

        <div class="form-group">
            <label>Current Password (required to change password):</label>
            <input type="password" name="currentPassword">
        </div>

        <div class="form-group">
            <label>New Password (leave blank to keep current):</label>
            <input type="password" name="newPassword">
        </div>

        <button type="submit" class="btn">Update Profile</button>
    </form>

    <div class="links">
        <a href="<%= request.getContextPath() %>/books">Browse Books</a>
        <a href="<%= request.getContextPath() %>/cart">My Cart</a>
        <a href="<%= request.getContextPath() %>/user?action=logout">Logout</a>
    </div>
</div>
</body>
</html>