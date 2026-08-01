<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Sign up</title>

<!-- Include all CSS (make sure Font Awesome is included) -->
<%@include file="component/allcss.jsp"%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style type="text/css">
.paint-card {
	width: 500px;
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
	padding: 25px 25px 0px 25px;
	margin-left: -95px;
	margin-top: -75px;
	border-radius: 25px;
}

.btns {
	font-size: 20px;
	font-weight: 600;
	color: #fff;
	cursor: pointer;
	height: 55px;
	text-align: center;
	border: none;
	background-size: 300% 100%;
	border-radius: 50px;
	transition: all .4s ease-in-out;
}

.btns:hover {
	background-position: 100% 0;
	transition: all .4s ease-in-out;
}

.btns {
	background-image: linear-gradient(to right, #25aae1, #4481eb, #04befe, #3f86ed);
	box-shadow: 0 4px 15px 0 rgba(65, 132, 234, 0.75);
}

/* Toast popup style */
.toast-popup {
	position: fixed;
	bottom: 30px;
	right: 30px;
	background-color: #dc3545; /* Red for error messages */
	color: white;
	padding: 16px 24px;
	border-radius: 6px;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
	z-index: 9999;
	display: none;
	animation: fadeInOut 4s forwards;
}

@keyframes fadeInOut {
	0% { opacity: 0; transform: translateY(20px); }
	10% { opacity: 1; transform: translateY(0); }
	90% { opacity: 1; transform: translateY(0); }
	100% { opacity: 0; transform: translateY(20px); display: none; }
}
</style>
</head>
<body>

<%@include file="component/navbar.jsp"%>
<br><br><br><br><br>

<!-- Toast for validation errors (password mismatch or other validation errors) -->
<c:if test="${not empty errorMsg}">
	<div id="errorToast" class="toast-popup">${errorMsg}</div>
	<c:remove var="errorMsg" scope="session" />
	<script>
		document.addEventListener("DOMContentLoaded", function () {
			let toast = document.getElementById("errorToast");
			toast.style.display = "block";
			setTimeout(() => toast.style.display = "none", 4000);
		});
	</script>
</c:if>

<!-- Toast for success message after registration -->
<c:if test="${not empty sucMsg}">
	<div id="successToast" class="toast-popup" style="background-color: #28a745;">${sucMsg}</div>
	<c:remove var="sucMsg" scope="session" />
	<script>
		document.addEventListener("DOMContentLoaded", function () {
			let toast = document.getElementById("successToast");
			toast.style.display = "block";
			setTimeout(() => toast.style.display = "none", 4000);
		});
	</script>
</c:if>

<div class="container p-5">
	<div class="row">
		<div class="col-md-4 offset-md-4">
			<div class="card paint-card">
				<div class="card-body">
					<h2 class="text-center">User Register</h2>

					<form action="user_register" method="post">
						<div class="mb-3">
							<i class="fa-solid fa-user"></i>
							<label class="form-label mt-2">Full Name</label>
							<input required name="fullname" type="text" class="form-control" placeholder="Enter your name" pattern="^[A-Za-z\s]+$" title="Only letters and spaces are allowed">
						</div>

						<div class="mb-3">
							<i class="fa-solid fa-envelope"></i>
							<label class="form-label">Email address</label>
							<input required name="email" type="email" class="form-control" placeholder="Enter your email" pattern="^[a-zA-Z0-9._%+-]+@gmail\.com$" title="Email must be in the format of yourname@gmail.com">
						</div>

						<div class="mb-3">
							<i class="fa-solid fa-lock"></i>
							<label class="form-label">New Password</label>
							<div class="input-group">
								<input id="password" required name="password" type="password" class="form-control" placeholder="Enter new password" 
								pattern="^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*])[A-Za-z\d!@#$%^&*]{8,}$" title="Password must contain at least one uppercase letter, one digit, and one special character. Minimum length is 8 characters.">
								<span class="input-group-text" onclick="togglePassword('password')">
									<i class="fa-solid fa-eye" style="cursor: pointer;"></i>
								</span>
							</div>
						</div>

						<div class="mb-3">
							<i class="fa-solid fa-lock"></i>
							<label class="form-label">Confirm Password</label>
							<div class="input-group">
								<input id="confirmPassword" required name="confirm_password" type="password" class="form-control" placeholder="Confirm your password">
								<span class="input-group-text" onclick="togglePassword('confirmPassword')">
									<i class="fa-solid fa-eye" style="cursor: pointer;"></i>
								</span>
							</div>
						</div>

						<button type="submit" class="btns col-md-12 mt-3">Register</button>

						<div class="text-center mt-3">
							<p>
								Already have an account? <a href="user_login.jsp">Login here</a>
							</p>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>
</div>

<!-- Add JavaScript to toggle password visibility -->
<script>
	function togglePassword(id) {
		var passwordField = document.getElementById(id);
		var type = passwordField.type === "password" ? "text" : "password";
		passwordField.type = type;
	}
</script>

</body>  
</html>
