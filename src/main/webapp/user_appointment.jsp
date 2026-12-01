<%@ page import="com.db.DBConnect" %>
<%@ page import="com.dao.DoctorDao" %>
<%@ page import="com.entity.Doctor" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>


<%

response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);


String docId=request.getParameter("docId");
String docName=request.getParameter("docName");


LocalDate tomorrow=LocalDate.now().plusDays(1);

String minDate=tomorrow.format(
DateTimeFormatter.ofPattern("yyyy-MM-dd")
);

%>


<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Book Appointment</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">


<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">


<style>


body{

background:
linear-gradient(135deg,
rgba(13,110,253,.85),
rgba(25,135,84,.85)),
url("img/bg1.jpg");


background-size:cover;

background-position:center;

min-height:100vh;

padding-top:90px;

}



/* Left Section */


.health-section{

color:white;

text-align:center;

padding:30px;

}



.doctor-img{

width:220px;

height:220px;

border-radius:50%;

object-fit:cover;

border:8px solid white;

box-shadow:
0 10px 30px rgba(0,0,0,.4);

}



.health-section h1{

font-weight:800;

margin-top:25px;

}



.feature{

background:rgba(255,255,255,.2);

padding:12px;

border-radius:30px;

margin:12px;

font-size:17px;

}



/* Form Card */


.appointment-card{

background:white;

border-radius:25px;

padding:35px;

box-shadow:
0 20px 50px rgba(0,0,0,.3);

}



.title{

font-weight:800;

color:#198754;

}



label{

font-weight:600;

}



.form-control{

height:45px;

border-radius:12px;

}



textarea.form-control{

height:auto;

}



.form-control:focus{

border-color:#198754;

box-shadow:
0 0 10px rgba(25,135,84,.3);

}




.book-btn{


background:

linear-gradient(
90deg,
#198754,
#20c997,
#0d6efd
);


background-size:200%;


color:white;

border:none;

border-radius:30px;

padding:12px;

font-size:18px;

font-weight:700;

transition:.5s;


}



.book-btn:hover{

background-position:right;

transform:translateY(-2px);

}



/* Alert */


.alert{

position:fixed;

right:25px;

bottom:25px;

z-index:9999;

border-radius:12px;

}


</style>


<script>

window.onload=function(){

setTimeout(function(){

let alert=document.querySelector(".alert");

if(alert){

alert.style.display="none";

}

},3000);

}

</script>


</head>


<body>


<%@include file="component/navbar.jsp"%>



<c:if test="${not empty succMsg}">

<div class="alert alert-success">

<i class="fa-solid fa-circle-check"></i>

${succMsg}

</div>

</c:if>



<c:if test="${not empty errorMsg}">

<div class="alert alert-danger">

<i class="fa-solid fa-circle-xmark"></i>

${errorMsg}

</div>

</c:if>





<div class="container">


<div class="row align-items-center justify-content-center">



<!-- Left Healthcare Banner -->


<div class="col-lg-4">


<div class="health-section">


<img src="img/doctor.jpg"
class="doctor-img">


<h1>

Your Health,
Our Priority

</h1>


<p>

Book appointments with trusted doctors anytime.

</p>



<div class="feature">

<i class="fa-solid fa-user-doctor"></i>

Expert Doctors

</div>



<div class="feature">

<i class="fa-solid fa-clock"></i>

Quick Appointment

</div>



<div class="feature">

<i class="fa-solid fa-heart-pulse"></i>

Quality Healthcare

</div>



</div>


</div>





<!-- Appointment Form -->


<div class="col-lg-7">


<div class="appointment-card">



<h2 class="title text-center mb-4">

<i class="fa-solid fa-calendar-check"></i>

Book Appointment

</h2>




<form action="appAppointment" method="post"
class="row g-3">


<input type="hidden"
name="userid"
value="${userObj.id}">





<div class="col-md-6">

<label>Full Name</label>

<input type="text"
name="fullname"
class="form-control"
required>

</div>



<div class="col-md-6">

<label>Gender</label>


<select name="gender"
class="form-control"
required>


<option value="">Select</option>

<option>Male</option>

<option>Female</option>

<option>Others</option>


</select>


</div>




<div class="col-md-6">

<label>Age</label>

<input type="number"
name="age"
class="form-control"
required>

</div>




<div class="col-md-6">

<label>Appointment Date</label>

<input type="date"
name="appoint_date"
min="<%=minDate%>"
class="form-control"
required>


</div>




<div class="col-md-6">

<label>Email</label>

<input type="email"
name="email"
class="form-control"
required>

</div>




<div class="col-md-6">

<label>Phone Number</label>

<input type="text"
name="phno"
maxlength="10"
pattern="[0-9]{10}"
class="form-control"
required>


</div>




<div class="col-md-6">

<label>Disease</label>

<input type="text"
name="diseases"
class="form-control"
required>


</div>




<div class="col-md-6">

<label>Doctor</label>


<select name="doct"
class="form-control"
required>


<option value="<%=docId%>">

<%=docName%>

</option>


<%

DoctorDao dao=
new DoctorDao(DBConnect.getConn());

List<Doctor> doctors=
dao.getAllDoctor();


for(Doctor d:doctors){

%>


<option value="<%=d.getId()%>">

<%=d.getFullName()%>
-
<%=d.getSpecialist()%>

</option>


<%

}

%>


</select>


</div>




<div class="col-md-12">


<label>Full Address</label>


<textarea name="address"
rows="3"
class="form-control"
required></textarea>


</div>




<div class="col-md-6 mx-auto">


<button class="book-btn w-100">


<i class="fa-solid fa-calendar-plus"></i>

Book Now


</button>


</div>



</form>



</div>


</div>


</div>


</div>



<%@include file="component/footer.jsp"%>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>