<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Tap Delivery | Login</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    overflow:hidden;
}

/* Background Video */

.bg-video{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
    z-index:-2;
}

/* Dark Overlay */

.overlay{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,.45);
    z-index:-1;
}

/* Center */

.container{
    width:100%;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* Login Card */

.login-box{

    width:430px;

    padding:40px;

    border-radius:22px;

    background:rgba(255,255,255,.18);

    backdrop-filter:blur(18px);

    border:1px solid rgba(255,255,255,.25);

    box-shadow:0 20px 45px rgba(0,0,0,.35);

}

/* Logo */

.logo{

    text-align:center;

    font-size:36px;

    font-weight:700;

    color:white;

    margin-bottom:5px;

}

/* Subtitle */

.subtitle{

    text-align:center;

    color:white;

    margin-bottom:30px;

    font-size:15px;

}

/* Input */

.input-box{

    margin-bottom:18px;

}

.input-box input{

    width:100%;

    padding:15px;

    border:none;

    outline:none;

    border-radius:12px;

    background:rgba(255,255,255,.95);

    font-size:15px;

    transition:.3s;

}

.input-box input:focus{

    transform:scale(1.02);

    box-shadow:0 0 10px rgba(252,128,25,.6);

}

/* Button */

button{

    width:100%;

    padding:15px;

    margin-top:10px;

    border:none;

    border-radius:12px;

    background:#FC8019;

    color:white;

    font-size:17px;

    font-weight:600;

    cursor:pointer;

    transition:.3s;

}

button:hover{

    background:#e36d0b;

    transform:translateY(-2px);

}

/* Error */

.error{

    background:#e53935;

    color:white;

    text-align:center;

    padding:12px;

    border-radius:10px;

    margin-bottom:20px;

}

/* Bottom */

.bottom{

    margin-top:25px;

    text-align:center;

    color:white;

}

.bottom a{

    color:#FFD27A;

    text-decoration:none;

    font-weight:600;

}

.bottom a:hover{

    text-decoration:underline;

}

</style>

</head>

<body>

<!-- Background Video -->

<video autoplay muted loop playsinline class="bg-video">

    <source src="<%=request.getContextPath()%>/images/login-bg.mp4.mp4" type="video/mp4">

</video>

<div class="overlay"></div>

<div class="container">

<div class="login-box">

<div class="logo">

🍔 Tap Delivery

</div>

<div class="subtitle">

Login to continue your delicious journey

</div>

<%

String error=request.getParameter("error");

if("invalid".equals(error)){
%>

<div class="error">

Invalid Email or Password

</div>

<%
}

if("empty".equals(error)){
%>

<div class="error">

Please enter Email and Password

</div>

<%
}
%>

<form action="<%=request.getContextPath()%>/login" method="post" autocomplete="off">

<div class="input-box">

<input
type="email"
name="email"
placeholder="Email Address"
autocomplete="off"
required>

</div>

<div class="input-box">

<input
type="password"
name="password"
placeholder="Password"
autocomplete="new-password"
required>

</div>

<button type="submit">

Login

</button>

</form>

<div class="bottom">

Don't have an account?

<a href="register.jsp">

Register

</a>

</div>

</div>

</div>

</body>

</html>