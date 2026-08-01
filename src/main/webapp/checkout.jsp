<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.dao.*, com.entity.*, com.db.DBConnect" %>

<%
    User user = (User) session.getAttribute("userObj");
    if (user == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }

    int userId = user.getId();
    CartDao cartDao = new CartDao(DBConnect.getConn());
    List<Cart> cartItems = cartDao.getCartByUserId(userId);
    AddressDao addressDao = new AddressDao(DBConnect.getConn());
    List<Address> savedAddresses = addressDao.getAddressesByUserId(userId);

    double grandTotal = 0;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<%@ include file="pharmacy_navbar.jsp" %>

<div class="container mt-5">
    <h3>Order Summary</h3>

    <% if (cartItems.isEmpty()) { %>
        <div class="alert alert-info text-center">Your cart is empty.</div>
    <% } else { %>

    <form action="selectPayment.jsp" method="post">
        <table class="table table-bordered mt-3">
            <thead>
                <tr>
                    <th>Medicine</th>
                    <th>Price (₹)</th>
                    <th>Quantity</th>
                    <th>Total (₹)</th>
                </tr>
            </thead>
            <tbody>
                <% for (Cart item : cartItems) {
                    double total = item.getPrice() * item.getQuantity();
                    grandTotal += total;
                %>
                <tr>
                    <td><%= item.getName() %></td>
                    <td><%= item.getPrice() %></td>
                    <td><%= item.getQuantity() %></td>
                    <td><%= total %></td>
                </tr>
                <% } %>
            </tbody>
        </table>

        <div class="text-right font-weight-bold">
            Grand Total: ₹<%= grandTotal %>
        </div>

        <input type="hidden" name="grandTotal" value="<%= grandTotal %>">

        <!-- Address selection -->
        <h5 class="mt-4">Select Shipping Address</h5>
        <% if (!savedAddresses.isEmpty()) { %>
            <select name="addressId" class="form-control mb-3" required>
                <option value="">-- Select Saved Address --</option>
                <% for (Address addr : savedAddresses) { %>
                    <option value="<%= addr.getId() %>"><%= addr.getAddress() %></option>
                <% } %>
            </select>
        <% } else { %>
            <p class="text-muted">No saved addresses. Please add one below.</p>
        <% } %>

        <!-- New Address Input -->
        <h5 class="mt-4">Add New Address</h5>
        <textarea name="newAddress" class="form-control mb-3" rows="4" placeholder="Enter new address if not using saved"></textarea>

        <button type="submit" class="btn btn-primary">Continue</button>
    </form>

    <% } %>
</div>

</body>
</html>
