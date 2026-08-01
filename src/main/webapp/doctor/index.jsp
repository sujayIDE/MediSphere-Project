<%@page import="com.entity.Doctor"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.DoctorDao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Doctor Dashboard</title>
<style type="text/css">
    .paint-card {
        box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
    }
</style>
<%@include file="../component/allcss.jsp"%>
</head>
<body>
    <!-- Check if Doctor is logged in, else redirect to login page -->
    <c:if test="${empty doctObj }">
        <c:redirect url="../doctor_login.jsp"></c:redirect>
    </c:if>

    <!-- Include Navbar -->
    <%@include file="navbar.jsp"%>

    <p class="text-center fs-3">Doctor Dashboard</p>

    <%
    Doctor d = (Doctor) session.getAttribute("doctObj");
    DoctorDao dao = new DoctorDao(DBConnect.getConn());
    %>

    <!-- Centered Appointment Count Card -->
    <div class="container mt-3">
        <div class="row">
            <!-- Centering the Card Horizontally -->
            <div class="col-md-4 mx-auto">
                <div class="card paint-card">
                    <div class="card-body text-center text-success">
                        <i class="far fa-calendar-check fa-3x"></i><br>
                        <p class="fs-4 text-center">
                            Total Appointments <br>
                            <%=dao.countAppointmentByDocotrId(d.getId())%>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>
