<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.bookstore.*" %>
<%
    book book = (book) request.getAttribute("book");
    if (book == null) {
        // Try to get from parameter
        String bookIdStr = request.getParameter("bookId");
        if (bookIdStr != null && !bookIdStr.isEmpty()) {
            // Will be loaded by servlet
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Book</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #333; color: #fff; padding: 15px 20px; }
        .header a { color: #fff; text-decoration: none; }
        .container { max-width: 450px; margin: 30px auto; background: #fff; padding: 25px; border-radius: 8px; }
        h1 { margin-bottom: 20px; color: #333; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"],
        input[type="number"],
        textarea { width: 100%; padding: 10px; margin-bottom: 15px; border: 1px solid #ccc; border-radius: 4px; font-size: 14px; }
        textarea { height: 80px; resize: vertical; }
        .btn { padding: 10px 20px; background: #007bff; color: #fff; border: none; border-radius: 4px; cursor: pointer; font-size: 14px; }
        .btn-cancel { background: #6c757d; color: #fff; text-decoration: none; padding: 10px 20px; border-radius: 4px; margin-left: 10px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 4px; margin-bottom: 15px; }
    </style>
</head>
<body>
<div class="header">
    <a href="${pageContext.request.contextPath}/admin">&larr; Back to Dashboard</a>
</div>

<div class="container">
    <h1>Edit Book</h1>

    <% if (book == null) { %>
    <div class="error">Book not found!</div>
    <a href="${pageContext.request.contextPath}/admin" class="btn-cancel">Back to Dashboard</a>
    <% } else { %>

    <form method="post" action="${pageContext.request.contextPath}/admin">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="bookId" value="<%= book.getBookId() %>">

        <label>Book Title *</label>
        <input type="text" name="title" value="<%= book.getTitle() %>" required>

        <label>Author *</label>
        <input type="text" name="author" value="<%= book.getAuthor() %>" required>

        <label>Price ($) *</label>
        <input type="number" name="price" step="0.01" value="<%= book.getPrice() %>" required>

        <label>Stock Quantity *</label>
        <input type="number" name="stock" value="<%= book.getStock() %>" required>

        <label>Description</label>
        <textarea name="description"><%= book.getDescription() != null ? book.getDescription() : "" %></textarea>

        <button type="submit" class="btn">Update Book</button>
        <a href="${pageContext.request.contextPath}/admin" class="btn-cancel">Cancel</a>
    </form>

    <% } %>
</div>
</body>
</html>