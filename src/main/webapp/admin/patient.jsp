<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDao"%>
<%@page import="com.entity.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Patient Details</title>
<%@include file="../component/allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>
	<div class="col-md-12 p-3">
		<div class="card paint-card">
			<div class="card-body">
				<p class="fs-3 text-center">Patient Details</p>

				<!-- Filter by Date Range Form -->
				<form method="get" action="patient.jsp">
					<div class="row">
						<div class="col-md-3">
							<label class="form-label">Start Date</label>
							<input type="date" name="startDate" class="form-control" required>
						</div>
						<div class="col-md-3">
							<label class="form-label">End Date</label>
							<input type="date" name="endDate" class="form-control" required>
						</div>
						<div class="col-md-3">
							<button type="submit" class="btn btn-primary mt-4">Filter</button>
						</div>
					</div>
				</form>

				<!-- Display selected date range -->
				<%
					String startDate = request.getParameter("startDate");
					String endDate = request.getParameter("endDate");
					if (startDate != null && endDate != null) {
				%>
					<div class="mt-4">
						<h5>Filtered Date Range: <%= startDate %> to <%= endDate %></h5>
					</div>
				<%
					}
				%>

				<!-- Table displaying the patient details -->
				<table class="table mt-4">
					<thead>
						<tr>
							<th scope="col">Full Name</th>
							<th scope="col">Gender</th>
							<th scope="col">Age</th>
							<th scope="col">Appointment</th>
							<th scope="col">Email</th>
							<th scope="col">Mob No</th>
							<th scope="col">Diseases</th>
							<th scope="col">Doctor Name</th>
							<th scope="col">Address</th>
							<th scope="col">Status</th>
						</tr>
					</thead>
					<tbody>
						<%
							try {
								AppointmentDAO dao = new AppointmentDAO(DBConnect.getConn());
								DoctorDao dao2 = new DoctorDao(DBConnect.getConn());
								List<Appointment> list = null;

								if (startDate != null && endDate != null) {
									list = dao.getAppointmentsByDateRange(startDate, endDate);
								} else {
									list = dao.getAllAppointment();
								}

								for (Appointment ap : list) {
									Doctor d = dao2.getDoctorById(ap.getDoctorId());
						%>
						<tr>
							<td><%=ap.getFullName()%></td>
							<td><%=ap.getGender()%></td>
							<td><%=ap.getAge()%></td>
							<td><%=ap.getAppoinDate()%></td>
							<td><%=ap.getEmail()%></td>
							<td><%=ap.getPhNo()%></td>
							<td><%=ap.getDiseases()%></td>
							<td>
								<%= (d != null) ? d.getFullName() : "No doctor assigned" %>
							</td>
							<td><%=ap.getAddress()%></td>
							<td><%=ap.getStatus()%></td>
						</tr>
						<%
								}
							} catch (Exception e) {
								e.printStackTrace();
							}
						%>
					</tbody>
				</table>

				<!-- Print Button -->
				<button onclick="window.print();" class="btn btn-success mt-4">Print</button>

			</div>
		</div>
	</div>
</body>
</html>
