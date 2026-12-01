<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>About MediSphere</title>


<%@ include file="component/allcss.jsp" %>


<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">


<style>


body{

background:

linear-gradient(
135deg,
rgba(13,110,253,.85),
rgba(25,135,84,.85)
),
url("img/bg1.jpg");


background-size:cover;

background-position:center;

min-height:100vh;

padding-top:90px;

}



/* Main Container */


.about-box{


width:90%;

max-width:1200px;

margin:auto;


background:rgba(255,255,255,.96);


padding:40px;


border-radius:25px;


box-shadow:

0 20px 50px rgba(0,0,0,.25);


}



/* Heading */


.title{


text-align:center;

font-weight:800;

font-size:38px;


background:

linear-gradient(
90deg,
#0d6efd,
#198754
);


-webkit-background-clip:text;

-webkit-text-fill-color:transparent;


}




.subtitle{


text-align:center;

color:#666;

font-size:18px;

margin-bottom:30px;


}




.about-text{


font-size:17px;

line-height:1.8;

color:#444;

text-align:justify;


}



.highlight{


color:#198754;

font-weight:700;


}



/* Feature Cards */


.feature-card{


height:100%;

background:white;


border-radius:18px;


padding:25px;


text-align:center;


box-shadow:

0 8px 20px rgba(0,0,0,.12);


transition:.3s;


}



.feature-card:hover{


transform:translateY(-8px);


}



.feature-card i{


font-size:35px;


color:#198754;


margin-bottom:15px;


}



.feature-card h5{


font-weight:700;


}



/* Section */


.section-title{


color:#0d6efd;

font-weight:700;

margin-top:35px;


}



/* Tech badges */


.tech span{


display:inline-block;


background:

linear-gradient(
90deg,
#0d6efd,
#198754
);


color:white;


padding:10px 18px;


border-radius:30px;


margin:6px;


font-weight:600;


}



</style>


</head>



<body>



<%@ include file="component/navbar.jsp" %>





<div class="about-box">



<h1 class="title">

<i class="fa-solid fa-hospital"></i>

Welcome to MediSphere

</h1>



<p class="subtitle">

Smart Healthcare Management System

</p>





<p class="about-text">


<span class="highlight">
MediSphere
</span>

is a modern Hospital Management System designed to make healthcare services
faster, smarter, and more accessible.

The platform helps patients book appointments, connect with doctors,
and manage healthcare services through a secure digital platform.


</p>



<p class="about-text">

Our mission is to reduce paperwork, improve communication between doctors
and patients, and provide a smooth healthcare experience using modern
technology.

</p>





<h3 class="section-title text-center">

<i class="fa-solid fa-star"></i>

Key Features

</h3>




<div class="row mt-4">


<div class="col-md-4 mb-4">


<div class="feature-card">


<i class="fa-solid fa-calendar-check"></i>


<h5>Online Appointment</h5>


<p>

Easy doctor appointment booking anytime.

</p>


</div>


</div>






<div class="col-md-4 mb-4">


<div class="feature-card">


<i class="fa-solid fa-user-doctor"></i>


<h5>Doctor Management</h5>


<p>

Doctors can manage appointments and patients.

</p>


</div>


</div>






<div class="col-md-4 mb-4">


<div class="feature-card">


<i class="fa-solid fa-user-shield"></i>


<h5>Admin Control</h5>


<p>

Complete hospital management dashboard.

</p>


</div>


</div>





<div class="col-md-4 mb-4">


<div class="feature-card">


<i class="fa-solid fa-file-medical"></i>


<h5>Medical Records</h5>


<p>

Secure patient information management.

</p>


</div>


</div>






<div class="col-md-4 mb-4">


<div class="feature-card">


<i class="fa-solid fa-lock"></i>


<h5>Secure Login</h5>


<p>

Authentication for patients and doctors.

</p>


</div>


</div>







<div class="col-md-4 mb-4">


<div class="feature-card">


<i class="fa-solid fa-headset"></i>


<h5>24×7 Support</h5>


<p>

Better healthcare assistance.

</p>


</div>


</div>



</div>







<h3 class="section-title">

🎯 Our Mission

</h3>


<p class="about-text">

To provide a reliable healthcare platform that connects patients and
healthcare professionals while improving hospital efficiency and patient care.

</p>







<h3 class="section-title">

🚀 Technologies Used

</h3>



<div class="tech text-center mt-3">


<span>Java</span>

<span>JSP</span>

<span>Jakarta Servlet</span>

<span>JDBC</span>

<span>MySQL</span>

<span>HTML5</span>

<span>CSS3</span>

<span>Bootstrap</span>

<span>JavaScript</span>

<span>Apache Tomcat 10</span>



</div>




</div>





<%@ include file="component/footer.jsp" %>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>