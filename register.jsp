<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Online Bookstore</title>
    <style>
        body { font-family: Arial; background: #f5f5f5; margin: 0; padding: 0; }
        .container { max-width: 400px; margin: 100px auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #333; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        .btn { width: 100%; padding: 12px; background: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
        .btn:hover { background: #218838; }
        .error { color: red; margin-bottom: 15px; text-align: center; }
        .links { text-align: center; margin-top: 15px; }
        .links a { color: #007bff; }
    </style>
</head>
<body>
<div class="container">
    <h1>Register</h1>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error">${error}</div>
    <% } %>

    <form action="<%= request.getContextPath() %>/user" method="post">
        <input type="hidden" name="action" value="register">

        <div class="form-group">
            <label>Username:</label>
            <input type="text" name="username" required placeholder="Enter username">
        </div>

        <div class="form-group">
            <label>Email:</label>
            <input type="email" name="email" required placeholder="Enter email">
        </div>

        <div class="form-group">
            <label>Password:</label>
            <input type="password" name="password" required placeholder="Enter password">
        </div>

        <div class="form-group">
            <label>Confirm Password:</label>
            <input type="password" name="confirmPassword" required placeholder="Confirm password">
        </div>

        <button type="submit" class="btn">Register</button>
    </form>

    <div class="links">
        <p>Already have an account? <a href="<%= request.getContextPath() %>/jsp/login.jsp">Login</a></p>
        <p><a href="<%= request.getContextPath() %>/">Back to Home</a></p>
    </div>
</div>
</body>
</html>