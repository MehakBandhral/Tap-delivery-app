<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Order"%>

<%
    Order order = (Order) request.getAttribute("order");
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Order Success</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial,sans-serif;
        }

        body{

            min-height:100vh;

            display:flex;

            justify-content:center;

            align-items:center;

            background:linear-gradient(
                135deg,
                #fff7ed,
                #fffaf5,
                #f0fff4
            );

            overflow:hidden;

            position:relative;

        }

        /* CONFETTI */

        .confetti{

            position:absolute;

            width:10px;

            height:10px;

            animation:fall 5s linear infinite;

            opacity:0.9;

        }

        .confetti:nth-child(1){
            left:10%;
            background:#fc8019;
            animation-delay:0s;
        }

        .confetti:nth-child(2){
            left:25%;
            background:#008000;
            animation-delay:1s;
        }

        .confetti:nth-child(3){
            left:40%;
            background:#ffd700;
            animation-delay:2s;
        }

        .confetti:nth-child(4){
            left:60%;
            background:#fc8019;
            animation-delay:0.5s;
        }

        .confetti:nth-child(5){
            left:75%;
            background:#008000;
            animation-delay:1.5s;
        }

        .confetti:nth-child(6){
            left:90%;
            background:#ffd700;
            animation-delay:2.5s;
        }

        @keyframes fall{

            0%{
                top:-20px;
                transform:rotate(0deg);
            }

            100%{
                top:110%;
                transform:rotate(360deg);
            }

        }

        /* MAIN CARD */

        .success-card{

            width:500px;

            background:white;

            padding:40px 45px;

            border-radius:25px;

            text-align:center;

            box-shadow:
                0 15px 45px rgba(0,0,0,0.12);

            position:relative;

            z-index:2;

            animation:appear 0.8s ease;

        }

        @keyframes appear{

            from{

                opacity:0;

                transform:translateY(30px) scale(0.95);

            }

            to{

                opacity:1;

                transform:translateY(0) scale(1);

            }

        }

        /* CELEBRATION ICON */

        .celebration{

            font-size:55px;

            margin-bottom:12px;

            animation:bounce 1.5s infinite;

        }

        @keyframes bounce{

            0%,100%{
                transform:translateY(0);
            }

            50%{
                transform:translateY(-8px);
            }

        }

        /* CHECKMARK */

        .check-circle{

            width:85px;

            height:85px;

            background:#008000;

            border-radius:50%;

            margin:0 auto 20px;

            display:flex;

            align-items:center;

            justify-content:center;

            color:white;

            font-size:50px;

            font-weight:bold;

            box-shadow:0 8px 20px rgba(0,128,0,0.25);

            animation:pop 0.8s ease;

        }

        @keyframes pop{

            0%{
                transform:scale(0);
            }

            70%{
                transform:scale(1.15);
            }

            100%{
                transform:scale(1);
            }

        }

        /* HEADING */

        h1{

            color:#222;

            font-size:32px;

            margin-bottom:10px;

        }

        .message{

            color:#777;

            font-size:16px;

            margin-bottom:28px;

        }

        /* ORDER DETAILS */

        .order-details{

            background:#f8fff8;

            border:1px solid #d8efd8;

            border-radius:15px;

            padding:20px;

            margin-bottom:25px;

        }

        .detail-row{

            display:flex;

            justify-content:space-between;

            align-items:center;

            padding:10px 0;

            border-bottom:1px solid #e8f2e8;

            font-size:16px;

        }

        .detail-row:last-child{

            border-bottom:none;

        }

        .detail-row span:first-child{

            color:#666;

        }

        .detail-row span:last-child{

            font-weight:bold;

            color:#222;

        }

        .status{

            color:#008000 !important;

            font-weight:bold;

        }

        /* BUTTONS */

        .buttons{

            display:flex;

            flex-direction:column;

            gap:12px;

        }

        .btn{

            display:block;

            padding:13px 20px;

            border-radius:8px;

            text-decoration:none;

            font-size:16px;

            font-weight:bold;

            transition:0.3s;

        }

        .orders-btn{

            background:#fc8019;

            color:white;

        }

        .orders-btn:hover{

            background:#e96f0c;

            transform:translateY(-2px);

        }

        .shopping-btn{

            background:#008000;

            color:white;

        }

        .shopping-btn:hover{

            background:#006b00;

            transform:translateY(-2px);

        }

        .bottom-message{

            margin-top:22px;

            color:#777;

            font-size:14px;

        }

        /* RESPONSIVE */

        @media(max-width:600px){

            .success-card{

                width:90%;

                padding:30px 20px;

            }

            h1{

                font-size:26px;

            }

        }

    </style>

</head>

<body>

    <!-- CONFETTI -->

    <div class="confetti"></div>
    <div class="confetti"></div>
    <div class="confetti"></div>
    <div class="confetti"></div>
    <div class="confetti"></div>
    <div class="confetti"></div>


    <!-- SUCCESS CARD -->

    <div class="success-card">

        <div class="celebration">
            🎉 ✨ 🎊
        </div>


        <div class="check-circle">
            ✓
        </div>


        <h1>
            Order Placed Successfully!
        </h1>


        <p class="message">
            Yay! Your delicious order has been successfully placed.
        </p>


        <!-- ORDER DETAILS -->

        <div class="order-details">

            <div class="detail-row">

                <span>
                    <b>Order ID</b>
                </span>

                <span>
                    <%= order.getOrderId() %>
                </span>

            </div>


            <div class="detail-row">

                <span>
                    <b>Total Amount</b>
                </span>

                <span>
                    ₹<%= order.getTotalAmount() %>
                </span>

            </div>


            <div class="detail-row">

                <span>
                    <b>Status</b>
                </span>

                <span class="status">
                    <%= order.getStatus() %>
                </span>

            </div>

        </div>


        <!-- BUTTONS -->

        <div class="buttons">

            <a class="btn orders-btn" href="myOrders">
                View My Orders
            </a>


            <a class="btn shopping-btn" href="restaurants">
                Continue Shopping
            </a>

        </div>


        <div class="bottom-message">

            Thank you for ordering with Tap Delivery! 🍔

        </div>

    </div>

</body>

</html>