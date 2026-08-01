<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Medicine</title>
<%@ include file="../component/allcss.jsp"%>
<style>
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
	border-radius: 10px;
}

.success-msg {
	color: green;
	font-weight: bold;
	margin-bottom: 20px;
}

.error-msg {
	color: red;
	font-weight: bold;
	margin-bottom: 20px;
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>

	<div class="container p-5">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card paint-card">
					<div class="card-header text-center fs-4">Add Medicine</div>
					<div class="card-body">

						<!-- Success or Error message -->
						<%
						if (request.getParameter("success") != null) {
						%>
						<div class="success-msg">Medicine added successfully!</div>
						<%
						}
						%>
						<%
						if (request.getParameter("error") != null) {
						%>
						<div class="error-msg">Failed to add medicine. Please try
							again!</div>
						<%
						}
						%>

						<form action="${pageContext.request.contextPath}/addMedicine" method="post" enctype="multipart/form-data">
							<div class="mb-3">
								<label class="form-label">Medicine Photo</label> 
								<input type="file" class="form-control" name="photo" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Medicine Name</label> 
								<input type="text" class="form-control" name="name" required>
							</div>
							
							<div class="mb-3">
								<label class="form-label">Product Type</label>
								<select class="form-control" name="product_type" required>
									<option value="#">--Select--</option>
									<option value="Tablets">Tablets</option>
									<option value="Syrup">Syrup</option>
									<option value="Injections">Injections</option>
									<option value="Bandages and Dressings">Bandages and Dressings</option>
									<option value="Homeopathic Medicines">Homeopathic Medicines</option>
									<option value="Sprays">Sprays</option>
								</select>
							</div>
							
							<div class="mb-3">
								<label class="form-label">Expiry Date</label> 
								<input type="date" class="form-control" name="expiry_date" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Quantity</label> 
								<input type="number" class="form-control" name="quantity" min="1" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Price (₹)</label> 
								<input type="number" step="0.01" class="form-control" name="price" min="0" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Description</label>
								<textarea class="form-control" name="description" rows="4" required></textarea>
							</div>

							<button type="submit" class="btn btn-primary w-100">Add Medicine</button>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>
