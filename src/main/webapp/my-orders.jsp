<%@ include file="navbar.jsp" %>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.tap.model.Order"%>
<%@ page import="com.tap.model.OrderItem"%>

<%
    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    if (orders == null) {
        orders = new ArrayList<>();
    }
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Orders</title>

<style>

* {
    box-sizing: border-box;
}

body {

    margin: 0;

    font-family: Arial, sans-serif;

    background: #f7f7f7;

}


/* PAGE HEADER */

.page-header {

    text-align: center;

    padding: 35px 20px 20px;

}

.page-header h1 {

    margin: 0;

    color: #333;

    font-size: 32px;

}

.page-header p {

    color: #777;

    margin-top: 8px;

}


/* MAIN CONTAINER */

.orders-container {

    width: 90%;

    max-width: 1000px;

    margin: 20px auto 50px;

}


/* ORDER CARD */

.order-card {

    background: white;

    border-radius: 15px;

    margin-bottom: 25px;

    padding: 25px;

    box-shadow: 0 5px 18px rgba(0,0,0,0.10);

    transition: 0.3s;

}

.order-card:hover {

    transform: translateY(-3px);

    box-shadow: 0 8px 25px rgba(0,0,0,0.15);

}


/* ORDER TOP */

.order-top {

    display: flex;

    justify-content: space-between;

    align-items: center;

    padding-bottom: 15px;

    border-bottom: 1px solid #eee;

}

.order-date {

    color: #777;

    font-size: 14px;

}

.status {

    background: #e8f5e9;

    color: #2e7d32;

    padding: 7px 14px;

    border-radius: 20px;

    font-size: 13px;

    font-weight: bold;

}


/* ITEMS */

.items-title {

    margin-top: 20px;

    margin-bottom: 12px;

    font-size: 18px;

    color: #333;

}

.item-row {

    display: flex;

    justify-content: space-between;

    align-items: center;

    padding: 13px 0;

    border-bottom: 1px solid #f0f0f0;

}

.item-name {

    font-weight: bold;

    color: #333;

}

.item-details {

    color: #777;

    font-size: 14px;

    margin-top: 5px;

}

.item-price {

    font-weight: bold;

    color: #333;

}


/* TOTAL */

.order-bottom {

    display: flex;

    justify-content: flex-end;

    align-items: center;

    margin-top: 20px;

    padding-top: 15px;

    border-top: 1px solid #eee;

}

.total-label {

    font-size: 18px;

    font-weight: bold;

    color: #333;

}

.total-price {

    font-size: 22px;

    font-weight: bold;

    color: #FC8019;

    margin-left: 10px;

}


/* EMPTY */

.empty {

    text-align: center;

    padding: 70px 20px;

    color: #777;

    font-size: 18px;

}

.btn {

    display: inline-block;

    margin-top: 20px;

    padding: 12px 25px;

    background: #FC8019;

    color: white;

    text-decoration: none;

    border-radius: 25px;

    font-weight: bold;

}

.btn:hover {

    background: #e76f00;

}


/* RESPONSIVE */

@media(max-width:600px) {

    .order-top {

        flex-direction: column;

        align-items: flex-start;

        gap: 10px;

    }

    .item-row {

        flex-direction: column;

        align-items: flex-start;

        gap: 8px;

    }

    .order-bottom {

        justify-content: flex-start;

    }

}

</style>

</head>


<body>


<div class="page-header">

    <h1>🧾 My Orders</h1>

    <p>View your previous orders and ordered items</p>

</div>


<div class="orders-container">


<%

if (orders.isEmpty()) {

%>


    <div class="empty">

        😕 You have not placed any orders yet.

        <br>

        <a href="<%=request.getContextPath()%>/restaurants"
           class="btn">

            Start Ordering

        </a>

    </div>


<%

} else {


    for (Order order : orders) {

%>


    <div class="order-card">


        <!-- DATE AND STATUS -->

        <div class="order-top">

            <div class="order-date">

                📅

                <%= order.getOrderDate() != null
                    ? order.getOrderDate()
                    : "Date unavailable" %>

            </div>


            <div class="status">

                <%= order.getStatus() %>

            </div>

        </div>


        <!-- ORDERED ITEMS -->

        <div class="items-title">

            🍽️ Ordered Items

        </div>


<%

        List<OrderItem> items = order.getItems();


        if (items != null && !items.isEmpty()) {


            for (OrderItem item : items) {

%>


        <div class="item-row">


            <div>

                <div class="item-name">

                    <%= item.getItemName() %>

                </div>


                <div class="item-details">

                    Quantity:

                    <%= item.getQuantity() %>

                    × ₹<%= item.getPrice() %>

                </div>

            </div>


            <div class="item-price">

                ₹<%= item.getQuantity() * item.getPrice() %>

            </div>


        </div>


<%

            }


        } else {

%>


        <p style="color:#777;">

            No item details available.

        </p>


<%

        }

%>


        <!-- TOTAL -->

        <div class="order-bottom">

            <span class="total-label">

                Total Amount:

            </span>


            <span class="total-price">

                ₹<%= order.getTotalAmount() %>

            </span>

        </div>


    </div>


<%

    }

}

%>


</div>


</body>

</html>