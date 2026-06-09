<%@ include file="header.jsp" %>

<div class="card">
    <h2 style="color: green;">Order Placed Successfully!</h2>

    <%
        String success = (String) request.getAttribute("success");
        if (success != null && !success.isEmpty()) {
    %>
    <div class="alert alert-success"><%= success %></div>
    <%
        }
    %>

    <p>Thank you for your order!</p>

    <div class="flex gap-10 mt-20">
        <a href="${pageContext.request.contextPath}/books" class="btn btn-primary">Continue Shopping</a>
        <a href="${pageContext.request.contextPath}/user?action=logout" class="btn btn-secondary">Logout</a>
    </div>
</div>

<%@ include file="footer.jsp" %>