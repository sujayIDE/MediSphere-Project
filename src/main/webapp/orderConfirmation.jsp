<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.entity.*, com.dao.*" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ include file="pharmacy_navbar.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmation</title>
</head>
<body>
    <div class="container">
        <h3>Your Order Has Been Successfully Placed!</h3>
        <p>Your order has been confirmed, and we will process it soon. Thank you for shopping with us!</p>
        <a href="pharmacy.jsp" class="btn btn-primary">Continue Shopping</a>
    </div>
</body>
</html>
