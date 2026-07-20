<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Tap Delivery</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<style>

/* =========================
   RESET
========================= */

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins', sans-serif;
}

html{
    scroll-behavior:smooth;
}

body{
    background:#ffffff;
    overflow-x:hidden;
}


/* =========================
   HERO SECTION
========================= */

.hero{
    position:relative;
    width:100%;
    height:100vh;
    overflow:hidden;
}

.hero video{
    position:absolute;
    top:50%;
    left:50%;

    min-width:100%;
    min-height:100%;

    transform:translate(-50%, -50%);

    object-fit:cover;
}

.hero-overlay{
    position:absolute;
    top:0;
    left:0;

    width:100%;
    height:100%;

    background:rgba(0,0,0,0.48);
}

.hero-content{

    position:relative;
    z-index:2;

    height:100%;

    display:flex;
    flex-direction:column;

    justify-content:center;
    align-items:center;

    text-align:center;

    color:white;

    padding:20px;
}

.logo{

    font-size:58px;

    font-weight:800;

    margin-bottom:20px;

}

.hero-content h1{

    font-size:52px;

    line-height:1.3;

    font-weight:700;

    max-width:800px;

}

.hero-content p{

    margin-top:20px;

    font-size:20px;

    font-weight:300;

    letter-spacing:1px;

}

.explore-btn{

    margin-top:40px;

    padding:16px 38px;

    border-radius:30px;

    background:#FC8019;

    color:white;

    text-decoration:none;

    font-size:17px;

    font-weight:600;

    transition:0.3s;

}

.explore-btn:hover{

    background:#e76f00;

    transform:translateY(-4px);

}

.scroll-text{

    position:absolute;

    bottom:25px;

    font-size:14px;

    animation:scrollMove 1.5s infinite;

}

@keyframes scrollMove{

    0%{
        transform:translateY(0);
    }

    50%{
        transform:translateY(8px);
    }

    100%{
        transform:translateY(0);
    }

}


/* =========================
   WHY CHOOSE US
========================= */

.why-section{

    padding:90px 8%;

    text-align:center;

    background:#ffffff;

}

.section-title{

    font-size:38px;

    color:#222;

    margin-bottom:15px;

}

.section-subtitle{

    color:#777;

    font-size:16px;

    margin-bottom:50px;

}

.why-container{

    display:flex;

    justify-content:center;

    gap:30px;

    flex-wrap:wrap;

}

.why-card{

    width:280px;

    min-height:220px;

    padding:30px 25px;

    border-radius:18px;

    background:#ffffff;

    box-shadow:0 8px 25px rgba(0,0,0,0.10);

    transition:0.3s;

}

.why-card:hover{

    transform:translateY(-8px);

    box-shadow:0 15px 30px rgba(0,0,0,0.15);

}

.why-icon{

    font-size:48px;

    margin-bottom:18px;

}

.why-card h3{

    color:#333;

    font-size:20px;

    margin-bottom:10px;

}

.why-card p{

    color:#777;

    font-size:14px;

    line-height:1.7;

}


/* =========================
   HOW IT WORKS
========================= */

.how-section{

    padding:90px 8%;

    background:#fff7f0;

    text-align:center;

}

.steps-container{

    display:flex;

    justify-content:center;

    align-items:stretch;

    gap:30px;

    flex-wrap:wrap;

}

.step-card{

    width:280px;

    padding:30px 25px;

    background:white;

    border-radius:18px;

    box-shadow:0 8px 20px rgba(0,0,0,0.08);

    position:relative;

}

.step-number{

    width:45px;

    height:45px;

    margin:0 auto 18px;

    border-radius:50%;

    background:#FC8019;

    color:white;

    display:flex;

    align-items:center;

    justify-content:center;

    font-size:20px;

    font-weight:700;

}

.step-card h3{

    font-size:20px;

    color:#333;

    margin-bottom:10px;

}

.step-card p{

    color:#777;

    font-size:14px;

    line-height:1.7;

}


/* =========================
   FINAL CTA
========================= */

.cta-section{

    padding:90px 20px;

    text-align:center;

    background:#FC8019;

    color:white;

}

.cta-section h2{

    font-size:42px;

    margin-bottom:15px;

}

.cta-section p{

    font-size:18px;

    margin-bottom:30px;

}

.cta-btn{

    display:inline-block;

    padding:15px 35px;

    border-radius:30px;

    background:white;

    color:#FC8019;

    text-decoration:none;

    font-weight:600;

    transition:0.3s;

}

.cta-btn:hover{

    transform:translateY(-3px);

    background:#fff3e8;

}


/* =========================
   FOOTER
========================= */

.footer{

    padding:25px;

    text-align:center;

    background:#222;

    color:#aaa;

    font-size:14px;

}


/* =========================
   RESPONSIVE DESIGN
========================= */

@media(max-width:768px){

    .logo{

        font-size:40px;

    }

    .hero-content h1{

        font-size:34px;

    }

    .hero-content p{

        font-size:16px;

    }

    .section-title{

        font-size:30px;

    }

    .cta-section h2{

        font-size:32px;

    }

}

</style>

</head>

<body>


<!-- =========================
     HERO SECTION
========================= -->

<section class="hero">

    <video autoplay muted loop playsinline>

        <source
            src="<%=request.getContextPath()%>/images/home-bg.mp4"
            type="video/mp4">

    </video>

    <div class="hero-overlay"></div>

    <div class="hero-content">

        <div class="logo">
            🍔 Tap Delivery
        </div>

        <h1>
            Delicious food
            <br>
            delivered to your doorstep
        </h1>

        <p>
            Fresh Food • Fast Delivery • Best Restaurants
        </p>

        <a
            href="<%=request.getContextPath()%>/restaurants"
            class="explore-btn">

            Explore Restaurants →

        </a>

        <div class="scroll-text">

            Scroll Down ↓

        </div>

    </div>

</section>


<!-- =========================
     WHY CHOOSE TAP DELIVERY
========================= -->

<section class="why-section">

    <h2 class="section-title">

        Why Choose Tap Delivery?

    </h2>

    <p class="section-subtitle">

        Everything you need for a delicious food experience.

    </p>


    <div class="why-container">


        <div class="why-card">

            <div class="why-icon">

                🚀

            </div>

            <h3>

                Fast Delivery

            </h3>

            <p>

                Get your favourite food delivered quickly and conveniently to your doorstep.

            </p>

        </div>


        <div class="why-card">

            <div class="why-icon">

                🍽️

            </div>

            <h3>

                Quality Food

            </h3>

            <p>

                Discover delicious meals and explore a variety of restaurants.

            </p>

        </div>


        <div class="why-card">

            <div class="why-icon">

                🛒

            </div>

            <h3>

                Easy Ordering

            </h3>

            <p>

                Browse restaurants, choose your favourite food, and place your order easily.

            </p>

        </div>


    </div>

</section>


<!-- =========================
     HOW IT WORKS
========================= -->

<section class="how-section">

    <h2 class="section-title">

        How Tap Delivery Works

    </h2>

    <p class="section-subtitle">

        Ordering your favourite food is simple.

    </p>


    <div class="steps-container">


        <div class="step-card">

            <div class="step-number">

                1

            </div>

            <h3>

                Choose a Restaurant

            </h3>

            <p>

                Browse through restaurants and explore their menus.

            </p>

        </div>


        <div class="step-card">

            <div class="step-number">

                2

            </div>

            <h3>

                Select Your Food

            </h3>

            <p>

                Choose your favourite dishes and add them to your cart.

            </p>

        </div>


        <div class="step-card">

            <div class="step-number">

                3

            </div>

            <h3>

                Place Your Order

            </h3>

            <p>

                Complete your checkout and enjoy your delicious meal.

            </p>

        </div>


    </div>

</section>


<!-- =========================
     FINAL CALL TO ACTION
========================= -->

<section class="cta-section">

    <h2>

        Hungry?

    </h2>

    <p>

        Your favourite food is just a few clicks away.

    </p>

    <a
        href="<%=request.getContextPath()%>/restaurants"
        class="cta-btn">

        Browse Restaurants →

    </a>

</section>


<!-- =========================
     FOOTER
========================= -->

<footer class="footer">

    © 2026 Tap Delivery. All Rights Reserved.

</footer>


</body>

</html>