<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.bookstore.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - Online Bookstore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1000px;
            margin: 20px auto;
            padding: 20px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            margin-bottom: 20px;
        }
        .cart-table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        .cart-table th {
            background: #007bff;
            color: #fff;
            padding: 12px;
            text-align: left;
        }
        .cart-table td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }
        .cart-table tr:hover {
            background: #f9f9f9;
        }
        .book-title {
            font-weight: bold;
            color: #333;
        }
        .book-author {
            color: #666;
            font-size: 14px;
        }
        .price {
            color: #28a745;
            font-weight: bold;
        }
        .quantity {
            width: 60px;
            padding: 5px;
            text-align: center;
        }
        .item-total {
            font-weight: bold;
            color: #28a745;
        }
        .btn {
            display: inline-block;
            padding: 8px 16px;
            background: #007bff;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            font-size: 14px;
        }
        .btn:hover {
            background: #0056b3;
        }
        .btn-danger {
            background: #dc3545;
            color: #fff;
        }
        .btn-danger:hover {
            background: #c82333;
        }
        .btn-success {
            background: #28a745;
        }
        .btn-success:hover {
            background: #218838;
        }
        .btn-secondary {
            background: #6c757d;
        }
        .btn-secondary:hover {
            background: #545b62;
        }
        .cart-summary {
            margin-top: 20px;
            text-align: right;
            padding: 20px;
            background: #f9f9f9;
            border-radius: 8px;
        }
        .cart-total {
            font-size: 24px;
            font-weight: bold;
            color: #28a745;
        }
        .cart-actions {
            margin-top: 20px;
            text-align: right;
        }
        .cart-actions a,
        .cart-actions button {
            margin-left: 10px;
        }
        .empty-cart {
            text-align: center;
            padding: 60px 20px;
        }
        .empty-cart p {
            font-size: 18px;
            color: #666;
            margin-bottom: 20px;
        }
        .success {
            background: #d4edda;
            color: #155724;
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
<jsp:include page="/jsp/header.jsp" />

<div class="container">
    <h1>Shopping Cart</h1>

    <% if (request.getAttribute("success") != null) { %>
    <div class="success">${success}</div>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error">${error}</div>
    <% } %>

    <%
        List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
        Double cartTotal = (Double) request.getAttribute("cartTotal");

        if (cartTotal == null) {
            cartTotal = 0.0;
        }
    %>

    <% if (cartItems == null || cartItems.isEmpty()) { %>
    <div class="empty-cart">
        <p>Your cart is currently empty!</p>
        <a href="${pageContext.request.contextPath}/books" class="btn">Browse Books</a>
    </div>
    <% } else { %>

    <table class="cart-table">
        <thead>
        <tr>
            <th>Book</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Total</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <% for (CartItem item : cartItems) { %>
        <tr>
            <td>
                <div class="book-title"><%= item.getBook().getTitle() %></div>
                <div class="book-author">by <%= item.getBook().getAuthor() %></div>
            </td>
            <td class="price">$<%= String.format("%.2f", item.getBook().getPrice()) %></td>
            <td><%= item.getQuantity() %></td>
            <td class="item-total">$<%= String.format("%.2f", item.getBook().getPrice() * item.getQuantity()) %></td>
            <td>
                <a href="${pageContext.request.contextPath}/cart?action=remove&cartId=<%= item.getCartId() %>"
                   class="btn btn-danger"
                   onclick="return confirm('Remove this item from cart?')">Remove</a>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>

    <div class="cart-summary">
        <div class="cart-total">
            Total: $<%= String.format("%.2f", cartTotal) %>
        </div>
    </div>

    <div class="cart-actions">
        <a href="${pageContext.request.contextPath}/books" class="btn btn-secondary">Continue Shopping</a>
        <a href="${pageContext.request.contextPath}/cart?action=clear"
           class="btn btn-danger"
           onclick="return confirm('Clear your entire cart?')">Clear Cart</a>
        <form action="${pageContext.request.contextPath}/cart" method="post" style="display:inline;">
            <input type="hidden" name="action" value="checkout">
            <button type="submit" class="btn btn-success">Place Order</button>
        </form>
    </div>

    <% } %>
</div>

<jsp:include page="/jsp/footer.jsp" />
</body>
</html>