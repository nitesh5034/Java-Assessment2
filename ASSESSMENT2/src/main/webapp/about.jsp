<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
  
  <title>About Us - RECIPIES</title>

  <link rel="stylesheet" type="text/css" href="css/bootstrap.css" />
  <link href="css/font-awesome.min.css" rel="stylesheet" />
  <link href="css/style.css" rel="stylesheet" />
  <link href="css/responsive.css" rel="stylesheet" />
</head>

<body class="sub_page">

  <div class="hero_area">
    <div class="bg-box">
      <img src="images/hero-bg.jpg" alt="">
    </div>
    <header class="header_section">
      <div class="container">
        <nav class="navbar navbar-expand-lg custom_nav-container ">
          <a class="navbar-brand" href="index.jsp">
            <span>RECIPIES</span>
          </a>

          <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class=""> </span>
          </button>

          <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav mx-auto">
              <li class="nav-item">
                <a class="nav-link" href="index.jsp">Home</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="menu.jsp">Menu</a>
              </li>
              <li class="nav-item active">
                <a class="nav-link" href="about.jsp">About <span class="sr-only">(current)</span></a>
              </li>
            </ul>
            <div class="user_option">
              <a href="login.jsp" class="order_online">Login</a>
            </div>
          </div>
        </nav>
      </div>
    </header>
    </div>

  <section class="about_section layout_padding">
    <div class="container">
      <div class="row">
        <div class="col-md-6">
          <div class="img-box">
            <img src="images/about-img.png" alt="About Our Story">
          </div>
        </div>
        <div class="col-md-6">
          <div class="detail-box">
            <div class="heading_container">
              <h2>We Are RECIPIES</h2>
            </div>
            <p>
              Welcome to <strong>RECIPIES</strong>, your number one source for discovering and sharing the best culinary secrets from around the world. We're dedicated to giving you the very best of food instructions, with a focus on simplicity, taste, and health.
            </p>
            <p>
              Founded in 2026, our platform started with a simple passion: to make professional cooking accessible to everyone right in their own kitchens. Whether you are a beginner or a seasoned chef, our curated collection of recipes helps you create restaurant-quality meals at home.
            </p>
            <a href="menu.jsp" class="btn btn-warning mt-3">Explore Our Menu</a>
          </div>
        </div>
      </div>
    </div>
  </section>
  <section class="info_section layout_padding-bottom mt-5">
    <div class="container">
      <div class="row text-center text-white p-4" style="background-color: #222831; border-radius: 15px;">
        <div class="col-md-4">
          <h2 class="text-warning">100%</h2>
          <p>Tested Recipes</p>
        </div>
        <div class="col-md-4">
          <h2 class="text-warning">5k+</h2>
          <p>Community Members</p>
        </div>
        <div class="col-md-4">
          <h2 class="text-warning">24/7</h2>
          <p>Customer Support</p>
        </div>
      </div>
    </div>
  </section>

  <footer class="footer_section mt-5">
    <div class="container text-center">
      <p>
        &copy; <span id="displayYear"></span> All Rights Reserved By <strong>RECIPIES</strong>
      </p>
    </div>
  </footer>
  <script src="js/jquery-3.4.1.min.js"></script>
  <script src="js/bootstrap.js"></script>
  <script>
    document.getElementById("displayYear").innerHTML = new Date().getFullYear();
  </script>

</body>
</html>