<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>


<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>User Login</title>


<%@include file="component/allcss.jsp"%>


<!-- Font Awesome -->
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

    background-repeat:no-repeat;

}



/* Login Card */


.login-card{


    width:450px;

    padding:35px;

    border-radius:20px;

    background:rgba(255,255,255,0.95);

    backdrop-filter:blur(10px);


    box-shadow:
    0 15px 35px rgba(0,0,0,0.25);


}



/* Center */


.full-height-center{


    min-height:100vh;

    display:flex;

    justify-content:center;

    align-items:center;


}



/* Title */


.login-title{


    color:#0d6efd;

    font-weight:700;

}




/* Input */


.form-control{


    height:48px;

    border-radius:12px;


}



.form-control:focus{


    border-color:#0d6efd;

    box-shadow:
    0 0 8px rgba(13,110,253,0.4);


}



/* Password */


.password-wrapper{

    position:relative;

}



.password-wrapper input{

    padding-right:45px;

}



#togglePassword{


    position:absolute;

    right:15px;

    top:50%;

    transform:translateY(-50%);

    cursor:pointer;

    color:#555;


}



/* Login Button */


.btn-login{


    height:55px;

    width:100%;


    border:none;

    border-radius:30px;


    color:white;

    font-size:18px;

    font-weight:600;


    background:
    linear-gradient(
    90deg,
    #0d6efd,
    #00c6ff,
    #198754
    );


    background-size:200% auto;


    transition:0.5s;


    box-shadow:
    0 8px 20px rgba(13,110,253,0.4);


}



.btn-login:hover{


    background-position:right center;

    transform:translateY(-2px);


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


    box-shadow:
    0 5px 15px rgba(0,0,0,0.3);


    z-index:9999;


}



</style>


</head>



<body>



<%@include file="component/navbar.jsp"%>





<!-- Logout Success Toast -->


<c:if test="${not empty succMsg}">


<div id="successToast" class="toast-popup">

<i class="fa-solid fa-circle-check"></i>

${succMsg}

</div>


<c:remove var="succMsg" scope="session"/>


<script>


setTimeout(function(){

document.getElementById("successToast").style.display="none";

},4000);


</script>


</c:if>






<div class="container full-height-center">


<div class="login-card">



<h2 class="text-center login-title mb-4">


<i class="fa-solid fa-user-lock"></i>

User Login


</h2>





<!-- Error Message -->


<c:if test="${not empty errorMsg}">


<p class="text-center text-danger fs-5">

${errorMsg}

</p>


<c:remove var="errorMsg" scope="session"/>


</c:if>






<form action="userLogin" method="post">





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



<div class="password-wrapper">


<input type="password"
name="password"
id="password"
class="form-control"
placeholder="Enter password"
required>



<i class="fa-regular fa-eye"
id="togglePassword"></i>


</div>


</div>






<div class="text-end mb-3">


<a href="forgot_password.jsp"
class="text-decoration-none">

Forgot Password?

</a>


</div>







<button type="submit"
class="btn-login">


<i class="fa-solid fa-right-to-bracket"></i>

Login


</button>






</form>







<p class="text-center mt-4">


Don't have an account?


<a href="signup.jsp"
class="text-danger text-decoration-none fw-bold">

Sign Up

</a>


</p>




</div>


</div>







<script>


const togglePassword =
document.querySelector("#togglePassword");


const password =
document.querySelector("#password");



togglePassword.addEventListener("click",function(){


const type =
password.getAttribute("type")==="password"
?
"text"
:
"password";



password.setAttribute("type",type);



this.classList.toggle("fa-eye-slash");



});


</script>





</body>

</html>