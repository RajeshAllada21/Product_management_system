<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<table border="1" cellpadding="10">
		<tr>
			<th>ProductID</th>
			<th>ProductName</th>
			<th>ProductPrice</th>
		</tr>
		
		<c:if test="${not empty error}">
   			<tr><td colspan="3" align="center">No data found</td></tr>
		</c:if>
		
		<c:if test="${not empty msg2}">
			
				<tr>
					<td>${msg2.productId}</td>
					<td>${msg2.productName}</td>
					<td>${msg2.productPrice}</td>
				</tr>
			
		</c:if>
	</table>
</body>
</html>