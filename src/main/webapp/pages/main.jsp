<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<style>
	body
	{
		
		height:100vh;
		wigth:100vw;
		display:flex;
		flex-direction:column;
		gap:20px;
		align-items:center;
		justify-content:center;
	
	}
	
	.main{
		
		height:500px;
		width:650px;
		display:flex;
		flex-direction:column;
		gap:20px;
		align-items:center;
		justify-content:center;
		background-color:lightBlue;
		border-radius:10px;
		
	}
	.button
	{
		height:20px;
		width:200px;;
		border-radius:10px;
		padding:20px 15px;
		font-size:20px;
		background-color:black;
		color:white;
		text-align:center;
	}
	h1
	{
		text-align:center;
	}
	a
	{
		text-decoration:none;
	}
	

</style>
</head>
<body>
	<h1>${msg}</h1>
	<div class="main">
		<a href="/insert1"><div class="button">Add</div></a>
		<a href="/update1"><div class="button">Update</div></a>
		<a href="/getdata"><div class="button">Retrieve</div></a>
		<a href="/delete1"><div class="button">Delete</div></a>
	</div>
	
</body>
</html>