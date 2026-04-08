<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
     <%@ page import="in.my.model.User"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Empty Cart</title>
    <!-- <link rel="shortcut icon" href="https://static-assets-web.flixcart.com/www/promos/new/20150528-140547-favicon-retina.ico" type="image/x-icon"> -->
    <link rel="stylesheet" href="emptyCart.css">



    <link
      rel="icon"
      href="https://static-assets-web.flixcart.com/www/promos/new/20150528-140547-favicon-retina.ico"
    />
    <!--font awesome-->
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"
      integrity="sha512-MV7K8+y+gLIBoVD59lQIYicR65iaqukzvf/nwasF0nqhPay5w/9lJmVM2hMDcnK1OnMGCdVK+iQrJ7lzPJQd1w=="
      crossorigin="anonymous"
      referrerpolicy="no-referrer"
    />
</head>





<body onload="pageLoad()">





  	<%
	User user = (User) session.getAttribute("session_user");

	if (user == null) {
		response.sendRedirect("Login.html");
		return;
	}
	%>

    <!-- header -->
    <header>
        <div class="nav-container">
          <div class="logo_Container"  onclick="indexpage()" >
            <div class="logo"onclick="indexpage()" >
              <img
              onclick="indexpage()"
                src="https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/flipkart-plus_8d85f4.png"
              />
            </div>
            <div class="explore">
              <a href="#">
                <p>Explore <span class="plus-icon">Plus</span></p>
                <img
                  src="https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/plus_aef861.png"
                />
              </a>
            </div>
          </div>
  
          <div class="search">
            <div class="search-container">
              <input
                type="text"
                class="search-box"
                placeholder="Search for products, brands and more"
              />
              <button class="search-btn">
                <svg
                  width="20"
                  height="20"
                  viewBox="0 0 17 18"
                  class=""
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <g fill="#2874F1" fill-rule="evenodd">
                    <path
                      class="_34RNph"
                      d="m11.618 9.897l4.225 4.212c.092.092.101.232.02.313l-1.465 1.46c-.081.081-.221.072-.314-.02l-4.216-4.203"
                    ></path>
                    <path
                      class="_34RNph"
                      d="m6.486 10.901c-2.42 0-4.381-1.956-4.381-4.368 0-2.413 1.961-4.369 4.381-4.369 2.42 0 4.381 1.956 4.381 4.369 0 2.413-1.961 4.368-4.381 4.368m0-10.835c-3.582 0-6.486 2.895-6.486 6.467 0 3.572 2.904 6.467 6.486 6.467 3.582 0 6.486-2.895 6.486-6.467 0-3.572-2.904-6.467-6.486-6.467"
                    ></path>
                  </g>
                </svg>
              </button>
            </div>
          </div>
  
          <!-- .....user..... -->
  
          <div class="more_link">
            <a id="user-name"><%=user.getName() %></a>
            <i class="fa-solid fa-angle-down icon_more"></i>
            <div class="more_menu">
              <div class="more_menu_list">
                <a href="myProfile.jsp">
                  <i class="fa-solid fa-circle-user"></i>
  
                  <p>My Profile</p>
                </a>
                <a href="products">
                  <!-- <img src="./icon/wishlistIcon.svg" class="menu_nav_icon" /> -->
                  <i class="fa-brands fa-shopify"></i>
                  <p>Shope Now</p>
                </a>
                <a href="logout">
                  <i class="fa-solid fa-right-from-bracket"></i>
                  <p onclick="logoutFun()">Logout</p>
                </a>
              </div>
            </div>
          </div>
        </div>
      </header>

    <div class="no-item">
        <div class="empty">
        <img src="https://rukminim2.flixcart.com/www/800/800/promos/16/05/2019/d438a32e-765a-4d8b-b4a6-520b560971e8.png?q=90" alt="">
        <span>Your cart is empty!</span>
        <p>Add items to it now.</p>
        <a href="products">Shop now</a>
        </div>
    </div>
    <div id="cart-container">

    </div>        

    

</body>
<script src="empty.js"></script>
</html>