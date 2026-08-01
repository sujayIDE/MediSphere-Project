<%@ page import="com.db.DBConnect" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="com.dao.DoctorDao" %>
<%@ page import="com.entity.Doctor" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>MediSphere - Your Digital Health Companion</title>
    <%@ include file="component/allcss.jsp" %>
    <%@ include file="component/css.jsp" %>

    <style>
        .paint-card {
            box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
            height: 100%;
        }

        .doctor-card {
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .doctor-card .card-img-top {
            height: 200px;
            object-fit: cover;
        }

        .doctor-card .card-body {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .doctor-card .btn {
            margin-top: auto;
        }

        .card-container {
            margin-bottom: 30px;
        }
    </style>
</head>

<body>
    <%@ include file="component/navbar.jsp" %>

    <br><br><br>

    <!-- Carousel -->
    <div id="carouselExampleIndicators" class="carousel slide mt-4 mb-4" data-bs-ride="carousel">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active"></button>
            <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1"></button>
            <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2"></button>
        </div>
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="img/med_main1.jpg" class="d-block w-100" alt="Order Medicine" height="500px">
            </div>
            <div class="carousel-item">
                <img src="img/med_main2.jpg" class="d-block w-100" alt="Consult Doctors Online" height="500px">
            </div>
            <div class="carousel-item">
                <img src="img/img1.jpg" class="d-block w-100" alt="Fast Delivery" height="500px">
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
        </button>
    </div>

    <!-- Why Choose Section -->
    <div class="container mb-4">
        <h2 class="text-center">Why Choose MediSphere?</h2>
        <div class="row">
            <div class="col-md-8 p-5">
                <div class="row">
                    <div class="col-md-6">
                        <div class="card paint-card">
                            <div class="card-body">
                                <h4 class="text-success">100% Genuine Medicines</h4>
                                <p>We deliver only certified medicines from licensed pharmacies to your doorstep.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card paint-card">
                            <div class="card-body">
                                <h4 class="text-success">24/7 Online Booking</h4>
                                <p>Book appointments with verified doctors at your convenience anytime, anywhere.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 mt-4">
                        <div class="card paint-card">
                            <div class="card-body">
                                <h4 class="text-success">Fast Delivery</h4>
                                <p>Get your medicines delivered within hours with real-time tracking support.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 mt-4">
                        <div class="card paint-card">
                            <div class="card-body">
                                <h4 class="text-success">eConsultation</h4>
                                <p>Talk to health professionals through our secure video consultation platform.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <img class="p-2 m-2" src="img/med_delivery.png" style="height:420px;">
            </div>
        </div>
    </div>

    <!-- Doctors Section -->
    <%
        DoctorDao dao = new DoctorDao(DBConnect.getConn());
        List<Doctor> doctorList = dao.getAllDoctor();
    %>

    <div class="container mb-5">
        <h2 class="text-center mb-4">Our Top Doctors</h2>
        <div class="row">
            <% for (Doctor d : doctorList) { %>
                <div class="col-md-3 card-container">
                    <div class="card paint-card doctor-card">
                        <img src="doctor_img/<%= d.getPhoto() %>" class="card-img-top" alt="<%= d.getFullName() %>">
                        <div class="card-body">
                            <h5 class="card-title"><%= d.getFullName() %></h5>
                            <p class="text-muted"><%= d.getSpecialist() %></p>
                            <p><strong>Qualification:</strong> <%= d.getQualification() %></p>
                            <p><strong>Email:</strong> <%= d.getEmail() %></p>
                            <a href="user_appointment.jsp?docId=<%= d.getId() %>&docName=<%= d.getFullName() %>" class="btn btn-primary">Book Now</a>
                        </div>
                    </div>
                </div>
            <% } %>
        </div>
    </div>

    <!-- CEO Message -->
    <section class="message-container">
        <div class="message-header">
            <h2 class="header-text">Message from Our Founder</h2>
        </div>
        <div class="message-content">
            <img src="img/ceo" alt="CEO MediSphere">
            <div class="message-text">
                <p class="mb-3">At MediSphere, we believe healthcare should be accessible with a click. Our platform simplifies how you access medicines, schedule appointments, and consult doctors all from your phone.</p>
                <p class="mb-3">We have built MediSphere to serve millions of people who want affordable, reliable, and fast healthcare solutions.</p>
                <p class="mb-3"><strong><em>Stay Safe. Stay Healthy.</em></strong></p>
                <h2 class="name">Sujay Chimane</h2>
                <span><b>CEO & Founder, MediSphere</b></span>
            </div>
        </div>
    </section>

    <!-- Why MediSphere Banner -->
    <section class="section why-choose-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6 mb-4">
                    <h2 class="mb-3">Why MediSphere?</h2>
                    <p>MediSphere is your one-stop digital health partner. With a vast pharmacy network, online consultations, and express delivery services, we are transforming how healthcare is accessed across India.</p>
                </div>
                <div class="col-md-6 mb-4 d-flex justify-content-end">
                    <img src="img/med_banner.jpg" style="transform: rotateY(20deg); box-shadow: 10px 10px 30px rgba(0, 0, 0, 0.5);">
                </div>
            </div>
        </div>
    </section>

    <%@ include file="component/footer.jsp" %>
</body>
</html>
