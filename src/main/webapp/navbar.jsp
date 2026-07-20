<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String ctx = request.getContextPath();

String userName = (String) session.getAttribute("userName");
String userEmail = (String) session.getAttribute("userEmail");
%>

<style>

.navbar {
    height: 60px;
    background: #fc8019;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 30px;
    color: white;
    font-family: Arial;
    font-weight: bold;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 20px;
    font-size: 15px;
}

.navbar .profile-icon {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    background: white;
    color: #FC8019;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 20px;
    font-weight: bold;
    text-decoration: none;
}

.navbar a:hover {
    text-decoration: underline;
}

</style>

<div class="navbar">

    <div style="font-size:20px;">
        🍽 Tap Delivery
    </div>

    <div style="display:flex; align-items:center; gap:20px;">

        <!-- HOME NOW REDIRECTS TO index.jsp -->
        <a href="<%=ctx%>/index.jsp">Home</a>

        <a href="<%=ctx%>/cart">Cart</a>

        <a href="<%=ctx%>/myOrders">Orders</a>

        <a href="<%=ctx%>/register.jsp">Register</a>

        <%
            if (userName != null && userEmail != null) {
        %>

            <a href="<%=ctx%>/profile" class="profile-icon">
                <%= userName.substring(0,1).toUpperCase() %>
            </a>

        <%
            }
        %>

    </div>

</div>