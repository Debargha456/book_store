<%@ include file="header.jsp" %>

<div class="card">
    <h2 style="color: red;">Oops! Something went wrong</h2>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null && !error.isEmpty()) {
    %>
    <div class="alert alert-error"><%= error %></div>
    <%
        }
    %>

    <div class="mt-20">
        <a href="${pageContext.request.contextPath}/books" class="btn btn-primary">Go to Home</a>
    </div>
</div>

<%@ include file="footer.jsp" %>