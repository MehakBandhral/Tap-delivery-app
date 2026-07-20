<%@ include file="navbar.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.tap.model.Menu" %>

<%
List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Menu</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background-color:#f5f5f5;
}

h1{
    text-align:center;
    margin:30px 0;
    color:#fc8019;
}

.container{
    width:90%;
    margin:auto;
    display:flex;
    flex-wrap:wrap;
    justify-content:center;
    gap:25px;
}

.card{
    width:300px;
    background:white;
    border-radius:15px;
    overflow:hidden;
    box-shadow:0px 2px 10px rgba(0,0,0,0.2);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}

.card img{
    width:100%;
    height:200px;
    object-fit:cover;
}

.details{
    padding:15px;
}

.item-name{
    font-size:22px;
    font-weight:bold;
    margin-bottom:10px;
}

.description{
    color:gray;
    margin-bottom:10px;
}

.price{
    color:green;
    font-size:20px;
    font-weight:bold;
    margin-bottom:8px;
}

.rating{
    color:#ff9800;
    font-weight:bold;
    margin-bottom:15px;
}

.add-btn{
    width:100%;
    padding:12px;
    background:#fc8019;
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
}

.add-btn:hover{
    background:#e56f0f;
}

</style>

</head>
<body>

<h1>Menu</h1>

<div class="container">

<%
if(menuList != null){
    for(Menu m : menuList){
%>

<div class="card">

    <img src="<%=m.getImagePath()%>">

    <div class="details">

        <div class="item-name">
            <%=m.getItemName()%>
        </div>

        <div class="description">
            <%=m.getDescription()%>
        </div>

        <div class="price">
            &#8377; <%=m.getPrice()%>
        </div>

        <div class="rating">
            &#11088; <%=m.getRating()%>
        </div>

        <form action="cart" method="post">

            <input type="hidden" name="menuId"
                   value="<%=m.getMenuId()%>">

            <input type="hidden" name="restaurantId"
                   value="<%=m.getRestaurantId()%>">

            <input type="hidden" name="itemName"
                   value="<%=m.getItemName()%>">

            <input type="hidden" name="price"
                   value="<%=m.getPrice()%>">

            <input type="hidden" name="imagePath"
                   value="<%=m.getImagePath()%>">

            <input type="submit"
                   value="Add To Cart"
                   class="add-btn">

        </form>

    </div>

</div>

<%
    }
}
%>

</div>

</body>
</html>