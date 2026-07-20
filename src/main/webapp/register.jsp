<%@ page contentType="text/html;charset=UTF-8"%>

<%
String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Register</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{

    height:100vh;

    display:flex;

    justify-content:center;

    align-items:center;

    background:url('<%=ctx%>/images/register-bg.jpg') no-repeat center center;

    background-size:cover;

    position:relative;

    overflow:hidden;

}

body::before{

    content:"";

    position:absolute;

    top:0;
    left:0;
    width:100%;
    height:100%;

    background:rgba(0,0,0,.20);

    backdrop-filter:blur(3px);

}

.card{

    position:relative;

    z-index:2;

    width:420px;

    padding:40px;

    border-radius:18px;

    background:rgba(255,255,255,.90);

    box-shadow:0 15px 40px rgba(0,0,0,.35);

}

.logo{

    text-align:center;

    color:#FC8019;

    font-size:34px;

    font-weight:700;

    margin-bottom:10px;

}

.subtitle{

    text-align:center;

    color:#555;

    margin-bottom:30px;

}

.input-box{

    margin-bottom:18px;

}

.input-box input{

    width:100%;

    padding:14px;

    border:1px solid #ddd;

    border-radius:10px;

    outline:none;

    font-size:15px;

    transition:.3s;

}

.input-box input:focus{

    border-color:#FC8019;

    box-shadow:0 0 8px rgba(252,128,25,.35);

}

button{

    width:100%;

    padding:15px;

    border:none;

    border-radius:10px;

    background:#FC8019;

    color:white;

    font-size:17px;

    font-weight:600;

    cursor:pointer;

    transition:.3s;

}

button:hover{

    background:#e56f0d;

}

.bottom{

    text-align:center;

    margin-top:25px;

    color:#555;

}

.bottom a{

    color:#FC8019;

    text-decoration:none;

    font-weight:600;

}

.bottom a:hover{

    text-decoration:underline;

}

</style>

</head>

<body>

<div class="card">

<div class="logo">

Tap Delivery

</div>

<div class="subtitle">

Create your account

</div>

<form action="register" method="post" autocomplete="off">

<div class="input-box">

<input
type="text"
name="name"
placeholder="Full Name"
required>

</div>

<div class="input-box">

<input
type="email"
name="email"
placeholder="Email Address"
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

<div class="input-box">

<input
type="text"
name="phone"
placeholder="Phone Number">

</div>
<button type="submit">

    Create Account

</button>

</form>

<div class="bottom">

    Already have an account?

    <a href="login.jsp">

        Login

    </a>

</div>

</div>

</body>

</html>