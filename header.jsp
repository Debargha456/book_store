<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String pageTitle = (String) request.getAttribute("pageTitle");
    if (pageTitle == null) pageTitle = "";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %>Online Bookstore</title>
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
    <div class="max-width">
    </div>
</main>
</body>
</html>