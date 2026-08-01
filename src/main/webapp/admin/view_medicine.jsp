<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.dao.MedicineDao"%>
<%@ page import="com.entity.Medicine"%>
<%@ page import="com.db.DBConnect"%>

<!DOCTYPE html>
<html>
<head>
<title>View Medicines</title>
<%@ include file="../component/allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}

.container-fluid {
	display: flex;
	justify-content: center;
}

.col-md-12 {
	width: 800px;
}
</style>
</head>
<body>
	<%@ include file="navbar.jsp"%>

	<h2 class="text-center mt-4 mb-4" style="font-weight: bold; color: #007bff;">MEDICINE LIST</h2>
	<div class="container p-5">
		<%
		String msg = request.getParameter("msg");
		if ("updated".equals(msg)) {
		%>
		<div class="alert alert-success text-center" role="alert">
			Medicine updated successfully!</div>
		<%
		} else if ("deleted".equals(msg)) {
		%>
		<div class="alert alert-success text-center" role="alert">
			Medicine deleted successfully!</div>
		<%
		} else if ("error".equals(msg)) {
		%>
		<div class="alert alert-danger text-center" role="alert">
			Something went wrong. Please try again.</div>
		<%
		}
		%>

		<%
		// Establish a connection using DBConnect and create an instance of MedicineDao
		MedicineDao dao = new MedicineDao(DBConnect.getConn());

		// Fetch the list of medicines from the database
		List<Medicine> medicines = dao.getAllMedicines();

		if (medicines != null && !medicines.isEmpty()) {
		%>
		<div class="table-responsive">
			<table class="table table-bordered">
				<thead>
					<tr>
						<th>ID</th>
						<th>Name</th>
						<th>Expiry Date</th>
						<th>Quantity</th>
						<th>Price</th>
						<th>Product Type</th> <!-- Added Product Type column -->
						<th>Photo</th>
						<th>Description</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<%
					int count = 1; // Add a counter variable
					for (Medicine med : medicines) {
					%>
					<tr>
						<td><%=count++%></td>
						<!-- Display sequential numbering -->
						<td><%=med.getName()%></td>
						<td><%=med.getExpiryDate()%></td>
						<td><%=med.getQuantity()%></td>
						<td><%=med.getPrice()%></td>
						<td><%=med.getProductType()%></td> <!-- Display Product Type -->
						<td><img
							src="<%=request.getContextPath() + "/medicines/" + med.getPhoto()%>"
							width="50" height="50" alt="Medicine Photo"></td>
						<td><%=med.getDescription()%></td>
						<td><a href="../editMedicine.jsp?id=<%=med.getId()%>"
							class="btn btn-warning">Edit</a>
							<a href="<%=request.getContextPath()%>/deleteMedicine?id=<%=med.getId()%>"
							class="btn btn-danger"
							onclick="return confirm('Are you sure you want to delete this medicine?');">Delete</a>
						</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>
		<%
		} else {
		%>
		<p>No medicines available.</p>
		<%
		}
		%>
	</div>
</body>
</html>
