<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Order"%>
<%@ page import="com.tap.model.OrderItem"%>
<%@ page import="java.util.List"%>

<%
    Order order = (Order) request.getAttribute("order");
    List<OrderItem> items = (List<OrderItem>) request.getAttribute("items");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Details</title>

    <style>
        body { font-family: Arial; background: #f5f5f5; }
        .box { width: 70%; margin: auto; background: white; padding: 20px; margin-top: 30px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; border: 1px solid #ddd; text-align: center; }
        th { background: #4CAF50; color: white; }
    </style>
</head>

<body>

<div class="box">

<h2>Order Details</h2>

<p><b>Order ID:</b> <%= order.getOrderId() %></p>
<p><b>Status:</b> <%= order.getStatus() %></p>
<p><b>Date:</b> <%= order.getOrderDate() %></p>

<table>
    <tr>
        <th>Item</th>
        <th>Price</th>
        <th>Quantity</th>
        <th>Total</th>
    </tr>

<%
    for (OrderItem item : items) {
%>

    <tr>
        <td><%= item.getItemName() %></td>
        <td>₹<%= item.getPrice() %></td>
        <td><%= item.getQuantity() %></td>
        <td>₹<%= item.getPrice() * item.getQuantity() %></td>
    </tr>

<%
    }
%>

</table>

</div>

</body>
</html>