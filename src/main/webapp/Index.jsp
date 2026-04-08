<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="in.my.model.User" %>
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

</head>
<body>


<%
	User user = (User) session.getAttribute("session_user");

	if (user == null) {
		response.sendRedirect("Login.html");
		return;
	}else{
		response.sendRedirect("home.jsp");

	}
	
%>


<h1>hello</h1>

</body>
</html>