<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.dao.CartDao, com.entity.Cart, com.db.DBConnect, com.entity.User" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    User user = (User) session.getAttribute("userObj");
    int userId = (user != null) ? user.getId() : -1;
    if (userId == -1) {
        response.sendRedirect("user_login.jsp");
        return;
    }

    CartDao cartDao = new CartDao(DBConnect.getConn());
    List<Cart> cartItems = cartDao.getCartByUserId(userId);
    if (cartItems == null) {
        cartItems = new ArrayList<>();
    }

    double grandTotal = 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>
<link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background-color: #f4f7fa;
        font-family: Arial, sans-serif;
    }

    .container {
        margin-top: 30px;
        padding: 20px;
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    }

    .cart-header {
        text-align: center;
        font-size: 24px;
        font-weight: bold;
        margin-bottom: 20px;
    }

    .cart-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 10px;
        border-bottom: 1px solid #e0e0e0;
    }

    .cart-item img {
        width: 50px;
        height: 50px;
        object-fit: cover;
        border-radius: 5px;
    }

    .cart-item-details {
        flex: 1;
        margin-left: 10px;
    }

    .cart-item-name {
        font-size: 16px;
        font-weight: bold;
    }

    .cart-item-price {
        color: #888;
        font-size: 14px;
    }

    .cart-item-actions button {
        font-size: 12px;
        padding: 5px 10px;
    }

    .grand-total {
        text-align: right;
        font-size: 18px;
        font-weight: bold;
        margin-top: 20px;
    }

    .btn-custom {
        background-color: #007bff;
        color: white;
        border-radius: 4px;
        padding: 8px 15px;
    }

    .btn-custom:hover {
        background-color: #0056b3;
    }

    .empty-cart-message {
        text-align: center;
        color: #888;
        font-size: 16px;
    }

    .text-center {
        text-align: center;
    }
</style>
</head>
<body>

    <%@ include file="pharmacy_navbar.jsp" %>

    <% 
        String errorMessage = (String) session.getAttribute("errorMessage");
        if (errorMessage != null) {
    %>
        <div class="alert alert-danger text-center">
            <%= errorMessage %>
        </div>
    <%
        session.removeAttribute("errorMessage");
        }
    %>

    <div class="container">
        <h3 class="cart-header">Your Cart</h3>

        <%
            if (cartItems.isEmpty()) {
        %>
            <div class="empty-cart-message">Your cart is empty.</div>
        <%
            } else {
        %>

        <% 
            for (Cart item : cartItems) {
                double itemTotal = item.getPrice() * item.getQuantity();
                grandTotal += itemTotal;
        %>
        <div class="cart-item">
            <img src="medicines/<%= item.getPhoto() != null ? item.getPhoto() : "default.jpg" %>" alt="<%= item.getName() %>">
            <div class="cart-item-details">
                <div class="cart-item-name"><%= item.getName() %></div>
                <div class="cart-item-price">₹<%= item.getPrice() %> each</div>
            </div>
            <div class="cart-item-actions">
                <!-- Update Quantity Form -->
                <form action="updateCart" method="post" style="display: inline-block;">
                    <input type="hidden" name="cartId" value="<%= item.getId() %>">
                    <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" class="form-control form-control-sm" style="width: 50px; display: inline-block;">
                    <button type="submit" class="btn btn-sm btn-success">Update</button>
                </form>
                <!-- Remove Item Form -->
                <form action="removeFromCart" method="post" style="display: inline-block; margin-left: 10px;">
                    <input type="hidden" name="cartId" value="<%= item.getId() %>">
                    <button type="submit" class="btn btn-sm btn-danger">Remove</button>
                </form>
            </div>
        </div>
        <% 
            }
        %>

        <div class="grand-total">
            Grand Total: ₹<%= grandTotal %>
        </div>

        <div class="text-center mt-3">
            <a href="checkout.jsp" class="btn-custom">Proceed to Checkout</a>
        </div>

        <%
            }
        %>
    </div>

</body>
</html>
