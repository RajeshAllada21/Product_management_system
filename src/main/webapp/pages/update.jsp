<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2 align="center">Update Page</h2>

<form action="data" method="post">
	<table>
		<tr>
			<td>ProductId:</td>
			<td><input type="text" name="ProductId"></td>
		<tr>
		<tr>
			<td>ProductName:</td>
			<td><input type="text" name="ProductName"></td>
		<tr>
		<tr>
			<td>ProductPrice:</td>
			<td><input type="text" name="ProductPrice"></td>
		<tr>
		<tr>
			<td><input type="submit"></td>
		</tr>
	</table>
	<h4>Update the data Based on Product Id</h4>
</form>
</body>
</html>