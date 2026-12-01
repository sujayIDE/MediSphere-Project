<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>


<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Doctor Login</title>


<%@include file="component/allcss.jsp"%>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">


<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">



<style>


body{

min-height:100vh;


background:
linear-gradient(
135deg,
rgba(13,110,253,0.85),
rgba(25,135,84,0.85)
),
url("img/bg1.jpg");


background-size:cover;

background-position:center;

}



/* Center */

.login-container{

min-height:100vh;

display:flex;

justify-content:center;

align-items:center;

}



/* Card */

.login-card{


width:450px;

padding:40px;


background:rgba(255,255,255,0.95);


border-radius:20px;


box-shadow:
0 15px 35px rgba(0,0,0,0.25);


backdrop-filter:blur(10px);


}



/* Title */

.title{


color:#198754;

font-weight:700;


}



/* Input */


.form-control{


height:48px;

border-radius:12px;


}


.form-control:focus{


border-color:#198754;


box-shadow:
0 0 8px rgba(25,135,84,0.4);


}




/* Button */


.btn-login{


height:55px;

border:none;

border-radius:30px;


font-size:18px;

font-weight:600;


color:white;


background:
linear-gradient(
90deg,
#198754,
#20c997,
#0dcaf0
);


background-size:200%;


transition:.5s;


box-shadow:
0 8px 20px rgba(25,135,84,.4);


}



.btn-login:hover{


background-position:right;


transform:translateY(-2px);


}



/* Password */

.password-box{

position:relative;

}


.password-box i{


position:absolute;

right:15px;

top:50%;

transform:translateY(-50%);

cursor:pointer;

color:#555;


}



/* Toast */


.toast-popup{


position:fixed;

bottom:30px;

right:30px;


background:#198754;

color:white;


padding:15px 25px;


border-radius:10px;


z-index:9999;


box-shadow:
0 5px 15px rgba(0,0,0,.3);


}



</style>


</head>



<body>



<%@include file="component/navbar.jsp"%>






<!-- Messages -->


<c:if test="${not empty succMsg}">


<div class="toast-popup">


<i class="fa-solid fa-circle-check"></i>

${succMsg}


</div>


<c:remove var="succMsg" scope="session"/>


</c:if>





<c:if test="${not empty errorMsg}">


<div class="alert alert-danger position-fixed bottom-0 end-0 m-4">


${errorMsg}


</div>


<c:remove var="errorMsg" scope="session"/>


</c:if>






<div class="container login-container">



<div class="login-card">



<h2 class="text-center title mb-4">


<i class="fa-solid fa-user-doctor"></i>


Doctor Login


</h2>






<form action="doctorLogin" method="post">





<div class="mb-3">


<label class="form-label fw-semibold">


<i class="fa-solid fa-envelope"></i>

Email Address


</label>


<input type="email"
name="email"
class="form-control"
placeholder="Enter your email"
required>


</div>






<div class="mb-3">


<label class="form-label fw-semibold">


<i class="fa-solid fa-lock"></i>

Password


</label>



<div class="password-box">


<input type="password"
name="password"
id="password"
class="form-control"
placeholder="Enter your password"
required>



<i class="fa-regular fa-eye"
id="togglePassword"></i>



</div>


</div>







<button class="btn-login w-100 mt-3">


<i class="fa-solid fa-right-to-bracket"></i>


Login


</button>




</form>




</div>


</div>







<script>


const togglePassword =
document.querySelector("#togglePassword");


const password =
document.querySelector("#password");



togglePassword.addEventListener("click",function(){


let type =
password.getAttribute("type")==="password"
?
"text"
:
"password";


password.setAttribute("type",type);



this.classList.toggle("fa-eye-slash");



});


</script>





<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>