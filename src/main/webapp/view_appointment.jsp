<%@page import="com.entity.User"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDao"%>
<%@page import="com.entity.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDAO"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Appointments</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">


<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">



<style>


body{

background:#f5f7fb;
padding-top:90px;

}



.appointment-card{

background:white;
border:none;
border-radius:18px;
box-shadow:0 5px 20px rgba(0,0,0,0.08);

}



.header-title{

color:#198754;
font-weight:700;

}



.table thead{

background:#0d6efd;
color:white;

}



.table{

border-radius:10px;
overflow:hidden;

}



.doctor-box{

background:white;
border-radius:18px;
padding:20px;
text-align:center;
box-shadow:0 5px 20px rgba(0,0,0,0.08);

}



.doctor-box img{

width:150px;
height:150px;
object-fit:cover;
border-radius:50%;

}



.badge{

padding:8px 15px;
border-radius:20px;

}


</style>


</head>



<body>


<%@include file="component/navbar.jsp"%>



<%

User user=(User)session.getAttribute("userObj");


if(user==null){

response.sendRedirect("user_login.jsp");
return;

}



AppointmentDAO dao=new AppointmentDAO(DBConnect.getConn());

List<Appointment> list=
dao.getAllAppointmentByLoginUser(user.getId());


DoctorDao doctorDao=
new DoctorDao(DBConnect.getConn());

%>





<div class="container">


<div class="row">



<div class="col-md-9">


<div class="card appointment-card">


<div class="card-body p-4">



<h3 class="text-center header-title mb-4">

<i class="fa-solid fa-calendar-check"></i>

My Appointment List

</h3>




<div class="table-responsive">


<table class="table table-bordered text-center align-middle">


<thead>


<tr>

<th>Name</th>

<th>Gender</th>

<th>Age</th>

<th>Date</th>

<th>Disease</th>

<th>Doctor</th>

<th>Status</th>


</tr>


</thead>



<tbody>


<%

if(list!=null && !list.isEmpty()){


for(Appointment ap:list){


Doctor d=doctorDao.getDoctorById(ap.getDoctorId());


%>



<tr>


<td>
<%=ap.getFullName()%>
</td>



<td>
<%=ap.getGender()%>
</td>



<td>
<%=ap.getAge()%>
</td>



<td>
<%=ap.getAppoinDate()%>
</td>



<td>
<%=ap.getDiseases()%>
</td>



<td>

<%=d!=null ? d.getFullName() : "Doctor Not Found"%>


</td>




<td>


<%

if("Pending".equalsIgnoreCase(ap.getStatus())){


%>


<span class="badge bg-warning text-dark">

Pending

</span>



<%

}else if("Confirmed".equalsIgnoreCase(ap.getStatus())){


%>



<span class="badge bg-success">

Confirmed

</span>



<%

}else{


%>


<span class="badge bg-danger">

<%=ap.getStatus()%>

</span>



<%

}


%>



</td>



</tr>



<%

}

}else{


%>


<tr>

<td colspan="7">

<div class="alert alert-info">

No appointments found.

</div>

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


</div>





<!-- Doctor Image Section -->


<div class="col-md-3">


<div class="doctor-box">


<img src="img/doctor.jpg"
alt="Doctor">



<h5 class="mt-3 text-primary">

<i class="fa-solid fa-user-doctor"></i>

Expert Doctors

</h5>


<p class="text-muted">

Book appointments with trusted doctors.

</p>


<a href="appointment.jsp"
class="btn btn-primary rounded-pill">

Book Appointment

</a>



</div>


</div>



</div>


</div>



<%@include file="component/footer.jsp"%>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>