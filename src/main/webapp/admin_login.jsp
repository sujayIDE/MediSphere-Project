<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login | MediSphere</title>

<%@include file="component/allcss.jsp"%>

<style>
body{
	background:linear-gradient(135deg,#74ebd5,#9face6);
	min-height:100vh;
}

.login-card{
	width:430px;
	margin:auto;
	margin-top:80px;
	background:#fff;
	border-radius:15px;
	box-shadow:0 10px 30px rgba(0,0,0,.25);
	padding:35px;
}

.login-icon{
	font-size:60px;
	color:#0d6efd;
	margin-bottom:15px;
}

.form-control{
	height:50px;
	border-radius:10px;
}

.btn-login{
	width:100%;
	height:50px;
	border:none;
	border-radius:30px;
	font-size:18px;
	font-weight:bold;
	color:white;
	background:linear-gradient(to right,#4facfe,#00f2fe);
	transition:.3s;
}

.btn-login:hover{
	transform:translateY(-2px);
	box-shadow:0 8px 20px rgba(0,0,0,.2);
}

.password-box{
	position:relative;
}

.password-box i{
	position:absolute;
	top:17px;
	right:18px;
	cursor:pointer;
	color:#666;
}

.toast-msg{
	position:fixed;
	right:30px;
	bottom:30px;
	background:#28a745;
	color:white;
	padding:15px 25px;
	border-radius:8px;
	font-weight:bold;
	box-shadow:0 5px 15px rgba(0,0,0,.2);
	z-index:9999;
}
</style>

</head>

<body>

<%@include file="component/navbar.jsp"%>

<div class="container">

	<div class="login-card">

		<div class="text-center">

			<i class="fa-solid fa-user-shield login-icon"></i>

			<h2 class="fw-bold">Admin Login</h2>

			<p class="text-muted">
				Welcome back to <b>MediSphere</b>
			</p>

		</div>

		<c:if test="${not empty succMsg}">
			<div class="alert alert-success text-center">
				${succMsg}
			</div>
			<c:remove var="succMsg" scope="session"/>
		</c:if>

		<c:if test="${not empty errorMsg}">
			<div class="alert alert-danger text-center">
				${errorMsg}
			</div>
			<c:remove var="errorMsg" scope="session"/>
		</c:if>

		<form action="adminLogin" method="post">

			<div class="mb-3">
				<label class="form-label">
					<i class="fa-solid fa-envelope"></i>
					Email Address
				</label>

				<input
					type="email"
					name="email"
					class="form-control"
					placeholder="Enter Email"
					required>
			</div>

			<div class="mb-4 password-box">

				<label class="form-label">
					<i class="fa-solid fa-lock"></i>
					Password
				</label>

				<input
					type="password"
					name="password"
					id="password"
					class="form-control"
					placeholder="Enter Password"
					required>

				<i class="fa-solid fa-eye" onclick="togglePassword()"></i>

			</div>

			<button class="btn-login">
				<i class="fa-solid fa-right-to-bracket"></i>
				Login
			</button>

		</form>

	</div>

</div>

<c:if test="${not empty logoutMsg}">
	<div id="toast" class="toast-msg">
		${logoutMsg}
	</div>

	<script>
		setTimeout(function(){
			document.getElementById("toast").style.display="none";
		},3000);
	</script>

	<c:remove var="logoutMsg" scope="session"/>
</c:if>

<script>
function togglePassword(){

	let pass=document.getElementById("password");

	if(pass.type==="password"){
		pass.type="text";
	}else{
		pass.type="password";
	}
}
</script>

</body>
</html>