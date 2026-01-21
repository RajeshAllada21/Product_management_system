<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2>Add your Product Here</h2>
	<form:form action="data" method="post" modelAttribute="pro">
		<table>
			<tr>
				<td>ProductId:</td>
				<td><form:input path="productId"/></td>
				<td><form:errors path="productId" cssClass="error"/></td>
			<tr>
			<tr>
				<td>ProductName:</td>
				<td><form:input path="productName"/></td>
				 <td><form:errors path="productName" cssClass="error"/></td>
			<tr>
			<tr>
				<td>ProductPrice:</td>
				<td><form:input path="productPrice"/></td>
				 <td><form:errors path="productPrice" cssClass="error"/></td>
			<tr>
			<tr>
				<td><input type="submit"></td>
			</tr>
		</table>
	</form:form>
</body>
</html>