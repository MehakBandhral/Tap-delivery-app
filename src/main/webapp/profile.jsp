<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String ctx = request.getContextPath();

    String userId = String.valueOf(session.getAttribute("userId"));
    String userName = (String) session.getAttribute("userName");
    String userEmail = (String) session.getAttribute("userEmail");
    String userPhone = (String) session.getAttribute("userPhone");

    if (userName == null) {
        userName = "User";
    }

    if (userEmail == null) {
        userEmail = "Not available";
    }

    if (userPhone == null || userPhone.equals("null") || userPhone.trim().isEmpty()) {
        userPhone = "Not added";
    }

    String firstLetter =
        userName.substring(0, 1).toUpperCase();
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Profile</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {

            min-height: 100vh;

            background: #f5f5f5;

            display: flex;

            justify-content: center;

            align-items: center;

            padding: 40px 20px;

        }

        /* MAIN PROFILE CARD */

        .profile-card {

            width: 500px;

            background: white;

            border-radius: 24px;

            overflow: hidden;

            box-shadow: 0 12px 35px rgba(0,0,0,0.12);

        }

        /* PROFILE HEADER */

        .profile-header {

            background: #fc8019;

            color: white;

            text-align: center;

            padding: 40px 20px;

        }

        .profile-icon {

            width: 100px;

            height: 100px;

            background: white;

            color: #fc8019;

            border-radius: 50%;

            display: flex;

            align-items: center;

            justify-content: center;

            margin: 0 auto 20px;

            font-size: 48px;

            font-weight: bold;

            box-shadow: 0 5px 15px rgba(0,0,0,0.15);

        }

        .profile-header h1 {

            font-size: 30px;

            margin-bottom: 8px;

        }

        .profile-header p {

            font-size: 17px;

            opacity: 0.95;

        }

        /* PROFILE MENU */

        .profile-menu {

            padding: 25px 35px 10px;

        }

        .menu-item {

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 17px 5px;

            border-bottom: 1px solid #eeeeee;

            text-decoration: none;

            color: #222;

            transition: 0.3s;

        }

        .menu-item:hover {

            color: #fc8019;

            transform: translateX(5px);

        }

        .menu-left {

            display: flex;

            align-items: center;

            gap: 15px;

            font-size: 16px;

            font-weight: bold;

        }

        .menu-icon {

            font-size: 22px;

            width: 30px;

        }

        .arrow {

            font-size: 22px;

            color: #999;

        }

        /* USER INFORMATION */

        .user-details {

            margin: 20px 35px;

            padding: 5px 0;

        }

        .detail-row {

            display: flex;

            justify-content: space-between;

            align-items: center;

            padding: 17px 0;

            border-bottom: 1px solid #eeeeee;

            font-size: 16px;

        }

        .detail-label {

            color: #777;

            font-weight: bold;

        }

        .detail-value {

            color: #222;

            text-align: right;

            max-width: 250px;

            word-break: break-word;

        }

        /* LOGOUT BUTTON */

        .logout-section {

            padding: 10px 35px 35px;

        }

        .logout-btn {

            display: block;

            width: 100%;

            padding: 15px;

            background: #fc8019;

            color: white;

            text-align: center;

            text-decoration: none;

            border-radius: 10px;

            font-size: 17px;

            font-weight: bold;

            transition: 0.3s;

        }

        .logout-btn:hover {

            background: #e66f0c;

            transform: translateY(-2px);

        }

        /* FOOTER MESSAGE */

        .footer-message {

            text-align: center;

            color: #888;

            font-size: 13px;

            padding-bottom: 25px;

        }

        /* RESPONSIVE */

        @media(max-width: 600px) {

            .profile-card {

                width: 100%;

            }

            .profile-menu,

            .user-details,

            .logout-section {

                padding-left: 22px;

                padding-right: 22px;

                margin-left: 0;

                margin-right: 0;

            }

            .detail-value {

                max-width: 180px;

            }

        }

    </style>

</head>

<body>


    <div class="profile-card">


        <!-- PROFILE HEADER -->

        <div class="profile-header">

            <div class="profile-icon">

                <%= firstLetter %>

            </div>


            <h1>

                <%= userName %>

            </h1>


            <p>

                Tap Delivery Customer

            </p>

        </div>


        <!-- PROFILE MENU -->

        <div class="profile-menu">


            <a href="<%=ctx%>/myOrders" class="menu-item">

                <div class="menu-left">

                    <span class="menu-icon">📦</span>

                    <span>My Orders</span>

                </div>

                <span class="arrow">›</span>

            </a>


            <a href="<%=ctx%>/cart" class="menu-item">

                <div class="menu-left">

                    <span class="menu-icon">🛒</span>

                    <span>My Cart</span>

                </div>

                <span class="arrow">›</span>

            </a>


            <!-- PERSONAL INFORMATION -->

            <a href="<%=ctx%>/editProfile" class="menu-item">

                <div class="menu-left">

                    <span class="menu-icon">👤</span>

                    <span>Personal Information</span>

                </div>

                <span class="arrow">›</span>

            </a>


        </div>


        <!-- USER DETAILS -->

        <div class="user-details">


            <div class="detail-row">

                <span class="detail-label">

                    User ID

                </span>


                <span class="detail-value">

                    <%= userId %>

                </span>

            </div>


            <div class="detail-row">

                <span class="detail-label">

                    Full Name

                </span>


                <span class="detail-value">

                    <%= userName %>

                </span>

            </div>


            <div class="detail-row">

                <span class="detail-label">

                    Email

                </span>


                <span class="detail-value">

                    <%= userEmail %>

                </span>

            </div>


            <div class="detail-row">

                <span class="detail-label">

                    Phone

                </span>


                <span class="detail-value">

                    <%= userPhone %>

                </span>

            </div>


        </div>


        <!-- LOGOUT -->

        <div class="logout-section">

            <a href="<%=ctx%>/logout" class="logout-btn">

                Logout

            </a>

        </div>


        <div class="footer-message">

            🍔 Enjoy delicious food with Tap Delivery!

        </div>


    </div>


</body>

</html>