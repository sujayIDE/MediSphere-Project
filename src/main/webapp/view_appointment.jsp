<%@page import="com.entity.User"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDao"%>
<%@page import="com.entity.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>My Appointments</title>
    <%@include file="component/allcss.jsp"%>
    <style type="text/css">
        .paint-card {
            box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
        }
        .doctor-img {
            margin-top: 30px;
            width: 100%;
            height: auto;
        }
        body {
            padding-top: 70px; /* Adjust based on navbar height */
        }
    </style>
</head>
<body>
    <%@include file="component/navbar.jsp"%>

    <c:if test="${empty userObj}">
        <c:redirect url="user_login.jsp" />
    </c:if>

    <!-- Main content below navbar -->
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-9">
                <div class="card paint-card">
                    <div class="card-body">
                        <p class="fs-4 fw-bold text-center text-success">My Appointment List</p>
                        <table class="table table-bordered">
                            <thead>
                                <tr>
                                    <th>Full Name</th>
                                    <th>Gender</th>
                                    <th>Age</th>
                                    <th>Appointment Date</th>
                                    <th>Diseases</th>
                                    <th>Doctor Name</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    User user = (User) session.getAttribute("userObj");
                                    AppointmentDAO dao = new AppointmentDAO(DBConnect.getConn());
                                    List<Appointment> list = dao.getAllAppointmentByLoginUser(user.getId());
                                    DoctorDao dao2 = new DoctorDao(DBConnect.getConn());

                                    for (Appointment ap : list) {
                                        Doctor d = dao2.getDoctorById(ap.getDoctorId());
                                %>
                                <tr>
                                    <td><%= ap.getFullName() %></td>
                                    <td><%= ap.getGender() %></td>
                                    <td><%= ap.getAge() %></td>
                                    <td><%= ap.getAppoinDate() %></td>
                                    <td><%= ap.getDiseases() %></td>
                                    <td><%= (d != null) ? d.getFullName() : "Doctor Not Found" %></td>
                                    <td>
                                        <% if ("Pending".equalsIgnoreCase(ap.getStatus())) { %>
                                            <span class="badge bg-warning text-dark">Pending</span>
                                        <% } else if ("Confirmed".equalsIgnoreCase(ap.getStatus())) { %>
                                            <span class="badge bg-success">Confirmed</span>
                                        <% } else { %>
                                            <span class="badge bg-danger"><%= ap.getStatus() %></span>
                                        <% } %>
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Optional Doctor Image -->
            <div class="col-md-3">
                <img class="doctor-img" src="img/doctor" alt="Doctor Image">
            </div>
        </div>
    </div>

    <%@ include file="component/footer.jsp" %>
</body>
</html>
