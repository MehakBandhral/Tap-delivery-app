<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String ctx = request.getContextPath();

    String userName = (String) session.getAttribute("userName");
    String userEmail = (String) session.getAttribute("userEmail");
    String userPhone = (String) session.getAttribute("userPhone");
    String userAddress = (String) session.getAttribute("userAddress");

    if (userName == null) {
        userName = "";
    }

    if (userEmail == null) {
        userEmail = "";
    }

    if (userPhone == null || userPhone.equals("null")) {
        userPhone = "";
    }

    if (userAddress == null || userAddress.equals("null")) {
        userAddress = "";
    }
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Personal Information</title>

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

        .edit-card {

            width: 500px;

            background: white;

            border-radius: 24px;

            padding: 35px;

            box-shadow: 0 12px 35px rgba(0,0,0,0.12);

        }

        .header {

            text-align: center;

            margin-bottom: 30px;

        }

        .header-icon {

            width: 75px;

            height: 75px;

            margin: 0 auto 15px;

            border-radius: 50%;

            background: #fff1e6;

            color: #fc8019;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 35px;

        }

        h1 {

            color: #222;

            font-size: 28px;

            margin-bottom: 8px;

        }

        .subtitle {

            color: #777;

            font-size: 14px;

        }

        .form-group {

            margin-bottom: 20px;

        }

        label {

            display: block;

            margin-bottom: 8px;

            color: #555;

            font-weight: bold;

        }

        input,

        textarea {

            width: 100%;

            padding: 13px;

            border: 1px solid #ddd;

            border-radius: 8px;

            font-size: 15px;

            outline: none;

        }

        input:focus,

        textarea:focus {

            border-color: #fc8019;

        }

        textarea {

            resize: vertical;

            min-height: 80px;

        }

        .buttons {

            display: flex;

            gap: 12px;

            margin-top: 25px;

        }

        .btn {

            flex: 1;

            padding: 14px;

            border-radius: 8px;

            text-align: center;

            text-decoration: none;

            font-weight: bold;

            font-size: 15px;

            cursor: pointer;

            border: none;

        }

        .save-btn {

            background: #fc8019;

            color: white;

        }

        .save-btn:hover {

            background: #e66f0c;

        }

        .cancel-btn {

            background: #eeeeee;

            color: #333;

        }

        .cancel-btn:hover {

            background: #dddddd;

        }

        @media(max-width: 600px) {

            .edit-card {

                width: 100%;

                padding: 25px 20px;

            }

            .buttons {

                flex-direction: column;

            }

        }

    </style>

</head>

<body>


    <div class="edit-card">


        <div class="header">

            <div class="header-icon">

                👤

            </div>

            <h1>Personal Information</h1>

            <p class="subtitle">

                Update your Tap Delivery account details

            </p>

        </div>


        <form action="<%=ctx%>/updateProfile" method="post">


            <div class="form-group">

                <label>Full Name</label>

                <input

                    type="text"

                    name="userName"

                    value="<%= userName %>"

                    required>

            </div>


            <div class="form-group">

                <label>Email</label>

                <input

                    type="email"

                    name="email"

                    value="<%= userEmail %>"

                    required>

            </div>


            <div class="form-group">

                <label>Phone Number</label>

                <input

                    type="tel"

                    name="phone"

                    value="<%= userPhone %>"

                    placeholder="Enter your phone number">

            </div>


            <div class="form-group">

                <label>Address</label>

                <textarea

                    name="address"

                    placeholder="Enter your address"><%= userAddress %></textarea>

            </div>


            <div class="buttons">

                <button type="submit" class="btn save-btn">

                    Save Changes

                </button>


                <a href="<%=ctx%>/profile"

                   class="btn cancel-btn">

                    Cancel

                </a>

            </div>


        </form>


    </div>


</body>

</html>