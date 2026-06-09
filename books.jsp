<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<%@ page import="com.example.bookstore.*"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Books - Online Bookstore</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }

        .header {
            background-color: #333333;
            padding: 15px 20px;
        }

        .header-content {
            max-width: 1100px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
        }

        .brand {
            font-size: 22px;
            font-weight: bold;
            color: #ffffff;
        }

        .nav a {
            color: #ffffff;
            text-decoration: none;
            margin-left: 20px;
        }

        .nav a:hover {
            text-decoration: underline;
        }

        .container {
            max-width: 1100px;
            margin: 30px auto;
            padding: 25px;
            background-color: #ffffff;
            border-radius: 8px;
        }

        h1 {
            color: #333333;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #666666;
            margin-bottom: 25px;
        }

        .books-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 20px;
        }

        .book-card {
            border: 1px solid #dddddd;
            padding: 20px;
            border-radius: 8px;
            background-color: #ffffff;
            transition: box-shadow 0.3s;
        }

        .book-card:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .book-title {
            font-size: 16px;
            font-weight: bold;
            color: #333333;
            margin-bottom: 8px;
        }

        .book-author {
            font-size: 14px;
            color: #666666;
            margin-bottom: 12px;
        }

        .book-price {
            font-size: 20px;
            font-weight: bold;
            color: #28a745;
        }

        .book-stock {
            font-size: 13px;
            margin-top: 10px;
        }

        .stock-available {
            color: #28a745;
        }

        .stock-out {
            color: #dc3545;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-state p {
            font-size: 18px;
            color: #666666;
            margin-bottom: 15px;
        }

        .empty-state a {
            color: #007bff;
            text-decoration: none;
        }

        .empty-state a:hover {
            text-decoration: underline;
        }

        .error-message {
            background-color: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<div class="header">
    <div class="header-content">
        <div class="brand">Online Bookstore</div>
        <div class="nav">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/books">Books</a>
        </div>
    </div>
</div>

<div class="container">
    <h1>All Books</h1>
    <p class="subtitle">Browse our collection of books</p>

    <%
        // Initialize variables
        List<String[]> bookList = new ArrayList<>();
        String errorMessage = null;

        try {
            // Get database connection and query
            Connection conn = DBUtil.getConnection();
            String sql = "SELECT books_id, title, author, price, stock FROM books ORDER BY books_id DESC";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            ResultSet rs = pstmt.executeQuery();

            // Get all books
            while (rs.next()) {
                String[] book = new String[5];
                book[0] = rs.getString("books_id");
                book[1] = rs.getString("title");
                book[2] = rs.getString("author");
                book[3] = rs.getString("price");
                book[4] = rs.getString("stock");
                bookList.add(book);
            }

            // Close resources
            rs.close();
            pstmt.close();
            conn.close();

            System.out.println("books.jsp: Found " + bookList.size() + " books");

        } catch (Exception e) {
            errorMessage = "Error loading books: " + e.getMessage();
            System.out.println("books.jsp Error: " + e.getMessage());
            e.printStackTrace();
        }

        // Show error if exists
        if (errorMessage != null) {
    %>
    <div class="error-message">
        <%= errorMessage %>
    </div>
    <%
        }

        // Show books if available
        if (bookList.isEmpty()) {
    %>
    <div class="empty-state">
        <p>No books available in the store.</p>
        <p>Add books from <a href="${pageContext.request.contextPath}/admin">Admin Panel</a></p>
    </div>
    <%
    } else {
    %>
    <div class="books-grid">
        <%
            for (String[] book : bookList) {
                int stock = 0;
                try {
                    stock = Integer.parseInt(book[4]);
                } catch (Exception e) {
                    stock = 0;
                }
        %>
        <div class="book-card">
            <div class="book-title"><%= book[1] %></div>
            <div class="book-author">by <%= book[2] %></div>
            <div class="book-price">$<%= book[3] %></div>
            <div class="book-stock <%= stock > 0 ? "stock-available" : "stock-out" %>">
                <%= stock > 0 ? "In Stock (" + stock + ")" : "Out of Stock" %>
            </div>
        </div>
        <%
            }
        %>
    </div>
    <%
        }
    %>
</div>
</body>
</html>