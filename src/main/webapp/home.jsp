<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="in.my.model.User"%>
<%@ page import="java.util.*, in.my.model.CartItem"%>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Home</title>
<!-- <link rel="shortcut icon" href="https://static-assets-web.flixcart.com/www/promos/new/20150528-140547-favicon-retina.ico" type="image/x-icon"> -->
<link rel="stylesheet" href="home.css">


<link rel="icon"
	href="https://static-assets-web.flixcart.com/www/promos/new/20150528-140547-favicon-retina.ico" />
<!--font awesome-->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"
	integrity="sha512-MV7K8+y+gLIBoVD59lQIYicR65iaqukzvf/nwasF0nqhPay5w/9lJmVM2hMDcnK1OnMGCdVK+iQrJ7lzPJQd1w=="
	crossorigin="anonymous" referrerpolicy="no-referrer" />


<link rel="stylesheet"
	href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@48,400,0,0" />


</head>
<body>

	<%
	User user = (User) session.getAttribute("session_user");

	if (user == null) {
		response.sendRedirect("Login.html");
		return;
	}
	%>



		<%
		Integer  cartLength =  (Integer )session.getAttribute("cLength");
		int length = (cartLength == null) ? 0 : cartLength;
		
%>
	





	<!-- header -->
	<header>
		<div class="nav-container">

			<div class="logo_Container" onclick="indexpage()">
				<div class="logo" style="width: 100%;">
					<img
						src="https://static-assets-web.flixcart.com/batman-returns/batman-returns/p/images/fkheaderlogo_exploreplus-44005d.svg" />
				</div>

			</div>




			<div class="search">
				<div class="search-container">
					<input type="text" class="search-box"
						placeholder="Search for products, brands and more">
					<button class="search-btn">
						<svg width="20" height="20" viewBox="0 0 17 18" class=""
							xmlns="http://www.w3.org/2000/svg">
							<g fill="#2874F1" fill-rule="evenodd">
							<path class="_34RNph"
								d="m11.618 9.897l4.225 4.212c.092.092.101.232.02.313l-1.465 1.46c-.081.081-.221.072-.314-.02l-4.216-4.203"></path>
							<path class="_34RNph"
								d="m6.486 10.901c-2.42 0-4.381-1.956-4.381-4.368 0-2.413 1.961-4.369 4.381-4.369 2.42 0 4.381 1.956 4.381 4.369 0 2.413-1.961 4.368-4.381 4.368m0-10.835c-3.582 0-6.486 2.895-6.486 6.467 0 3.572 2.904 6.467 6.486 6.467 3.582 0 6.486-2.895 6.486-6.467 0-3.572-2.904-6.467-6.486-6.467"></path></g></svg>
					</button>
				</div>
			</div>



			<div class="loginBtn_container">
				<i class="fa-solid fa-user" style="color: black"></i> <a href="myProfile.jsp"
					id="login-user-name"><%=user.getName()%></a>
				<div class="login_menu">
					<div class="login_menu_list">
						<div class="login_menu_top">
							<p>New Customer?</p>
							<a href="Register.html">Register</a>
						</div>
						<div class="menu_nav_link">
							<a href="myProfile.jsp"> <i class="fa-solid fa-circle-user"></i>
								<p>My Profile</p>
							</a> <a href="#"> <img /> <i class="fa-solid fa-plus"></i>
								<p>Flipkart plus zone</p>
							</a> <a href="products"> <img /> <i class="fa-solid fa-box"></i>
								<p>Product's</p>
							</a> <a href="cart"> <i class="fa-solid fa-cart-shopping"></i>

								<p>Cart</p>
							</a> <a href="cart.jsp"> <img /> <i class="fa-solid fa-gift"></i>
								<p>Rewards</p>
							</a> <a href="#"> <img /> <i class="fa-regular fa-credit-card"></i>
								<p>Gift Cards</p>
							</a>
						</div>
					</div>
				</div>
			</div>




			<div class="become-seller" style="color: rgba(0, 0, 0, 0.707);">
				Become a Seller</div>


			<!-- .....more..... -->

			<div class="more_link" style="color: rgba(0, 0, 0, 0.574);">
				More <i class="fa-solid fa-angle-down icon_more"></i>
				<div class="more_menu">
					<div class="more_menu_list">

						<a href="#"> <i class="fa-solid fa-bell"></i>
							<p>Notification Preferences</p>
						</a> <a href="#"> <i class="fa-solid fa-handshake-angle"></i>
							<p>24 X 7 Customer Care</p>
						</a> <a href="#"> <i class="fa-brands fa-adversal"></i>
							<p>Advertise</p>
						</a> <a href="#"> <i class="fa-solid fa-download"></i>
							<p>Download App</p>
						</a>


					</div>
				</div>
			</div>




			<div class="cart">

				<i style="color: black;" class="fa-solid fa-cart-shopping"></i> <a
					href="cart"
					style="text-decoration: none; color: rgba(0, 0, 0, 0.838);">Cart
					<sup id="cart-count"
					style="background-color: rgba(255, 0, 0, 0.708); color: white;"><%=length%></sup>
				</a>
			</div>
		</div>
	</header>

	<!-- section 1 -->
	<section class="section-1">
		<div class="section-1-container">
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/178cf5a874cd697a.png?q=100"
					alt=""> Top Offers
			</div>
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/e2268d56d09df684.png?q=100"
					alt=""> Mobiles & Tablets
			</div>
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/6e3e1efa83bc56c3.png?q=100"
					alt=""> Electronics
			</div>
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/b3e1225e6bda1c9e.png?q=100"
					alt=""> TVs & Appliances
			</div>
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/a11d5d13e54bf964.png?q=100"
					alt=""> Fashion
			</div>
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/5f09b2d254acb48a.png?q=100"
					alt=""> Beauty
			</div>
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/5972d5da375c81c7.png?q=100"
					alt=""> Home & Furniture
			</div>
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/1cfc2d91f717510a.png?q=100"
					alt=""> Flights
			</div>
			<div class="section-1-item"
				onclick="window.location.href= 'products'">
				<img
					src="https://rukminim1.flixcart.com/fk-p-flap/128/128/image/d154c0b4d536c1cf.png?q=100"
					alt=""> Grocery
			</div>
		</div>
	</section>

	<!-- section 2 slider  -->

	<div id="box">
		<div class="slides">
			<img class="slider-image"
				src="https://rukminim2.flixcart.com/fk-p-flap/1600/270/image/e7230486b354e4d7.jpg?q=20"
				alt="">
			<p></p>
		</div>
		<div class="slides">
			<img class="slider-image"
				src="https://rukminim2.flixcart.com/fk-p-flap/1600/270/image/f3bf52cd04277d01.png?q=20"
				alt="">
			<p></p>
		</div>
		<div class="slides">
			<img class="slider-image"
				src="https://rukminim2.flixcart.com/fk-p-flap/1600/270/image/a55788076655d58a.jpg?q=20"
				alt="">
			<p></p>
		</div>
		<div class="slides">
			<img class="slider-image"
				src="https://rukminim2.flixcart.com/fk-p-flap/1600/270/image/e26a00a2c1868533.jpg?q=20"
				alt="">
			<p></p>
		</div>
		<div class="slides">
			<img class="slider-image"
				src="https://rukminim2.flixcart.com/fk-p-flap/1600/270/image/76be58a6526746fc.jpeg?q=20"
				alt="">
			<p></p>
		</div>
		<button onclick="addSlide(-1)" id="pre"><</button>
		<button onclick="addSlide(1)" id="next">></button>
	</div>

	<div id="dots">
		<div></div>
		<div></div>
		<div></div>
		<div></div>
		<div></div>
	</div>



	<!-- section 3 -->


	<section class="section-3 container">
		<div class="section-3-container"></div>
	</section>

	<!-- section 4 -->
	<section class="section-4 container">
		<div class="section-4-container">
			<div class="section-4-offers">
				<div class="section-4-offers-viewall">
					Top Offers
					<button onclick="window.location.href= 'products'">View
						All</button>
				</div>
			</div>
			<div class="section-4-list">
				<div class="section-4-item"
					onclick="window.location.href= 'products'">
					<img onclick="window.location.href= 'products'"
						src="https://rukminim1.flixcart.com/image/400/400/l1tmf0w0/stuffed-toy/2/c/q/3-feet-printed-foot-teddy-bear-stuffed-toys-latest-teddy-bear-90-original-imagdazpzwhhvkhu.jpeg?q=70"
						alt="">
					<div class="section-4-item-head">Soft Toy</div>
					<div class="section-4-item-price">Under ₹299</div>
					<div class="section-4-item-explore">Explore Now!</div>
				</div>
				<div class="section-4-item"
					onclick="window.location.href= 'products'">
					<img
						src="https://rukminim1.flixcart.com/image/400/400/kn0n6a80/remote-control-toy/i/t/l/mini-racing-4-channel-radio-control-rc-car-miss-chief-original-imagfs8264ewfmnw.jpeg?q=70"
						alt="">
					<div class="section-4-item-head">Soft Toy</div>
					<div class="section-4-item-price">Under ₹299</div>
					<div class="section-4-item-explore">Explore Now!</div>
				</div>
				<div class="section-4-item"
					onclick="window.location.href= 'products'">
					<img
						src="https://rukminim1.flixcart.com/image/400/400/l51d30w0/television/1/k/j/-original-imagfsyu8nrz5gzg.jpeg?q=70"
						alt="">
					<div class="section-4-item-head">Remote Control Toys</div>
					<div class="section-4-item-price">Min 50% Off</div>
					<div class="section-4-item-explore">Explore Now!</div>
				</div>
				<div class="section-4-item"
					onclick="window.location.href= 'products'">
					<img
						src="https://rukminim1.flixcart.com/image/400/400/khuvxjk0-0/mouse/l/t/6/zeb-transformer-m-zebronics-original-imafxrugfftphbkk.jpeg?q=70"
						alt="">
					<div class="section-4-item-head">Top Smart TVs</div>
					<div class="section-4-item-price">Buy Now</div>
					<div class="section-4-item-explore">Explore Now!</div>
				</div>
				<div class="section-4-item"
					onclick="window.location.href= 'products'">
					<img
						src="https://rukminim1.flixcart.com/image/400/400/kpft18w0/action-figure/w/l/m/iron-man-pvc-solar-bobble-head-in-standing-position-avenger-red-original-imag3njyfnkyaskf.jpeg?q=70"
						alt="">
					<div class="section-4-item-head">Gaming Mouse</div>
					<div class="section-4-item-price">From ₹299</div>
					<div class="section-4-item-explore">Explore Now!</div>
				</div>
				<div class="section-4-item"
					onclick="window.location.href= 'products'">
					<img
						src="https://rukminim1.flixcart.com/image/400/400/jn3hocw0/microphone/d/c/e/boya-by-m1-3-5mm-electret-condenser-microphone-with-1-4-adapter-original-imaf9v2jhhakavks.jpeg?q=70"
						alt="">
					<div class="section-4-item-head">Action Figure</div>
					<div class="section-4-item-price">Under ₹699</div>
					<div class="section-4-item-explore">Explore Now!</div>
				</div>
				<div class="section-4-item"
					onclick="window.location.href= 'products'">
					<img
						src="https://rukminim1.flixcart.com/image/400/400/l1tmf0w0/stuffed-toy/2/c/q/3-feet-printed-foot-teddy-bear-stuffed-toys-latest-teddy-bear-90-original-imagdazpzwhhvkhu.jpeg?q=70"
						alt="">
					<div class="section-4-item-head">windows, doors the perfect
						look</div>
					<div class="section-4-item-price">From ₹229</div>
					<div class="section-4-item-explore">Explore Now!</div>
				</div>
			</div>
		</div>
	</section>




	<!-- section 5 -->
	<section class="section-5 container">
		<img
			src="https://rukminim1.flixcart.com/fk-p-flap/960/960/image/d78dda604e158c5c.jpg?q=50"
			alt=""> <img
			src="https://rukminim1.flixcart.com/fk-p-flap/960/960/image/6e9e6f6130cddc96.jpg?q=50"
			alt=""> <img
			src="https://rukminim1.flixcart.com/fk-p-flap/960/960/image/2073732fc5e1fef2.jpg?q=50"
			alt="">
	</section>




	<!--section 6-->




	<div class="container12">

		<div class="slider-wrapper">
			Shoes For Men's & Women's

			<ul class="image-list">
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					hell <img style="width: 100%; height: 80%; background-size: cover;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/m/o/w/-original-imahfqy6zbzyjqfs.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/1/g/6/9-rso405-9-red-tape-white-original-imah2fs2tbtxavtz.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/x/k/3/-original-imagsuvne32jawqr.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/h/x/z/10-asgo0113-abros-l-grey-navy-original-imagks89axhyppfu.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/t/y/v/-original-imahfxuwzwwcgzkh.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/j/k/p/7-ws-a4-7-zixer-navy-original-imahyy9hbrjpsbag.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/g/7/s/4-0144delightfull-37-ozji-white-original-imahfh2ereshjsag.jpeg?q=70">

				</div>


				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/kids-shoe/b/0/6/8c-brd-1017-birde-original-imagqpykzayv4y7q.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/n/p/r/10-ogy-white-fashion-faster-white-original-imagycnzhbngh3cn.jpeg?q=70">

				</div>

				<img
					onclick="window.location.href='<%=request.getContextPath()%>/products'"
					class="image-item"
					src="https://rukminim2.flixcart.com/image/612/612/xif0q/shoe/y/n/y/9-double-lace-black-peelu-black-original-imagyfze2phqgm3u.jpeg?q=70"
					alt="img-10" />
			</ul>


		</div>
		<div class="slider-scrollbar">
			<div class="scrollbar-track"></div>
		</div>
	</div>





	<div class="container12">
		<div class="slider-wrapper">
			Men,Women,Kids Clothes

			<ul class="image-list">
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/t-shirt/b/y/x/l-we-nts-117-green-we-perfect-original-imagy8fejadtesdk.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shopsy-t-shirt/4/x/x/l-krop-t-shopsy-colorblock-0702-kroptee-original-imagkrjz3zhqd8nx.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/t-shirt/k/s/p/xs-cwt-try-this-original-imahf7xfq7tthr3z.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/t-shirt/0/b/v/xxl-black-t-cheshtha-original-imagypzahm8b2sf7.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/kids-apparel-combo/n/t/f/2-3-years-teal-ts-pluseburry-original-imagwjyz2qhnfgnh.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/dress/0/8/m/m-ktydressset62-kotty-original-imah2fwzqywgr3z6.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/dress/a/5/q/xs-7121-sheetal-associates-original-imagupv7t3jx53za.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/kids-t-shirt/h/w/e/5-6-years-121246530278-c672-gini-jony-original-imagzk2rugpvjcfn.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/kids-t-shirt/e/9/j/5-6-years-tq-102-rani-nottie-planet-original-imagv2zf4tbzfzzj.jpeg?q=70">

				</div>




				<img
					onclick="window.location.href='<%=request.getContextPath()%>/products'"
					class="image-item"
					src="https://rukminim2.flixcart.com/image/612/612/kk76wsw0/kids-t-shirt/k/v/x/11-12-years-boyst-as1-skechite-original-imafzhhbchanpgzy.jpeg?q=70"
					alt="img-10" />
			</ul>


		</div>
		<div class="slider-scrollbar">
			<div class="scrollbar-track"></div>
		</div>
	</div>




	<div class="container12">
		<div class="slider-wrapper">
			GROCERY

			<ul class="image-list">
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/shopsy-nut-dry-fruit/0/b/n/500-premium-brown-dates-khajur-khajoor-fibre-rich-energy-booster-original-imagx7npx7pygmju.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/nut-dry-fruit/i/n/l/1000-shahi-zahidi-2-pouch-tulsi-original-imaghzrfxjqsbhtg.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/edible-seed/l/4/x/800-premium-seeds-800g-combo-pack-of-4-each-200g-4-raw-pouch-original-imagy2qffryhjsmm.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/k6jnfrk0/nut-dry-fruit/b/4/e/200-california-best-quality-vaccum-pack-select-box-tulsi-original-imafns3rumxaau7y.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/nut-dry-fruit/y/t/p/1000-dry-fruits-afghani-anjeer-dried-figs-1-kg-1-can-get-fresh-original-imagwk845md9fyky.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/nut-dry-fruit/a/v/v/1000-special-cashew-nuts-100-natural-healthy-premium-quality-original-imahf2bcs4yxpksg.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/edible-seed/3/e/y/250-raw-unroasted-organic-flax-seeds-rich-in-omega-3-fatty-acid-original-imagw4m3h89awssn.jpeg?q=70">

				</div>

				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/nut-dry-fruit/w/q/s/1-premium-dried-afghani-anjeer-fresh-dried-1-mason-jar-original-imahf99379yuuqtx.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/nut-dry-fruit/v/f/9/500-foods-hand-picked-platinum-plain-1-pouch-wonderland-original-imagxys8knxszr4u.jpeg?q=70">

				</div>

				<img
					onclick="window.location.href='<%=request.getContextPath()%>/products'"
					" class="image-item"
					src="https://rukminim2.flixcart.com/image/612/612/kdqa4y80/edible-seed/n/f/s/360-pouch-salted-tong-garden-whole-original-imafuka4txzrsrwa.jpeg?q=70"
					alt="img-10" />
			</ul>


		</div>
		<div class="slider-scrollbar">
			<div class="scrollbar-track"></div>
		</div>
	</div>




	<div class="container12">
		<div class="slider-wrapper">
			Best of Electronics

			<ul class="image-list">
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/headphone/p/r/z/enco-buds-2-oppo-original-imagh9frfp7gxdb3.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/312/312/xif0q/monitor/v/f/b/-original-imagxkm2ez4fhmyh.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/smartwatch/y/x/b/-original-imagxp9ncr6y7hfd.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/l4yi7bk0/trimmer/q/l/1/0-5-3-mm-rechargeable-shaver-trimmer-for-men-electric-nose-original-imagfqg7c3ryt9pa.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/k0bbb0w0pkrrdj/printer-refurbished/k/d/e/b-pixma-ink-efficent-g1010-canon-original-imafk98hdxemfzky.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/312/312/xif0q/dslr-camera/i/o/c/eos-r100-24-1-eos-r100-kit-canon-original-imagqeydhsxgacxp.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/table-lamp/d/h/h/12-8-smd-led-360-degree-flexible-desk-lamp-with-night-lamp-original-imahyqnmfgzfxtph.jpeg?q=70">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/smartwatch/b/z/w/-original-imagz38tf385tucg.jpeg?q=70 ">

				</div>
				<div
					onclick="window.location.href='<%=request.getContextPath()%>/products'">
					<img style="width: 100%; height: 100%;"
						src="https://rukminim2.flixcart.com/image/612/612/xif0q/smartwatch/i/0/9/-original-imagyudhuqa9agzg.jpeg?q=70 ">

				</div>



				<img
					onclick="window.location.href='<%=request.getContextPath()%>/products'"
					class="image-item"
					src="https://rukminim2.flixcart.com/image/612/612/xif0q/air-freshener/w/f/l/20-aroma-diffuser-5-liquid-asian-aura-original-imagtr6genyapuff.jpeg?q=70"
					alt="img-10" />
			</ul>


		</div>
		<div class="slider-scrollbar">
			<div class="scrollbar-track"></div>
		</div>
	</div>









	<!-- footer -->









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
						<li><a href="#">Outer Ring Road, Devarabeesanahalli
								Village,</a></li>
						<li><a href="#">Bengaluru, 560103,</a></li>
						<li><a href="#">Karnataka, India</a></li>

					</ul>
				</div>
				<div class="footer-col">
					<h4>Registered Office Address:</h4>
					<ul>
						<li><a href="#">Flipkart Internet Private Limited,</a></li>
						<li><a href="#">Buildings Alyssa, Begonia &</a></li>
						<li><a href="#">Clove Embassy Tech Village, </a></li>
						<li><a href="#">Outer Ring Road, Devarabeesanahalli
								Village,</a></li>
						<li><a href="#">Bengaluru, 560103,</a></li>
						<li><a href=""> Telephone: 044-45614700 / 044-67415800</a></li>


					</ul>
				</div>
				<div class="footer-col">
					<h4>Social</h4>
					<div class="social-links">
						<a href="https://www.facebook.com/jack.thakur.3939"><i
							class="fab fa-facebook-f"></i></a> <a
							href="https://x.com/AmanChauha_"><i class="fab fa-twitter"></i></a>
						<a href="#"><i class="fab fa-youtube"></i></a>
					</div>
				</div>
			</div>
		</div>
		<div
			style="background-color: rgba(255, 255, 255, 0.2); width: 100%; height: 1px; margin-top: 16px;"></div>

		<div id="ft-last">



			<div id="ft-2">

				<div class="ft-2-jr">
					<img
						src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxNiIgaGVpZ2h0PSIxNSIgdmlld0JveD0iMCAwIDE2IDE1Ij4KICAgIDxkZWZzPgogICAgICAgIDxsaW5lYXJHcmFkaWVudCBpZD0iYSIgeDE9IjAlIiB4Mj0iODYuODc2JSIgeTE9IjAlIiB5Mj0iODAuMjAyJSI+CiAgICAgICAgICAgIDxzdG9wIG9mZnNldD0iMCUiIHN0b3AtY29sb3I9IiNGRkQ4MDAiLz4KICAgICAgICAgICAgPHN0b3Agb2Zmc2V0PSIxMDAlIiBzdG9wLWNvbG9yPSIjRkZBRjAwIi8+CiAgICAgICAgPC9saW5lYXJHcmFkaWVudD4KICAgIDwvZGVmcz4KICAgIDxnIGZpbGw9Im5vbmUiIGZpbGwtcnVsZT0iZXZlbm9kZCI+CiAgICAgICAgPHBhdGggZD0iTS0yLTJoMjB2MjBILTJ6Ii8+CiAgICAgICAgPHBhdGggZmlsbD0idXJsKCNhKSIgZmlsbC1ydWxlPSJub256ZXJvIiBkPSJNMTUuOTMgNS42MTRoLTIuOTQ4VjQuMTRjMC0uODE4LS42NTUtMS40NzMtMS40NzMtMS40NzNIOC41NmMtLjgxNyAwLTEuNDczLjY1NS0xLjQ3MyAxLjQ3M3YxLjQ3NEg0LjE0Yy0uODE4IDAtMS40NjYuNjU2LTEuNDY2IDEuNDc0bC0uMDA3IDguMTA1YzAgLjgxOC42NTUgMS40NzQgMS40NzMgMS40NzRoMTEuNzljLjgxOCAwIDEuNDc0LS42NTYgMS40NzQtMS40NzRWNy4wODhjMC0uODE4LS42NTYtMS40NzQtMS40NzQtMS40NzR6bS00LjQyMSAwSDguNTZWNC4xNGgyLjk0OHYxLjQ3NHoiIHRyYW5zZm9ybT0idHJhbnNsYXRlKC0yIC0yKSIvPgogICAgPC9nPgo8L3N2Zz4K">
					Become a SEller
				</div>
				<div class="ft-2-jr">
					<img
						src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxNSIgaGVpZ2h0PSIxNSIgdmlld0JveD0iMCAwIDE1IDE1Ij4KICAgIDxkZWZzPgogICAgICAgIDxsaW5lYXJHcmFkaWVudCBpZD0iYSIgeDE9IjAlIiB4Mj0iODYuODc2JSIgeTE9IjAlIiB5Mj0iODAuMjAyJSI+CiAgICAgICAgICAgIDxzdG9wIG9mZnNldD0iMCUiIHN0b3AtY29sb3I9IiNGRkQ4MDAiLz4KICAgICAgICAgICAgPHN0b3Agb2Zmc2V0PSIxMDAlIiBzdG9wLWNvbG9yPSIjRkZBRjAwIi8+CiAgICAgICAgPC9saW5lYXJHcmFkaWVudD4KICAgIDwvZGVmcz4KICAgIDxnIGZpbGw9Im5vbmUiIGZpbGwtcnVsZT0iZXZlbm9kZCI+CiAgICAgICAgPHBhdGggZD0iTS0zLTNoMjB2MjBILTN6Ii8+CiAgICAgICAgPHBhdGggZmlsbD0idXJsKCNhKSIgZmlsbC1ydWxlPSJub256ZXJvIiBkPSJNMTAuNDkyIDNDNi4zNTMgMyAzIDYuMzYgMyAxMC41YzAgNC4xNCAzLjM1MyA3LjUgNy40OTIgNy41QzE0LjY0IDE4IDE4IDE0LjY0IDE4IDEwLjUgMTggNi4zNiAxNC42NCAzIDEwLjQ5MiAzem0zLjE4IDEyTDEwLjUgMTMuMDg4IDcuMzI3IDE1bC44NC0zLjYwN0w1LjM3IDguOTdsMy42OS0uMzE1TDEwLjUgNS4yNWwxLjQ0IDMuMzk4IDMuNjkuMzE1LTIuNzk4IDIuNDIyLjg0IDMuNjE1eiIgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoLTMgLTMpIi8+CiAgICA8L2c+Cjwvc3ZnPgo=">
					Advertise
				</div>
				<div class="ft-2-jr">
					<img
						src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxOCIgaGVpZ2h0PSIxNyIgdmlld0JveD0iMCAwIDE4IDE3Ij4KICAgIDxkZWZzPgogICAgICAgIDxsaW5lYXJHcmFkaWVudCBpZD0iYSIgeDE9IjAlIiB4Mj0iODYuODc2JSIgeTE9IjAlIiB5Mj0iODAuMjAyJSI+CiAgICAgICAgICAgIDxzdG9wIG9mZnNldD0iMCUiIHN0b3AtY29sb3I9IiNGRkQ4MDAiLz4KICAgICAgICAgICAgPHN0b3Agb2Zmc2V0PSIxMDAlIiBzdG9wLWNvbG9yPSIjRkZBRjAwIi8+CiAgICAgICAgPC9saW5lYXJHcmFkaWVudD4KICAgIDwvZGVmcz4KICAgIDxnIGZpbGw9Im5vbmUiIGZpbGwtcnVsZT0iZXZlbm9kZCI+CiAgICAgICAgPHBhdGggZD0iTS0xLTFoMjB2MjBILTF6Ii8+CiAgICAgICAgPHBhdGggZmlsbD0idXJsKCNhKSIgZmlsbC1ydWxlPSJub256ZXJvIiBkPSJNMTYuNjY3IDVIMTQuODVjLjA5Mi0uMjU4LjE1LS41NDIuMTUtLjgzM2EyLjQ5NyAyLjQ5NyAwIDAgMC00LjU4My0xLjM3NUwxMCAzLjM1bC0uNDE3LS41NjdBMi41MSAyLjUxIDAgMCAwIDcuNSAxLjY2N2EyLjQ5NyAyLjQ5NyAwIDAgMC0yLjUgMi41YzAgLjI5MS4wNTguNTc1LjE1LjgzM0gzLjMzM2MtLjkyNSAwLTEuNjU4Ljc0Mi0xLjY1OCAxLjY2N2wtLjAwOCA5LjE2NkExLjY2IDEuNjYgMCAwIDAgMy4zMzMgMTcuNWgxMy4zMzRhMS42NiAxLjY2IDAgMCAwIDEuNjY2LTEuNjY3VjYuNjY3QTEuNjYgMS42NiAwIDAgMCAxNi42NjcgNXptMCA2LjY2N0gzLjMzM3YtNWg0LjIzNEw1LjgzMyA5LjAyNWwxLjM1Ljk3NSAxLjk4NC0yLjdMMTAgNi4xNjdsLjgzMyAxLjEzMyAxLjk4NCAyLjcgMS4zNS0uOTc1LTEuNzM0LTIuMzU4aDQuMjM0djV6IiB0cmFuc2Zvcm09InRyYW5zbGF0ZSgtMSAtMSkiLz4KICAgIDwvZz4KPC9zdmc+Cg==">

					Gift Cards
				</div>
				<div class="ft-2-jr">
					<img
						src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxNSIgaGVpZ2h0PSIxNSIgdmlld0JveD0iMCAwIDE1IDE1Ij4KICAgIDxkZWZzPgogICAgICAgIDxsaW5lYXJHcmFkaWVudCBpZD0iYSIgeDE9IjAlIiB4Mj0iODYuODc2JSIgeTE9IjAlIiB5Mj0iODAuMjAyJSI+CiAgICAgICAgICAgIDxzdG9wIG9mZnNldD0iMCUiIHN0b3AtY29sb3I9IiNGRkQ4MDAiLz4KICAgICAgICAgICAgPHN0b3Agb2Zmc2V0PSIxMDAlIiBzdG9wLWNvbG9yPSIjRkZBRjAwIi8+CiAgICAgICAgPC9saW5lYXJHcmFkaWVudD4KICAgIDwvZGVmcz4KICAgIDxnIGZpbGw9Im5vbmUiIGZpbGwtcnVsZT0iZXZlbm9kZCI+CiAgICAgICAgPHBhdGggZD0iTS0yLTNoMjB2MjBILTJ6Ii8+CiAgICAgICAgPHBhdGggZmlsbD0idXJsKCNhKSIgZmlsbC1ydWxlPSJub256ZXJvIiBkPSJNOS41IDNDNS4zNiAzIDIgNi4zNiAyIDEwLjUgMiAxNC42NCA1LjM2IDE4IDkuNSAxOGM0LjE0IDAgNy41LTMuMzYgNy41LTcuNUMxNyA2LjM2IDEzLjY0IDMgOS41IDN6bS43NSAxMi43NWgtMS41di0xLjVoMS41djEuNXptMS41NTMtNS44MTNsLS42NzYuNjljLS41NC41NDgtLjg3Ny45OTgtLjg3NyAyLjEyM2gtMS41di0uMzc1YzAtLjgyNS4zMzgtMS41NzUuODc3LTIuMTIzbC45My0uOTQ1Yy4yNzgtLjI3LjQ0My0uNjQ1LjQ0My0xLjA1NyAwLS44MjUtLjY3NS0xLjUtMS41LTEuNVM4IDcuNDI1IDggOC4yNUg2LjVhMyAzIDAgMSAxIDYgMGMwIC42Ni0uMjcgMS4yNi0uNjk3IDEuNjg4eiIgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoLTIgLTMpIi8+CiAgICA8L2c+Cjwvc3ZnPgo=">

					Help Center

				</div>
				<div class="ft-2-jr">@2007-2024 Flipcart.com</div>

				<div class="ft-2-jr" id="last-jr">
					<img id="ft-cards"
						src="https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/payment-method_69e7ec.svg">


				</div>


			</div>
	</footer>




	<script src="script.js"></script>




</body>
</html>





