<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Bookstore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header>
    <div class="header-content">
        <a href="${pageContext.request.contextPath}/" class="logo">Book<span>Store</span></a>
        <nav>
            <ul>
                <li><a href="${pageContext.request.contextPath}/books">Browse Books</a></li>
                <%
                    com.example.bookstore.user user = (com.example.bookstore.user) session.getAttribute("user");
                    if (user != null) {
                %>
                <li><a href="${pageContext.request.contextPath}/cart?action=view">Cart</a></li>
                <%
                    if ("admin".equals(user.getRole())) {
                %>
                <li><a href="${pageContext.request.contextPath}/admin/books">Admin</a></li>
                <%
                    }
                %>
                <li><a href="${pageContext.request.contextPath}/user?action=logout">Logout (<%= user.getUsername() %>)</a></li>
                <%
                } else {
                %>
                <li><a href="${pageContext.request.contextPath}/jsp/login.jsp">Login</a></li>
                <li><a href="${pageContext.request.contextPath}/jsp/register.jsp">Register</a></li>
                <%
                    }
                %>
            </ul>
        </nav>
    </div>
</header>

<main>
    <div class="container">
        <div class="hero">
            <h1>Welcome to Online Bookstore</h1>
            <p>Your one-stop shop for all your favorite books!</p>
            <a href="${pageContext.request.contextPath}/books" class="btn btn-primary">Browse Books</a>
            <%
                if (user == null) {
            %>
            <a href="${pageContext.request.contextPath}/jsp/register.jsp" class="btn btn-success">Register Now</a>
            <%
                }
            %>
        </div>

        <div class="features">
            <div class="feature-card">
                <div class="feature-icon">&#128218;</div>
                <h3>Wide Selection</h3>
                <p>Choose from thousands of books across all genres</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">&#128666;</div>
                <h3>Fast Delivery</h3>
                <p>Get your books delivered to your doorstep</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">&#128176;</div>
                <h3>Best Prices</h3>
                <p>Enjoy competitive prices on all books</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">&#128274;</div>
                <h3>Secure Shopping</h3>
                <p>Safe and secure payment processing</p>
            </div>
        </div>

        <div class="card mt-20">
            <h2>Featured Books</h2>
            <p>Check out our latest arrivals and popular titles!</p>
            <a href="${pageContext.request.contextPath}/books" class="btn btn-primary mt-20">View All Books</a>
        </div>
    </div>
</main>

<footer>
    <div class="container">
        <p>&copy; 2026 Online Bookstore. All rights reserved. HOST: DEBARGHA PAL </p>
    </div>
</footer>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>