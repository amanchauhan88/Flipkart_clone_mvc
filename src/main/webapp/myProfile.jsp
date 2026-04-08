<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ page import="in.my.model.User"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>MyProfile</title>
    <link
      rel="shortcut icon"
      href="https://static-assets-web.flixcart.com/www/promos/new/20150528-140547-favicon-retina.ico"
      type="image/x-icon"
    />
    <link rel="stylesheet" href="myProfile.css" />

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

    <link
      rel="stylesheet"
      href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@48,400,0,0"
    />
  </head>
  <body>
  
  	<%
	User user = (User) session.getAttribute("session_user");

	
	%>
  
  
    <!-- header -->
    <header>
      <div class="nav-container">
        <div class="logo_Container"  onclick="indexpage()" >
          <div class="logo">
            <img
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

        <div class="loginBtn_container">
          <a id="user-name"><%=user.getName() %></a>
          <div class="login_menu">
            <div class="login_menu_list">
              <div class="login_menu_top">
                <p>New Customer?</p>
                <a href="Register.html">Register</a>
              </div>
              <div class="menu_nav_link">
                <a href="myProfile.jsp">
                  <i class="fa-solid fa-circle-user"></i>
                  <p>My Profile</p>
                </a>
                <a href="#">
                  <img src="./icon/plusBlue.svg" class="menu_nav_icon" />
                  <p>Flipkart plus zone</p>
                </a>
                <a href="#">
                  <img src="./icon/orderIcon.svg" class="menu_nav_icon" />
                  <p>Order</p>
                </a>
                <a href="cart">
                  <i class="fa-solid fa-cart-shopping"></i>

                  <p>Cart</p>
                </a>
                <a href="#">
                  <img src="./icon/rewardIcon.svg" class="menu_nav_icon" />
                  <p>Rewards</p>
                </a>
                <a href="#">
                  <img src="./icon/giftIcon.svg" class="menu_nav_icon" />
                  <p>Gift Cards</p>
                </a>
              </div>
            </div>
          </div>
        </div>

        <div class="become-seller">Become a Seller</div>

        <!-- .....more..... -->

        <div class="more_link">
          More
          <i class="fa-solid fa-angle-down icon_more"></i>
          <div class="more_menu">
            <div class="more_menu_list">
              <a href="#">
                <img src="./icon/notificationIcon.svg" class="menu_nav_icon" />
                <p>Notification Preferences</p>
              </a>
              <a href="#">
                <img src="./icon/customerIcon.svg" class="menu_nav_icon" />
                <p>24 X 7 Customer Care</p>
              </a>
              <a href="#">
                <img src="./icon/advertiseIcon.svg" class="menu_nav_icon" />
                <p>Advertise</p>
              </a>
              <a href="#">
                <img src="./icon/downloadIcon.svg" class="menu_nav_icon" />
                <p>Download App</p>
              </a>
            </div>
          </div>
        </div>

        <div class="cart" onclick="cartfun();">
          <svg
            class="V3C5bO"
            width="14"
            height="14"
            viewBox="0 0 16 16"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              class="_1bS9ic"
              d="M15.32 2.405H4.887C3 2.405 2.46.805 2.46.805L2.257.21C2.208.085 2.083 0 1.946 0H.336C.1 0-.064.24.024.46l.644 1.945L3.11 9.767c.047.137.175.23.32.23h8.418l-.493 1.958H3.768l.002.003c-.017 0-.033-.003-.05-.003-1.06 0-1.92.86-1.92 1.92s.86 1.92 1.92 1.92c.99 0 1.805-.75 1.91-1.712l5.55.076c.12.922.91 1.636 1.867 1.636 1.04 0 1.885-.844 1.885-1.885 0-.866-.584-1.593-1.38-1.814l2.423-8.832c.12-.433-.206-.86-.655-.86"
              fill="#fff"
            ></path>
          </svg>
          <a href="cart" style="text-decoration: none; color: white"
            >Cart</a
          >
        </div>
      </div>
    </header>






    <div class="nav-2">
      <div>
        <a>Electronics </a>
      <i class="fa-solid fa-angle-down icon_more"></i>
      </div>

      <div>
        <a href="#">TVs & Appliances</a>
        <i class="fa-solid fa-angle-down icon_more"></i>
      </div>

      <div>
         <a href="#">Men</a>
        <i class="fa-solid fa-angle-down icon_more"></i>
  </div>

      <div> 
          <a href="#">Women</a>
        <i class="fa-solid fa-angle-down icon_more"></i>

      </div>

      <div>
        <a href="#">Baby & Kids</a>
        <i class="fa-solid fa-angle-down icon_more"></i>
  </div>

      <div>

        <a href="#">Home & Furniture</a>
        <i class="fa-solid fa-angle-down icon_more"></i>

      </div>

      <div> 
        <a href="#">Sports,Books & More</a>
        <i class="fa-solid fa-angle-down icon_more"></i>
      
      </div>

      <div>
        <a href="#">Flights</a>
      </div>

      <div>
      <a href="#">Offer zone</a>

      </div>


    

     
   

     

    </div>

    <div class="main-section">
      <div class="main-section-profile">
        <div>
          <div
            style="
              height: 100%;
              width: 30%;
              border-radius: 50%;
              display: flex;
              align-items: center;
              justify-content: center;
            "
          >
          
          <%
String img = user.getImage();
if (img == null || img.trim().isEmpty()) {
    img = "uploads/profile-pic.svg"; // default avatar
}
%>
         
<img id="user-img"
     src="<%= request.getContextPath() + "/" + img %>"
     width="70%" height="70%"
     style="border-radius:50%; border:2px solid black;">
           
          </div>
          <div
            style="
              height: 100%;
              width: 80%;
              box-sizing: border-box;
              padding-top: 10px;
              display: flex;
            "
          >
            <p style="color: rgba(0, 0, 255, 0.559); font-weight: 600;margin-top: 10px;" id="hello-user">
              Hello,
              
              <span class="user-name" style="color: black; font-weight: 300;">
                <%=user.getName() %>
              </span>
            </p>
         
          </div>
        </div>

        <div>
       <div id="lg" style=" width: 100%; display: flex; 
    box-shadow: rgba(50, 50, 93, 0.25) 0px 2px 5px -1px, rgba(0, 0, 0, 0.3) 0px 1px 3px -1px;
align-items: center;
padding-left: 20px ; 
cursor: pointer;
background-color: white;
       
       
       "
       onclick="logoutFun()">
        <i class="fa-solid fa-right-from-bracket" style="color: blue;"></i>
        <a href="logout" id="linee">  <p style="margin-left: 10px; color: grey; font-weight: 500 ; ">LOGOUT</p> </a>
       </div>
        </div>
        
      </div>

      <div class="main-section-information">
        <div>
          <h4 >Personal inforrmation</h4>
          <input id="user-info" type="text" value="<%=user.getName() %> " disabled>
        </div>

        <div>
          <h4 >Mobile Number</h4>
          <input id="user-mobile" type="text"  value="<%=user.getNumber() %> "  disabled>
        </div>

        <div>
            <h4 >Password</h4>
            <input id="user-password" type="text" value="<%=user.getPassword() %> "  disabled>
        </div>

        <div>
          
            <a href="delete" style="text-decoration: none;"> <p style="color: red;" onclick="dltFun()">Delete Account</p> </a>


        </div>

        <div class="main-img" style="width: 100%;  height: 130px; ">
            <img src="https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/myProfileFooter_4e9fe2.png" style="width: 100%; height: 100%;">
        </div>


      </div>

      
      
    </div>


    <!-- >>>>>>>Footer<<<<<<<<<<< -->
         









    <footer class="footer">
      <div class="container">
          <div class="row">


              <div class="footer-col">
                  <h4>ABOUT</h4>
                  <ul>
                      <li><a href="#">Contact Us</a></li>
                      <li><a href="#">About Us</a></li>
                      <li><a href="#">Careers </a></li>
                      <li><a href="#">Corporate Information</a></li>
                      <li><a href="#">press</a></li>

                  </ul>
              </div>

              
              <div class="footer-col">
                  <h4>GROUP COMPANY</h4>
                  <ul>
                      <li><a href="#">Myntra</a></li>
                      <li><a href="#">Cleartrip</a></li>
                      <li><a href="#">Shopsy</a></li>
                  </ul>
              </div>


              
              <div class="footer-col">
                  <h4>HELP</h4>
                  <ul>
                      <li><a href="#">Payments</a></li>
                      <li><a href="#">Shipping</a></li>
                      <li><a href="#">Cancellation & Returns</a></li>
                      <li><a href="#">FAQ</a></li>
                      <li><a href="#">Report Infringement</a></li>

                  </ul>
              </div>

              
              <div class="footer-col">
                  <h4>CONSUMER POLICY</h4>
                  <ul>
                      <li><a href="#">Cancellation & Returns</a></li>
                      <li><a href="#">Term of Use</a></li>
                      <li><a href="#">Privacy</a></li>
                      <li><a href="#">Security</a></li>
                      <li><a href="#">Sitemap</a></li>
                      <li><a href="#">EPR Compliance</a></li>

                  </ul>
              </div>

              


<div id="brr"></div>





              <div class="footer-col">
                  <h4>MAIL US</h4>
                  <ul>
                      <li><a href="#">Flipkart Internet Private Limited,</a></li>
                      <li><a href="#">Buildings Alyssa, Begonia &,</a></li>
                      <li><a href="#">Clove Embassy Tech Village,</a></li>
                      <li><a href="#">Outer Ring Road, Devarabeesanahalli Village,</a></li>
                      <li><a href="#">Bengaluru, 560103,</a></li>
                      <li><a href="#">Karnataka, India</a></li>

                  </ul>
              </div>
              <div class="footer-col">
                  <h4>Registered Office Address:</h4>
                  <ul>
                      <li><a href="#">Flipkart Internet Private Limited,</a></li>
                      <li><a href="#">Buildings Alyssa, Begonia &</a></li>
                      <li><a href="#">Clove Embassy Tech Village,

                      </a></li>
                      <li><a href="#">Outer Ring Road, Devarabeesanahalli Village,</a></li>
                      <li><a href="#">Bengaluru, 560103,</a></li>
                      <li><a href="">  Telephone: 044-45614700 / 044-67415800</a></li>


                  </ul>
              </div>
              <div class="footer-col">
                  <h4>Social</h4>
                  <div class="social-links">
                      <a href="#"><i class="fab fa-facebook-f"></i></a>
                      <a href="#"><i class="fab fa-twitter"></i></a>
                      <a href="#"><i class="fab fa-youtube"></i></a>
                  </div>
              </div>
          </div>
      </div>
  <div style="background-color: rgba(255, 255, 255, 0.2) ; width: 100%;height: 1px; margin-top: 16px;"></div>

  <div id="ft-last" >



      <div id="ft-2" >

<div class="ft-2-jr" >
  <img src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxNiIgaGVpZ2h0PSIxNSIgdmlld0JveD0iMCAwIDE2IDE1Ij4KICAgIDxkZWZzPgogICAgICAgIDxsaW5lYXJHcmFkaWVudCBpZD0iYSIgeDE9IjAlIiB4Mj0iODYuODc2JSIgeTE9IjAlIiB5Mj0iODAuMjAyJSI+CiAgICAgICAgICAgIDxzdG9wIG9mZnNldD0iMCUiIHN0b3AtY29sb3I9IiNGRkQ4MDAiLz4KICAgICAgICAgICAgPHN0b3Agb2Zmc2V0PSIxMDAlIiBzdG9wLWNvbG9yPSIjRkZBRjAwIi8+CiAgICAgICAgPC9saW5lYXJHcmFkaWVudD4KICAgIDwvZGVmcz4KICAgIDxnIGZpbGw9Im5vbmUiIGZpbGwtcnVsZT0iZXZlbm9kZCI+CiAgICAgICAgPHBhdGggZD0iTS0yLTJoMjB2MjBILTJ6Ii8+CiAgICAgICAgPHBhdGggZmlsbD0idXJsKCNhKSIgZmlsbC1ydWxlPSJub256ZXJvIiBkPSJNMTUuOTMgNS42MTRoLTIuOTQ4VjQuMTRjMC0uODE4LS42NTUtMS40NzMtMS40NzMtMS40NzNIOC41NmMtLjgxNyAwLTEuNDczLjY1NS0xLjQ3MyAxLjQ3M3YxLjQ3NEg0LjE0Yy0uODE4IDAtMS40NjYuNjU2LTEuNDY2IDEuNDc0bC0uMDA3IDguMTA1YzAgLjgxOC42NTUgMS40NzQgMS40NzMgMS40NzRoMTEuNzljLjgxOCAwIDEuNDc0LS42NTYgMS40NzQtMS40NzRWNy4wODhjMC0uODE4LS42NTYtMS40NzQtMS40NzQtMS40NzR6bS00LjQyMSAwSDguNTZWNC4xNGgyLjk0OHYxLjQ3NHoiIHRyYW5zZm9ybT0idHJhbnNsYXRlKC0yIC0yKSIvPgogICAgPC9nPgo8L3N2Zz4K">
  Become a SEller
</div>
<div class="ft-2-jr" >
<img src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxNSIgaGVpZ2h0PSIxNSIgdmlld0JveD0iMCAwIDE1IDE1Ij4KICAgIDxkZWZzPgogICAgICAgIDxsaW5lYXJHcmFkaWVudCBpZD0iYSIgeDE9IjAlIiB4Mj0iODYuODc2JSIgeTE9IjAlIiB5Mj0iODAuMjAyJSI+CiAgICAgICAgICAgIDxzdG9wIG9mZnNldD0iMCUiIHN0b3AtY29sb3I9IiNGRkQ4MDAiLz4KICAgICAgICAgICAgPHN0b3Agb2Zmc2V0PSIxMDAlIiBzdG9wLWNvbG9yPSIjRkZBRjAwIi8+CiAgICAgICAgPC9saW5lYXJHcmFkaWVudD4KICAgIDwvZGVmcz4KICAgIDxnIGZpbGw9Im5vbmUiIGZpbGwtcnVsZT0iZXZlbm9kZCI+CiAgICAgICAgPHBhdGggZD0iTS0zLTNoMjB2MjBILTN6Ii8+CiAgICAgICAgPHBhdGggZmlsbD0idXJsKCNhKSIgZmlsbC1ydWxlPSJub256ZXJvIiBkPSJNMTAuNDkyIDNDNi4zNTMgMyAzIDYuMzYgMyAxMC41YzAgNC4xNCAzLjM1MyA3LjUgNy40OTIgNy41QzE0LjY0IDE4IDE4IDE0LjY0IDE4IDEwLjUgMTggNi4zNiAxNC42NCAzIDEwLjQ5MiAzem0zLjE4IDEyTDEwLjUgMTMuMDg4IDcuMzI3IDE1bC44NC0zLjYwN0w1LjM3IDguOTdsMy42OS0uMzE1TDEwLjUgNS4yNWwxLjQ0IDMuMzk4IDMuNjkuMzE1LTIuNzk4IDIuNDIyLjg0IDMuNjE1eiIgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoLTMgLTMpIi8+CiAgICA8L2c+Cjwvc3ZnPgo=">
  Advertise
</div>
<div class="ft-2-jr" >
  <img src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxOCIgaGVpZ2h0PSIxNyIgdmlld0JveD0iMCAwIDE4IDE3Ij4KICAgIDxkZWZzPgogICAgICAgIDxsaW5lYXJHcmFkaWVudCBpZD0iYSIgeDE9IjAlIiB4Mj0iODYuODc2JSIgeTE9IjAlIiB5Mj0iODAuMjAyJSI+CiAgICAgICAgICAgIDxzdG9wIG9mZnNldD0iMCUiIHN0b3AtY29sb3I9IiNGRkQ4MDAiLz4KICAgICAgICAgICAgPHN0b3Agb2Zmc2V0PSIxMDAlIiBzdG9wLWNvbG9yPSIjRkZBRjAwIi8+CiAgICAgICAgPC9saW5lYXJHcmFkaWVudD4KICAgIDwvZGVmcz4KICAgIDxnIGZpbGw9Im5vbmUiIGZpbGwtcnVsZT0iZXZlbm9kZCI+CiAgICAgICAgPHBhdGggZD0iTS0xLTFoMjB2MjBILTF6Ii8+CiAgICAgICAgPHBhdGggZmlsbD0idXJsKCNhKSIgZmlsbC1ydWxlPSJub256ZXJvIiBkPSJNMTYuNjY3IDVIMTQuODVjLjA5Mi0uMjU4LjE1LS41NDIuMTUtLjgzM2EyLjQ5NyAyLjQ5NyAwIDAgMC00LjU4My0xLjM3NUwxMCAzLjM1bC0uNDE3LS41NjdBMi41MSAyLjUxIDAgMCAwIDcuNSAxLjY2N2EyLjQ5NyAyLjQ5NyAwIDAgMC0yLjUgMi41YzAgLjI5MS4wNTguNTc1LjE1LjgzM0gzLjMzM2MtLjkyNSAwLTEuNjU4Ljc0Mi0xLjY1OCAxLjY2N2wtLjAwOCA5LjE2NkExLjY2IDEuNjYgMCAwIDAgMy4zMzMgMTcuNWgxMy4zMzRhMS42NiAxLjY2IDAgMCAwIDEuNjY2LTEuNjY3VjYuNjY3QTEuNjYgMS42NiAwIDAgMCAxNi42NjcgNXptMCA2LjY2N0gzLjMzM3YtNWg0LjIzNEw1LjgzMyA5LjAyNWwxLjM1Ljk3NSAxLjk4NC0yLjdMMTAgNi4xNjdsLjgzMyAxLjEzMyAxLjk4NCAyLjcgMS4zNS0uOTc1LTEuNzM0LTIuMzU4aDQuMjM0djV6IiB0cmFuc2Zvcm09InRyYW5zbGF0ZSgtMSAtMSkiLz4KICAgIDwvZz4KPC9zdmc+Cg==">

  Gift Cards
</div>
<div class="ft-2-jr" >
  <img src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxNSIgaGVpZ2h0PSIxNSIgdmlld0JveD0iMCAwIDE1IDE1Ij4KICAgIDxkZWZzPgogICAgICAgIDxsaW5lYXJHcmFkaWVudCBpZD0iYSIgeDE9IjAlIiB4Mj0iODYuODc2JSIgeTE9IjAlIiB5Mj0iODAuMjAyJSI+CiAgICAgICAgICAgIDxzdG9wIG9mZnNldD0iMCUiIHN0b3AtY29sb3I9IiNGRkQ4MDAiLz4KICAgICAgICAgICAgPHN0b3Agb2Zmc2V0PSIxMDAlIiBzdG9wLWNvbG9yPSIjRkZBRjAwIi8+CiAgICAgICAgPC9saW5lYXJHcmFkaWVudD4KICAgIDwvZGVmcz4KICAgIDxnIGZpbGw9Im5vbmUiIGZpbGwtcnVsZT0iZXZlbm9kZCI+CiAgICAgICAgPHBhdGggZD0iTS0yLTNoMjB2MjBILTJ6Ii8+CiAgICAgICAgPHBhdGggZmlsbD0idXJsKCNhKSIgZmlsbC1ydWxlPSJub256ZXJvIiBkPSJNOS41IDNDNS4zNiAzIDIgNi4zNiAyIDEwLjUgMiAxNC42NCA1LjM2IDE4IDkuNSAxOGM0LjE0IDAgNy41LTMuMzYgNy41LTcuNUMxNyA2LjM2IDEzLjY0IDMgOS41IDN6bS43NSAxMi43NWgtMS41di0xLjVoMS41djEuNXptMS41NTMtNS44MTNsLS42NzYuNjljLS41NC41NDgtLjg3Ny45OTgtLjg3NyAyLjEyM2gtMS41di0uMzc1YzAtLjgyNS4zMzgtMS41NzUuODc3LTIuMTIzbC45My0uOTQ1Yy4yNzgtLjI3LjQ0My0uNjQ1LjQ0My0xLjA1NyAwLS44MjUtLjY3NS0xLjUtMS41LTEuNVM4IDcuNDI1IDggOC4yNUg2LjVhMyAzIDAgMSAxIDYgMGMwIC42Ni0uMjcgMS4yNi0uNjk3IDEuNjg4eiIgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoLTIgLTMpIi8+CiAgICA8L2c+Cjwvc3ZnPgo=">

  Help Center

</div>
<div class="ft-2-jr" >
  @2007-2024 Flipcart.com</div>

<div class="ft-2-jr" id="last-jr" >
  <img src="https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/payment-method_69e7ec.svg">
  </div>


      </div>




 </footer>






 <script>
function indexpage() {
    window.location.href = "home.jsp"
}






 </script>

  </body>
</html>


