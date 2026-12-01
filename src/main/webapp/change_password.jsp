<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password | MediSphere</title>

<%@ include file="component/allcss.jsp"%>

<style>

body{
	background:linear-gradient(135deg,#74ebd5,#9face6);
	min-height:100vh;
}

.password-card{
	width:480px;
	margin:70px auto;
	background:#fff;
	border-radius:15px;
	box-shadow:0 10px 30px rgba(0,0,0,.2);
	padding:35px;
}

.password-icon{
	font-size:60px;
	color:#0d6efd;
	margin-bottom:15px;
}

.form-control{
	height:50px;
	border-radius:10px;
}

.btn-change{
	width:100%;
	height:50px;
	border:none;
	border-radius:30px;
	font-size:18px;
	font-weight:bold;
	color:#fff;
	background:linear-gradient(to right,#4facfe,#00f2fe);
	transition:.3s;
}

.btn-change:hover{
	transform:translateY(-2px);
	box-shadow:0 8px 20px rgba(0,0,0,.2);
}

.password-box{
	position:relative;
}

.password-box i.eye{
	position:absolute;
	right:18px;
	top:42px;
	cursor:pointer;
	color:#777;
}

</style>

</head>

<body>

<%@ include file="component/navbar.jsp"%>

<c:if test="${empty userObj}">
	<c:redirect url="user_login.jsp"/>
</c:if>

<div class="container">

<div class="password-card">

<div class="text-center">

<i class="fa-solid fa-key password-icon"></i>

<h2 class="fw-bold">Change Password</h2>

<p class="text-muted">
Keep your MediSphere account secure.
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

<form action="userChangePassword" method="post">

<div class="mb-3 password-box">

<label class="form-label">
<i class="fa-solid fa-lock"></i>
New Password
</label>

<input
type="password"
name="newPassword"
id="newPassword"
class="form-control"
placeholder="Enter new password"
required>

<i class="fa-solid fa-eye eye"
onclick="togglePassword('newPassword',this)"></i>

</div>

<div class="mb-4 password-box">

<label class="form-label">
<i class="fa-solid fa-lock"></i>
Old Password
</label>

<input
type="password"
name="oldPassword"
id="oldPassword"
class="form-control"
placeholder="Enter old password"
required>

<i class="fa-solid fa-eye eye"
onclick="togglePassword('oldPassword',this)"></i>

</div>

<input
type="hidden"
name="uid"
value="${userObj.id}">

<button class="btn-change">

<i class="fa-solid fa-key"></i>

Update Password

</button>

</form>

</div>

</div>

<script>

function togglePassword(id,icon){

let input=document.getElementById(id);

if(input.type==="password"){

input.type="text";
icon.classList.remove("fa-eye");
icon.classList.add("fa-eye-slash");

}else{

input.type="password";
icon.classList.remove("fa-eye-slash");
icon.classList.add("fa-eye");

}

}

</script>

</body>
</html>