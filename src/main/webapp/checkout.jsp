<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Cart"%>
<%@ page import="com.tap.model.CartItem"%>
<%@ page import="java.util.Collection"%>

<%
    Cart cart = (Cart) session.getAttribute("cart");

    if(cart==null || cart.getItems()==null || cart.getItems().isEmpty()){
%>

<h2 style="text-align:center;margin-top:60px;">
    Your Cart is Empty
</h2>

<div style="text-align:center;margin-top:20px;">
    <a href="restaurant">Continue Shopping</a>
</div>

<%
        return;
    }

    Collection<CartItem> items = cart.getItems();
    double total = 0;
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Checkout</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{

background:#FFF8F2;

padding:40px;

}

.main{

width:95%;

margin:auto;

}

.heading{

text-align:center;

margin-bottom:35px;

}

.heading h1{

color:#FC8019;

font-size:34px;

}

.heading p{

color:#666;

margin-top:8px;

font-size:15px;

}

.container{

display:flex;

gap:30px;

align-items:flex-start;

}

.left{

width:60%;

background:white;

padding:30px;

border-radius:15px;

box-shadow:0 8px 25px rgba(0,0,0,.08);

}

.right{

width:40%;

background:white;

padding:25px;

border-radius:15px;

box-shadow:0 8px 25px rgba(0,0,0,.08);

position:sticky;

top:20px;

}

.section-title{

font-size:24px;

font-weight:600;

color:#FC8019;

margin-bottom:20px;

padding-bottom:10px;

border-bottom:2px solid #FFE0C2;

}

label{

display:block;

font-weight:500;

margin-top:18px;

margin-bottom:8px;

color:#444;

}

input[type=text],

textarea{

width:100%;

padding:13px;

border:1px solid #ddd;

border-radius:10px;

font-size:15px;

outline:none;

transition:.3s;

}

input[type=text]:focus,

textarea:focus{

border-color:#FC8019;

box-shadow:0 0 6px rgba(252,128,25,.25);

}

textarea{

resize:none;

}

.payment{

margin-top:15px;

}

.payment label{

display:flex;

align-items:center;

gap:10px;

font-weight:400;

margin-bottom:12px;

cursor:pointer;

}

table{

width:100%;

border-collapse:collapse;

margin-top:20px;

}

th{

background:#FC8019;

color:white;

padding:14px;

font-weight:500;

}

td{

padding:14px;

text-align:center;

border-bottom:1px solid #eee;

}

.item-img{

width:60px;

height:60px;

border-radius:10px;

object-fit:cover;

margin-bottom:5px;

}

.summary{

margin-top:25px;

padding-top:20px;

border-top:2px dashed #ddd;

}

.row{

display:flex;

justify-content:space-between;

margin:12px 0;

font-size:16px;

}

.total{

font-size:22px;

font-weight:bold;

color:#FC8019;

border-top:2px solid #ddd;

padding-top:18px;

margin-top:18px;

}

.place-btn{

width:100%;

margin-top:30px;

padding:16px;

background:#FC8019;

color:white;

font-size:18px;

font-weight:600;

border:none;

border-radius:12px;

cursor:pointer;

transition:.3s;

}

.place-btn:hover{

background:#e46f0b;

transform:translateY(-2px);

}

@media(max-width:900px){

.container{

flex-direction:column;

}

.left,

.right{

width:100%;

}

.right{

position:static;

}

}

</style>

</head>

<body>

<div class="main">

<div class="heading">

<h1>Checkout</h1>

<p>Complete your order and enjoy your delicious meal.</p>

</div>

<form action="placeOrder" method="post">

<div class="container">

<!-- LEFT SIDE -->

<div class="left">

    <div class="section-title">
        🚚 Delivery Details
    </div>

    <label>Full Name</label>
    <input
        type="text"
        name="customerName"
        placeholder="Enter your full name"
        required>

    <label>Phone Number</label>
    <input
        type="text"
        name="phone"
        maxlength="10"
        placeholder="Enter your phone number"
        required>

    <label>Delivery Address</label>

    <textarea
        name="address"
        rows="4"
        placeholder="House No., Street, Area..."
        required></textarea>

    <label>Landmark</label>

    <input
        type="text"
        name="landmark"
        placeholder="Nearby landmark">

    <label>City</label>

    <input
        type="text"
        name="city"
        placeholder="Enter your city"
        required>

    <label>Pincode</label>

    <input
        type="text"
        name="pincode"
        maxlength="6"
        placeholder="6-digit pincode"
        required>

    <label>Payment Method</label>

    <div class="payment">

        <label>
            <input
                type="radio"
                name="paymentMode"
                value="Cash on Delivery"
                checked>

            💵 Cash on Delivery
        </label>

        <label>
            <input
                type="radio"
                name="paymentMode"
                value="UPI">

            📱 UPI
        </label>

        <label>
            <input
                type="radio"
                name="paymentMode"
                value="Card">

            💳 Debit / Credit Card
        </label>

    </div>

    <label>Special Instructions</label>

    <textarea
        name="instructions"
        rows="3"
        placeholder="Example: Less spicy, call before delivery, don't ring the bell etc."></textarea>

</div>
<!-- RIGHT SIDE -->

<div class="right">

    <div class="section-title">
        🛒 Order Summary
    </div>

<%

for(CartItem item : items){

    double subTotal = item.getPrice() * item.getQuantity();

    total += subTotal;

%>

    <div style="display:flex;align-items:center;margin-bottom:18px;">

        <img
            src="<%= item.getImagePath() %>"
            class="item-img">

        <div style="margin-left:15px;width:100%;">

            <div style="font-weight:600;font-size:16px;">
                <%= item.getItemName() %>
            </div>

            <div style="color:#777;font-size:14px;margin-top:5px;">
                ₹ <%= item.getPrice() %> × <%= item.getQuantity() %>
            </div>

        </div>

        <div style="font-weight:bold;color:#FC8019;">
            ₹ <%= subTotal %>
        </div>

    </div>

<%

}

%>

<div class="summary">

    <div class="row">

        <span>Items Total</span>

        <span>₹ <%= total %></span>

    </div>

    <div class="row">

        <span>Delivery Fee</span>

        <span style="color:green;">FREE</span>

    </div>

    <div class="row">

        <span>Platform Fee</span>

        <span>₹ 10</span>

    </div>

    <div class="row total">

        <span>Grand Total</span>

        <span>₹ <%= total + 10 %></span>

    </div>

</div>

<button type="submit" class="place-btn">

    🛒 Place Order

</button>

</div>
</div>      <!-- container -->

</form>

</div>      <!-- main -->

</body>

</html>