 <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*, in.my.model.CartItem"%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<title>My Cart</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f1f3f6;
}

h2 {
	text-align: center;
	margin-top: 20px;
}

table {
	width: 90%;
	margin: 20px auto;
	border-collapse: collapse;
	background: white;
}

th, td {
	padding: 12px;
	text-align: center;
	border-bottom: 1px solid #ddd;
}

th {
	background: #2874f0;
	color: white;
}

img {
	width: 80px;
	height: auto;
}

.total-row {
	font-size: 18px;
	font-weight: bold;
}

.empty-cart {
	text-align: center;
	font-size: 20px;
	margin-top: 40px;
}

.btn {
	padding: 8px 12px;
	background: #2874f0;
	color: white;
	border: none;
	cursor: pointer;
	border-radius: 4px;
}

.btn:hover {
	background: #0b5ed7;
}
</style>

</head>
<body>

	<h2>🛒 My Shopping Cart</h2>

	<%
	List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");

	
	int cartLength = cartItems.size();
	session.setAttribute("cLength", cartLength);

	double total = 0;
	%>




	<%
	if (cartItems == null || cartItems.isEmpty()) {
		response.sendRedirect("emptyCart"); // return;
	%>


	<%
	} else {
	%>

	<table>
		<tr>
			<th>Image</th>
			<th>Product</th>
			<th>Price</th>
			<th>Quantity</th>
			<th>Subtotal</th>
		</tr>

		<%
		for (CartItem item : cartItems) {
			double subTotal = item.getSubTotal();
			total += subTotal;
		%>
		<tr>
			<td><img
				src="<%=request.getContextPath()%>/<%=item.getImage()%>"></td>
			<td><%=item.getTitle()%></td>
			<td>₹ <%=item.getPrice()%></td>
			<td><%=item.getQuantity()%></td>
			<td>₹ <%=subTotal%></td>
		</tr>
		<%
		}
		%>


		<tr class="total-row">
			<td colspan="4">Total Amount</td>
			<td>₹ <%=total%></td>
		</tr>


	</table>

	<div style="text-align: center;">
		<button class="btn" onclick="window.location.href= 'products'">Continue
			Shopping</button>
	</div>

	<%
	}
	%>



</body>
</html>



