<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.example.bookstore.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #333; color: #fff; padding: 15px 20px; display: flex; justify-content: space-between; }
        .header a { color: #fff; text-decoration: none; margin-left: 15px; }
        .container { max-width: 900px; margin: 30px auto; background: #fff; padding: 25px; border-radius: 8px; }
        h1 { margin-bottom: 20px; color: #333; }
        .btn { display: inline-block; padding: 10px 18px; background: #28a745; color: #fff; text-decoration: none; border-radius: 4px; }
        .btn-small { padding: 6px 12px; background: #007bff; color: #fff; text-decoration: none; border-radius: 4px; font-size: 12px; }
        .btn-danger { background: #dc3545; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: left; }
        th { background: #007bff; color: #fff; }
        .price { color: #28a745; font-weight: bold; }
        .msg { background: #d4edda; color: #155724; padding: 12px; border-radius: 4px; margin-bottom: 15px; }
    </style>
</head>
<body>
<div class="header">
    <div>
        <strong>Admin Panel</strong>
    </div>
    <div>
        <a href="${pageContext.request.contextPath}/books">View Site</a>
        <a href="${pageContext.request.contextPath}/admin">Dashboard</a>
    </div>
</div>

<div class="container">
    <h1>Book Management</h1>

    <a href="add_book.jsp" class="btn">+ Add New Book</a>

    <% if (request.getParameter("message") != null) { %>
    <div class="msg">Operation completed successfully!</div>
    <% } %>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<book> books = (List<book>) request.getAttribute("books");
            if (books != null && !books.isEmpty()) {
                for (book b : books) {
        %>
        <tr>
            <td><%= b.getBookId() %></td>
            <td><%= b.getTitle() %></td>
            <td><%= b.getAuthor() %></td>
            <td class="price">$<%= String.format("%.2f", b.getPrice()) %></td>
            <td><%= b.getStock() %></td>
            <td>
                <a href="edit_book.jsp?bookId=<%= b.getBookId() %>" class="btn-small">Edit</a>
            </td>
        </tr>
        <%
            }
        } else {
        %>
        <tr>
            <td colspan="6" style="text-align:center;">No books found. Click "Add New Book" to add one.</td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>