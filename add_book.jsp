<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Book</title>
    <style>
        body { font-family: Arial; background: #f5f5f5; padding: 20px; }
        .container { max-width: 400px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        h1 { margin-top: 0; }
        label { display: block; margin-top: 10px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; margin-top: 5px; border: 1px solid #ccc; }
        .btn { margin-top: 15px; padding: 10px 20px; background: #28a745; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
<div class="container">
    <h1>Add New Book</h1>

    <form action="${pageContext.request.contextPath}/admin" method="post">
        <input type="hidden" name="action" value="save">

        <label>Title:</label>
        <input type="text" name="title" required>

        <label>Author:</label>
        <input type="text" name="author" required>

        <label>Price ($):</label>
        <input type="number" name="price" step="0.01" required>

        <label>Stock:</label>
        <input type="number" name="stock" value="0" required>

        <label>Description:</label>
        <textarea name="description"></textarea>

        <button type="submit" class="btn">Add Book</button>
    </form>

    <p><a href="${pageContext.request.contextPath}/admin">Back to Dashboard</a></p>
</div>
</body>
</html>