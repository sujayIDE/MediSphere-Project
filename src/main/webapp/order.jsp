<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.OrderDao, com.entity.Order, com.db.DBConnect, com.entity.User, java.util.*" %>
<%
    User user = (User) session.getAttribute("userObj");
    if (user == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }

    OrderDao orderDao = new OrderDao(DBConnect.getConn());
    List<Order> orders = orderDao.getOrdersByUserId(user.getId());

    Integer cancelledOrderId = (Integer) session.getAttribute("canceledOrderId");
    if (cancelledOrderId != null) {
        session.removeAttribute("canceledOrderId"); // Show only once
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Orders</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .progress-tracker {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .progress-tracker div {
            flex: 1;
            margin: 0 5px;
            padding: 8px;
            border-radius: 20px;
            font-size: 14px;
        }
        .progress-tracker .bg-success {
            background-color: #28a745 !important;
        }
        .progress-tracker .bg-primary {
            background-color: #007bff !important;
        }
        .progress-tracker .bg-light {
            background-color: #e9ecef !important;
        }
        .fw-bold { font-weight: bold; }

        .cancel-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
            border-radius: 5px;
        }

        .cancel-msg {
            color: red;
            font-weight: bold;
            position: absolute;
            bottom: 10px;
            right: 10px;
        }
    </style>
</head>
<body>

<%@ include file="pharmacy_navbar.jsp" %>

<div class="container mt-5">
    <h3>Your Orders</h3>

    <% if (orders.isEmpty()) { %>
        <div class="alert alert-info">You have no orders yet.</div>
    <% } else {
        for (Order o : orders) {
            boolean isCancelled = "Cancelled".equalsIgnoreCase(o.getStatus());
            boolean justCancelledNow = (cancelledOrderId != null && cancelledOrderId == o.getId());
    %>
        <div class="card mt-4" id="order-<%= o.getId() %>" style="position: relative;">
            <div class="card-header">
                <strong>Order Date:</strong> <%= o.getOrderDate() %>
            </div>
            <div class="card-body">
                <p><strong>Items:</strong> <%= o.getItems() %></p>
                <p><strong>Shipping Address:</strong> <%= o.getAddress() %></p>
                <p><strong>Payment Method:</strong> <%= o.getPaymentMethod() %></p>
                <p><strong>Total:</strong> ₹<%= o.getTotalAmount() %></p>

                <% if (isCancelled || justCancelledNow) { %>
                    <div class="cancel-msg">
                        Order is cancelled.
                    </div>
                <% } else { %>
                    <div class="mt-4">
                        <div class="progress-tracker text-center">
                            <%
                                String[] steps = {"Pending", "Packaging", "Shipped", "Out for Delivery", "Delivered"};
                                String status = o.getStatus();
                                boolean reached = true;
                                for (String step : steps) {
                                    String stepClass = "";
                                    if (step.equals(status)) {
                                        stepClass = "bg-primary text-white fw-bold";
                                        reached = false;
                                    } else if (reached) {
                                        stepClass = "bg-success text-white";
                                    } else {
                                        stepClass = "bg-light text-muted";
                                    }
                            %>
                            <div class="<%= stepClass %>"><%= step %></div>
                            <% } %>
                        </div>
                    </div>

                    <% if (!"Delivered".equalsIgnoreCase(o.getStatus())) { %>
                        <form action="cancelOrder" method="post">
                            <input type="hidden" name="orderId" value="<%= o.getId() %>">
                            <button type="submit" class="cancel-btn mt-3">Cancel Order</button>
                        </form>
                    <% } %>
                <% } %>
            </div>
        </div>
    <% } } %>
</div>

</body>
</html>
