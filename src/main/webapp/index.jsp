<%@ page import="com.db.DBConnect" %>
<%@ page import="com.dao.DoctorDao" %>
<%@ page import="com.entity.Doctor" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>MediSphere - Your Digital Health Companion</title>

<%@ include file="component/allcss.jsp"%>
<%@ include file="component/css.jsp"%>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

body{
    font-family:'Poppins',sans-serif;
    background:#f5f9ff;
}

/* HERO */

.hero{
    background:linear-gradient(135deg,#0d6efd,#00b894);
    color:white;
    padding:80px 0;
}

.hero h1{
    font-size:50px;
    font-weight:700;
}

.hero p{
    font-size:20px;
}

/* Cards */

.paint-card{
    border:none;
    border-radius:18px;
    overflow:hidden;
    transition:.4s;
    box-shadow:0 10px 25px rgba(0,0,0,.12);
    height:100%;
}

.paint-card:hover{
    transform:translateY(-10px);
    box-shadow:0 20px 40px rgba(0,0,0,.2);
}

.card-container{
    margin-bottom:30px;
}

/* Doctor Card */

.doctor-card img{
    height:240px;
    object-fit:cover;
    transition:.5s;
}

.doctor-card:hover img{
    transform:scale(1.08);
}

.doctor-card .card-body{
    text-align:center;
}

.doctor-card .btn{
    border-radius:30px;
    margin-top:15px;
}

/* Feature */

.feature-card{
    border-radius:20px;
    transition:.4s;
}

.feature-card:hover{
    background:#0d6efd;
    color:white;
}

/* Carousel */

.carousel img{
    border-radius:20px;
}

/* Titles */

.title{
    font-weight:700;
    color:#0d6efd;
}

/* Stats */

.stats{
    background:linear-gradient(135deg,#0d6efd,#00b894);
    color:white;
    padding:50px;
}

.stats h2{
    font-weight:700;
}

/* CEO */

.message-container{
    width:90%;
    margin:auto;
    margin-top:70px;
    margin-bottom:70px;
    border-radius:20px;
    overflow:hidden;
    box-shadow:0 10px 30px rgba(0,0,0,.15);
}

.message-header{
    background:#0d6efd;
    color:white;
    padding:25px;
    text-align:center;
}

.message-content{
    display:flex;
    align-items:center;
    gap:40px;
    padding:40px;
    background:white;
}

.message-content img{
    width:300px;
    border-radius:20px;
}

.message-text{
    line-height:30px;
}

.name{
    color:#0d6efd;
}

.why-choose-section{
    padding:70px 0;
    background:#eef7ff;
}

.why-choose-section img{
    width:100%;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,.2);
}

.btn-success{
    border-radius:30px;
    font-weight:600;
}

</style>

</head>

<body>

<%@ include file="component/navbar.jsp"%>

<br><br><br>

<section class="hero">

<div class="container">

<div class="row align-items-center">

<div class="col-md-6">

<h1>Your Health, Our Priority</h1>

<p>

Book appointments with experienced doctors,
order medicines online,
consult healthcare professionals,
and enjoy fast medicine delivery.

</p>

<br>

<a href="doctor.jsp" class="btn btn-light btn-lg">

Find Doctors

</a>

<a href="pharmacy.jsp" class="btn btn-outline-light btn-lg ms-3">

Order Medicine

</a>

</div>

<div class="col-md-6 text-center">

<img src="img/med_delivery.png" width="90%">

</div>

</div>

</div>

</section>

<div class="container mt-5">

<div id="carouselExampleIndicators" class="carousel slide" data-bs-ride="carousel">

<div class="carousel-indicators">

<button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active"></button>

<button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1"></button>

<button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2"></button>

</div>

<div class="carousel-inner">

<div class="carousel-item active">

<img src="img/med_main1.jpg" class="d-block w-100" height="500">

</div>

<div class="carousel-item">

<img src="img/med_main2.jpg" class="d-block w-100" height="500">

</div>

<div class="carousel-item">

<img src="img/img1.jpg" class="d-block w-100" height="500">

</div>

</div>

<button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">

<span class="carousel-control-prev-icon"></span>

</button>

<button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">

<span class="carousel-control-next-icon"></span>

</button>

</div>

</div>
<!-- Why Choose MediSphere -->

<div class="container mt-5">

    <h2 class="text-center title mb-5">Why Choose MediSphere?</h2>

    <div class="row">

        <div class="col-md-3 mb-4">
            <div class="card paint-card feature-card">
                <div class="card-body text-center">
                    <i class="fas fa-pills fa-3x text-success mb-3"></i>
                    <h5>Genuine Medicines</h5>
                    <p>100% authentic medicines from trusted pharmacies.</p>
                </div>
            </div>
        </div>

        <div class="col-md-3 mb-4">
            <div class="card paint-card feature-card">
                <div class="card-body text-center">
                    <i class="fas fa-user-md fa-3x text-primary mb-3"></i>
                    <h5>Expert Doctors</h5>
                    <p>Consult experienced specialists anytime.</p>
                </div>
            </div>
        </div>

        <div class="col-md-3 mb-4">
            <div class="card paint-card feature-card">
                <div class="card-body text-center">
                    <i class="fas fa-truck fa-3x text-warning mb-3"></i>
                    <h5>Fast Delivery</h5>
                    <p>Quick medicine delivery at your doorstep.</p>
                </div>
            </div>
        </div>

        <div class="col-md-3 mb-4">
            <div class="card paint-card feature-card">
                <div class="card-body text-center">
                    <i class="fas fa-video fa-3x text-danger mb-3"></i>
                    <h5>Online Consultation</h5>
                    <p>Video consultation from your home.</p>
                </div>
            </div>
        </div>

    </div>

</div>


<!-- Statistics -->

<section class="stats mt-5">

<div class="container">

<div class="row text-center">

<div class="col-md-3">
<h2>250+</h2>
<p>Doctors</p>
</div>

<div class="col-md-3">
<h2>50K+</h2>
<p>Patients</p>
</div>

<div class="col-md-3">
<h2>1 Lakh+</h2>
<p>Medicine Orders</p>
</div>

<div class="col-md-3">
<h2>24×7</h2>
<p>Support</p>
</div>

</div>

</div>

</section>


<%

DoctorDao dao = new DoctorDao(DBConnect.getConn());

List<Doctor> doctorList = dao.getAllDoctor();

%>

<!-- Doctors -->

<div class="container mt-5">

<h2 class="text-center title mb-5">

Meet Our Specialists

</h2>

<div class="row">

<%

for(Doctor d:doctorList){

%>

<div class="col-lg-3 col-md-6 mb-4">

<div class="card paint-card doctor-card">

    <img src="<%=request.getContextPath()%>/img/<%=d.getPhoto()%>"
         class="card-img-top"
         style="height:240px; object-fit:cover;">
<div class="card-body">

<h5>

<%=d.getFullName()%>

</h5>

<p class="text-primary">

<%=d.getSpecialist()%>

</p>

<p>

<b>Qualification</b><br>

<%=d.getQualification()%>

</p>

<p style="font-size:14px">

<%=d.getEmail()%>

</p>

<a href="user_appointment.jsp?docId=<%=d.getId()%>&docName=<%=d.getFullName()%>"

class="btn btn-success w-100">

Book Appointment

</a>

</div>

</div>

</div>

<%

}

%>

</div>

</div>


<!-- Founder -->

<section class="message-container">

<div class="message-header">

<h2>Message From Our Founder</h2>

</div>

<div class="message-content">

<img src="img/ceo.jpg">

<div class="message-text">

<h3 class="name">

Sujay Chimane

</h3>

<h5 class="text-secondary">

CEO & Founder

</h5>

<br>

<p>

Healthcare should be simple, affordable,
and available for everyone.

MediSphere connects patients, doctors,
and pharmacies through one secure digital platform,
making healthcare accessible anytime and anywhere.

</p>

<p>

Our mission is to improve healthcare with technology,
providing trusted doctors, genuine medicines,
and a seamless online healthcare experience.

</p>

<h5 class="text-success">

Stay Safe • Stay Healthy • Stay Connected

</h5>

</div>

</div>

</section>


<!-- Banner -->

<section class="why-choose-section">

<div class="container">

<div class="row align-items-center">

<div class="col-md-6">

<h2 class="title">

Why Millions Choose MediSphere

</h2>

<p class="mt-3">

Book doctor appointments,
order medicines,
manage prescriptions,
consult specialists online,
and receive healthcare services—
all in one trusted platform.

</p>

<a href="doctor.jsp"

class="btn btn-primary mt-3">

Get Started

</a>

</div>

<div class="col-md-6">

<img src="img/med_banner.jpg">

</div>

</div>

</div>

</section>


<%@ include file="component/footer.jsp"%>

</body>

</html>