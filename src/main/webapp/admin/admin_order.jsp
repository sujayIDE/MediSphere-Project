<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.OrderDao, com.entity.Order, com.db.DBConnect, java.util.*"%>
<%
OrderDao orderDao = new OrderDao(DBConnect.getConn());
List<Order> orders = orderDao.getAllOrders();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - Manage Orders</title>
<%@include file="../component/allcss.jsp" %>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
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

	<div class="container mt-5">
		<h3>All Orders</h3>
		<%
		String message = (String) session.getAttribute("msg");
		if (message != null) {
		%>
		<div class="alert alert-success alert-dismissible fade show" role="alert">
			<%= message %>
			<button type="button" class="close" data-dismiss="alert" aria-label="Close" onclick="this.parentElement.style.display='none'">
				<span aria-hidden="true">&times;</span>
			</button>
		</div>
		<%
		session.removeAttribute("msg");
		}
		%>

		<%
		if (orders.isEmpty()) {
		%>
		<div class="alert alert-info">No orders found.</div>
		<%
		} else {
		%>
		<div class="card paint-card p-3">
			<table class="table table-bordered table-striped">
				<thead class="thead-dark">
					<tr>
						<th>Order ID</th>
						<th>User ID</th>
						<th>Items</th>
						<th>Address</th>
						<th>Payment</th>
						<th>Total (₹)</th>
						<th>Date</th>
						<th>Status</th>
						<th>Update Status</th>
					</tr>
				</thead>
				<tbody>
					<%
					for (Order o : orders) {
						// Check if the order status is Canceled or Delivered
						boolean canceled = "Canceled".equals(o.getStatus());
						boolean delivered = "Delivered".equals(o.getStatus());
					%>
					<tr>
						<td><%=o.getId()%></td>
						<td><%=o.getUserId()%></td>
						<td><%=o.getItems()%></td>
						<td><%=o.getAddress()%></td>
						<td><%=o.getPaymentMethod()%></td>
						<td><%=o.getTotalAmount()%></td>
						<td><%=o.getOrderDate()%></td>
						<td><strong><%=o.getStatus()%></strong></td>
						<td>
							<% if (delivered) { %>
								<!-- If the order is delivered, show a message and disable any further updates -->
								<p class="text-success">Order Delivered</p>
							<% } else if (!canceled) { %>
								<!-- If the order is not canceled or delivered, show the form to update status -->
								<form action="<%=request.getContextPath()%>/updateOrderStatus" method="post">
									<input type="hidden" name="orderId" value="<%=o.getId()%>">
									<select name="newStatus" class="form-control">
										<option>Pending</option>
										<option>Packaging</option>
										<option>Shipped</option>
										<option>Out for Delivery</option>
										<option>Delivered</option>
									</select>
									<button type="submit" class="btn btn-sm btn-primary mt-1">Update</button>
								</form>
							<% } else { %>
								<!-- If the order is canceled, display a message indicating so -->
								<p class="text-danger">Order Canceled</p>
							<% } %>
						</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>
		<%
		}
		%>
	</div>

</body>
</html>
