<%@ include file="navbar.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.Cart"%>
<%@ page import="com.tap.model.CartItem"%>
<%@ page import="java.util.Collection"%>

<%
Cart cart = (Cart)session.getAttribute("cart");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Cart</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f5f5f5;
}

.heading{
    text-align:center;
    margin:30px 0;
    color:#fc8019;
}

.container{
    width:80%;
    margin:auto;
}

.card{
    background:white;
    padding:20px;
    margin-bottom:25px;
    border-radius:15px;
    box-shadow:0px 2px 10px rgba(0,0,0,0.2);
    display:flex;
    align-items:center;
    gap:30px;
}

.card img{
    width:180px;
    height:130px;
    object-fit:cover;
    border-radius:10px;
}

.details{
    flex:1;
}

.details h2{
    margin-bottom:15px;
}

.price{
    color:green;
    font-size:18px;
    margin-bottom:15px;
}

.quantity{
    display:flex;
    align-items:center;
    gap:20px;
    margin-bottom:15px;
}

.plus,.minus{
    text-decoration:none;
    width:40px;
    height:40px;
    border-radius:50%;
    background:#fc8019;
    color:white;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:24px;
}

.total{
    color:#333;
    font-weight:bold;
    margin-bottom:15px;
}

.remove{
    text-decoration:none;
    background:red;
    color:white;
    padding:10px 18px;
    border-radius:8px;
}

.bill{
    background:white;
    padding:25px;
    border-radius:15px;
    text-align:center;
    box-shadow:0px 2px 10px rgba(0,0,0,0.2);
}

.bill h2{
    color:green;
    margin-bottom:25px;
}

.btn{
    text-decoration:none;
    padding:15px 25px;
    border-radius:10px;
    color:white;
    font-size:16px;
}

.continue{
    background:#fc8019;
}

.checkout{
    background:green;
}

.empty{
    text-align:center;
    margin-top:100px;
}

</style>
</head>
<body>

<h1 class="heading">My Cart</h1>

<div class="container">

<%
if(cart!=null && !cart.getItems().isEmpty()){

Collection<CartItem> items = cart.getItems();

for(CartItem item : items){
%>

<div class="card">

<img src="<%=item.getImagePath()%>">

<div class="details">

<h2><%=item.getItemName()%></h2>

<div class="price">
₹ <%=item.getPrice()%>
</div>

<div class="quantity">

<a class="minus"
href="cart?action=decrease&menuId=<%=item.getMenuId()%>">
-
</a>

<span><%=item.getQuantity()%></span>

<a class="plus"
href="cart?action=increase&menuId=<%=item.getMenuId()%>">
+
</a>

</div>

<div class="total">
Total : ₹ <%=item.getTotalPrice()%>
</div>

<a class="remove"
href="cart?action=remove&menuId=<%=item.getMenuId()%>">
Remove Item
</a>

</div>

</div>

<%
}
%>

<div class="bill">

<h2>
Grand Total : ₹ <%=cart.getTotalPrice()%>
</h2>

<a href="restaurants" class="btn continue">
Continue Shopping
</a>

&nbsp;&nbsp;&nbsp;

<a href="checkout.jsp" class="btn checkout">
Proceed To Checkout
</a>

</div>

<%
}
else{
%>

<div class="empty">

<h2>Your Cart Is Empty</h2>

<br><br>

<a href="restaurants" class="btn continue">
Browse Restaurants
</a>

</div>

<%
}
%>

</div>

</body>
</html>
```
