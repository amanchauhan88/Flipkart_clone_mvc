/**
 * 
 */










function addToCartFun(ele) {
	console.log("Add to Cart")
	console.log(ele);


	var filteredData = cartData.filter(function(item) {
		if (item.title === ele.title) {
			return ele
		}
	})

	if (filteredData.length > 0) {
		alert("Product has already added to cart")
		return
	}

	// Initialize count and validate price
	ele.count = ele.count || 1; // Default count to 1 if not defined
	ele.price = ele.price || 0; // Ensure price is defined 

	cartData.push(ele)
	localStorage.setItem("cartData", JSON.stringify(cartData))

	alert("Product has added to the cart")
	window.location.href = "product.jsp"
}








function sortByPrice() {
	var value = document.querySelector("#sortByPrice").value
	if (value === "lth") {
		productData.sort(function(a, b) {
			return a.price - b.price
		})
	}
	else if (value === "htl") {
		productData.sort(function(a, b) {
			return b.price - a.price
		})
	} else {
		window.location.href = "index.html"
	}
	displayData(productData)
}

function sortByName() {
	var value = document.querySelector("#sortByName").value
	if (value === "asc") {
		productData.sort(function(a, b) {
			if (a.title > b.title) {
				return m

			}
			else if (b.title > a.title) {
				return -1
			}
			else {
				return 0
			}
		})
	}
	else if (value === "des") {
		productData.sort(function(a, b) {
			if (a.title > b.title) {
				return -1
			}
			else if (b.title > a.title) {
				return 1
			}
			else {
				return 0
			}
		})
	} else {
		window.location.href = "product.jsp"
	}
	displayData(productData)
}

function filterByCategory() {
	var value = document.querySelector("#filterByCategory").value
	if (value.length == 0) {
		window.location.href = "product.jsp"
	}
	var filteredData = productData.filter(function(ele) {
		if (ele.category === value) {
			return ele
		}
	})
	displayData(filteredData)
}

function resetFun() {
	window.location.href = "product.jsp"

}

function cartPage() {
	window.location.href = "cart.jsp"
}
