<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="in.my.model.User"%>
<%@ page import="java.util.*, in.my.model.CartItem"%>

<%@ page import="java.util.*, in.my.model.Product"%>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="product.css">
<title>Product</title>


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
	List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
	int cartLength;
	if (cartItems == null || cartItems.isEmpty()) {
		cartLength = 0;
	} else {
		cartLength = cartItems.size();
		//System.out.print(cartLength);

	}
	%>

	<%
	Integer ctLength = (Integer) session.getAttribute("cLength");
	int length = (ctLength == null) ? 0 : ctLength;
	%>







	<!-- ================= HEADER (OPTIONAL) ================= -->
	<header>
		<div class="nav-container">
			<div class="logo_Container" onclick="indexpage()">
				<div class="logo">
					<img
						src="https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/flipkart-plus_8d85f4.png" />
				</div>
				<div class="explore">
					<a href="#">
						<p>
							Explore <span class="plus-icon">Plus</span>
						</p> <img
						src="https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/plus_aef861.png" />
					</a>
				</div>
			</div>

			<div class="search">
				<div class="search-container">
					<input type="text" class="search-box"
						placeholder="Search for products, brands and more" />
					<button class="search-btn">
						<svg width="20" height="20" viewBox="0 0 17 18" class=""
							xmlns="http://www.w3.org/2000/svg">
                  <g fill="#2874F1" fill-rule="evenodd">
                    <path class="_34RNph"
								d="m11.618 9.897l4.225 4.212c.092.092.101.232.02.313l-1.465 1.46c-.081.081-.221.072-.314-.02l-4.216-4.203"></path>
                    <path class="_34RNph"
								d="m6.486 10.901c-2.42 0-4.381-1.956-4.381-4.368 0-2.413 1.961-4.369 4.381-4.369 2.42 0 4.381 1.956 4.381 4.369 0 2.413-1.961 4.368-4.381 4.368m0-10.835c-3.582 0-6.486 2.895-6.486 6.467 0 3.572 2.904 6.467 6.486 6.467 3.582 0 6.486-2.895 6.486-6.467 0-3.572-2.904-6.467-6.486-6.467"></path>
                  </g>
                </svg>
					</button>
				</div>
			</div>

			<!-- !- .....user.....  -->

			<div class="more_link">
				<a id="user-name"><%=user.getName()%></a> <i
					class="fa-solid fa-angle-down icon_more"></i>
				<div class="more_menu">
					<div class="more_menu_list">

						<a href="myProfile.jsp"> <i class="fa-solid fa-circle-user"></i>

							<p>My Profile</p>
						</a> <a href="home.jsp"> <i class="fa-solid fa-house"></i>
							<p>Home</p>
						</a> <a href="logout"> <i class="fa-solid fa-right-from-bracket"></i>
							<p onclick>Logout</p>
						</a>

					</div>
				</div>
			</div>
		</div>
	</header>



	<!-- ================= FILTER SECTION ================= -->
	<div id="filter-container">

		<div id="sc">
			<select name="sorting" id="sortByPrice" onchange="sortByPrice()">
				<option value="">Sort By Price</option>
				<option value="lth">Low to High</option>
				<option value="htl">High to Low</option>
			</select> <select name="sorting" id="sortByName" onchange="sortByName()">
				<option value="">Sort By Name</option>
				<option value="asc">Ascending</option>
				<option value="des">Descending</option>
			</select> <select name="sorting" id="filterByCategory"
				onchange="filterByCategory()">
				<option value="">Filter By Category</option>
				<option value="men's clothing">Men</option>
				<option value="electronics">Electronics</option>
				<option value="jewelery">Jewelery</option>
				<option value="Kid's cloths">kids</option>
				<option value="Grocery">Grocery</option>
				<option value="Men's Shoes">Men's Shoes</option>
				<option value="Women's Shoes">Women"s Shoes</option>


			</select>

		</div>
		<div style="padding: 0px;" id="cart-sup">
			<i class="fa-solid fa-cart-shopping"></i>
			<p id="cart" onclick="window.location.href= 'cart'">
				<span id="product-count"><%=length%></span>
			</p>
		</div>

		<button id="reset-button" onclick="resetFun()">Reset</button>

	</div>

	<!--Product Container Section-->
	<div id="products-container"></div>

	<!-- ================= PRODUCTS CONTAINER ================= -->
	<div id="products-container">

		<%
		List<Product> products = (List<Product>) request.getAttribute("products");

		if (products != null && !products.isEmpty()) {
			for (Product p : products) {
		%>
		<div>
			<img src="<%=p.getImage()%>" alt="product">

			<h3>
				<%=p.getTitle().length() > 15 ? p.getTitle().substring(0, 15) + "..." : p.getTitle()%>
			</h3>

			<p>
				₹
				<%=p.getPrice()%></p>

			<span>⭐ <%=p.getRating() != null ? p.getRating().getRate() : 0%></span>



			<button class="btn1" onclick="addToCart(<%=p.getId()%>)">
				Add to Cart</button>
		</div>
		<%
		}
		} else {
		%>
		<h2>No Products Found</h2>

		<%
		}
		%>

	</div>

	<!-- ================= JS SECTION ================= -->
	<script>
function addToCart(id){
    window.location.href = "addToCart?id=" + id;
}

function cartPage(){
    window.location.href = "cart.jsp";
}

function sortByPrice(value){
    if(value !== ""){
        window.location.href = "products?sortPrice=" + value;
    }
}

function sortByName(value){
    if(value !== ""){
        window.location.href = "products?sortName=" + value;
    }
}

function filterByCategory(value){
    if(value !== ""){
        window.location.href = "products?category=" + value;
    }
}

function resetFun(){
    window.location.href = "products";
}
</script>


</body>

</html>