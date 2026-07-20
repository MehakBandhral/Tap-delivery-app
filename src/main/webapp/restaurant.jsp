<%@ include file="navbar.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.tap.model.Restaurant"%>

<%
List<Restaurant> restaurants =
(List<Restaurant>) request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Restaurants</title>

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

/* ================= NAVBAR ================= */

.navbar{
    height:60px;
    background:#fc8019;
    display:flex;
    align-items:center;
    justify-content:space-between;
    padding:0 30px;
    color:white;
    font-weight:bold;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    font-size:15px;
}

/* ================= HERO SECTION ================= */

.hero{
    text-align:center;
    padding:35px 20px 25px;
}

.hero h1{
    font-size:32px;
    color:#222;
    margin-bottom:10px;
}

.hero p{
    color:#777;
    font-size:16px;
}

/* ================= SEARCH BAR ================= */

.search-box{
    display:flex;
    justify-content:center;
    margin:10px auto 25px;
}

.search-box input{
    width:450px;
    padding:14px 20px;
    border:1px solid #ddd;
    border-radius:30px;
    font-size:15px;
    outline:none;
    box-shadow:0 2px 8px rgba(0,0,0,0.08);
}

.search-box input:focus{
    border-color:#fc8019;
}

/* ================= CATEGORY FILTERS ================= */

.categories{
    display:flex;
    justify-content:center;
    gap:12px;
    flex-wrap:wrap;
    margin-bottom:25px;
}

.category{
    padding:9px 18px;
    border-radius:25px;
    background:white;
    border:1px solid #ddd;
    cursor:pointer;
    font-size:14px;
    transition:0.3s;
}

.category:hover{
    background:#fc8019;
    color:white;
    border-color:#fc8019;
}

/* ================= SECTION TITLE ================= */

.section-title{
    width:90%;
    margin:0 auto 20px;
    font-size:24px;
    color:#222;
}

/* ================= RESTAURANT CONTAINER ================= */

.container{
    width:90%;
    margin:auto;
    display:flex;
    flex-wrap:wrap;
    gap:30px;
    justify-content:center;
    padding-bottom:40px;
}

/* ================= RESTAURANT CARD ================= */

.card{
    width:300px;
    background:white;
    border-radius:20px;
    overflow:hidden;
    box-shadow:0 2px 15px rgba(0,0,0,0.15);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-10px);
    box-shadow:0 8px 25px rgba(0,0,0,0.25);
}

.card img{
    width:100%;
    height:200px;
    object-fit:cover;
}

.details{
    padding:15px;
}

.name{
    font-size:22px;
    font-weight:bold;
    margin-bottom:8px;
}

.cuisine{
    color:gray;
    margin-bottom:12px;
}

.bottom{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.rating{
    background:green;
    color:white;
    padding:5px 10px;
    border-radius:8px;
    font-weight:bold;
}

.delivery{
    font-weight:bold;
}

.restaurant-link{
    text-decoration:none;
    color:black;
}

/* ================= RESPONSIVE DESIGN ================= */

@media(max-width:768px){

    .hero h1{
        font-size:26px;
    }

    .search-box input{
        width:90%;
    }

    .section-title{
        text-align:center;
    }

}

</style>

</head>

<body>

<!-- ================= HERO SECTION ================= -->

<div class="hero">

    <h1>Hungry? We've got you covered! 🍔</h1>

    <p>
        Discover delicious food from your favorite restaurants and get it delivered to your doorstep.
    </p>

</div>


<!-- ================= SEARCH BAR ================= -->

<div class="search-box">

    <input
        type="text"
        id="searchInput"
        placeholder="🔍 Search for restaurants or cuisines..."
        onkeyup="searchRestaurants()">

</div>


<!-- ================= CATEGORY FILTERS ================= -->

<div class="categories">

    <div class="category" onclick="filterCategory('All')">
        All
    </div>

    <div class="category" onclick="filterCategory('Pizza')">
        🍕 Pizza
    </div>

    <div class="category" onclick="filterCategory('Burger')">
        🍔 Burgers
    </div>

    <div class="category" onclick="filterCategory('Chicken')">
        🍗 Chicken
    </div>

    <div class="category" onclick="filterCategory('South Indian')">
        🍛 South Indian
    </div>

    <div class="category" onclick="filterCategory('Chinese')">
        🥡 Chinese
    </div>

</div>


<!-- ================= SECTION TITLE ================= -->

<h2 class="section-title">
    🍴 Explore Restaurants Near You
</h2>


<!-- ================= RESTAURANT CARDS ================= -->

<div class="container" id="restaurantContainer">

<%
if(restaurants != null){

    for(Restaurant r : restaurants){
%>

<a class="restaurant-link"
   href="menu?restaurantId=<%=r.getRestaurantId()%>">

<div class="card"
     data-name="<%=r.getName().toLowerCase()%>"
     data-cuisine="<%=r.getCuisineType().toLowerCase()%>">

    <img src="<%=r.getImagePath()%>"
         alt="<%=r.getName()%>">

    <div class="details">

        <div class="name">
            <%=r.getName()%>
        </div>

        <div class="cuisine">
            <%=r.getCuisineType()%>
        </div>

        <div class="bottom">

            <div class="rating">
                ⭐ <%=r.getRating()%>
            </div>

            <div class="delivery">
                🕒 <%=r.getDeliveryTime()%> mins
            </div>

        </div>

    </div>

</div>

</a>

<%
    }

}
%>

</div>


<!-- ================= JAVASCRIPT ================= -->

<script>

function searchRestaurants(){

    let input =
        document.getElementById("searchInput")
        .value
        .toLowerCase();

    let cards =
        document.querySelectorAll(".restaurant-link");

    cards.forEach(function(card){

        let name =
            card.querySelector(".name")
            .innerText
            .toLowerCase();

        let cuisine =
            card.querySelector(".cuisine")
            .innerText
            .toLowerCase();

        if(name.includes(input) || cuisine.includes(input)){

            card.style.display = "block";

        }else{

            card.style.display = "none";

        }

    });

}


function filterCategory(category){

    let cards =
        document.querySelectorAll(".restaurant-link");

    cards.forEach(function(card){

        let cuisine =
            card.querySelector(".cuisine")
            .innerText
            .toLowerCase();

        if(category === "All"){

            card.style.display = "block";

        }
        else if(cuisine.includes(category.toLowerCase())){

            card.style.display = "block";

        }
        else{

            card.style.display = "none";

        }

    });

}

</script>

</body>

</html>