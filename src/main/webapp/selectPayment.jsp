<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.*, com.entity.*, com.db.DBConnect" %>

<%
    User user = (User) session.getAttribute("userObj");
    if (user == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }

    int userId = user.getId();
    String newAddress = request.getParameter("newAddress");
    String addressIdStr = request.getParameter("addressId");
    String selectedAddress = null;

    AddressDao addressDao = new AddressDao(DBConnect.getConn());

    if (newAddress != null && !newAddress.trim().isEmpty()) {
        if (addressDao.addAddress(userId, newAddress)) {
            selectedAddress = newAddress;
        } else {
            selectedAddress = "Error adding address. Please try again.";
        }
    } else if (addressIdStr != null && !addressIdStr.isEmpty()) {
        Address selected = addressDao.getAddressById(Integer.parseInt(addressIdStr));
        if (selected != null) {
            selectedAddress = selected.getAddress();
        } else {
            selectedAddress = "Invalid address selected.";
        }
    }

    double grandTotal = 0.0;
    String grandTotalStr = request.getParameter("grandTotal");
    try {
        if (grandTotalStr != null && !grandTotalStr.trim().isEmpty()) {
            grandTotal = Double.parseDouble(grandTotalStr);
        }
    } catch (NumberFormatException e) {
        grandTotal = 0.0;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Confirm Order</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f1f3f6;
            font-family: 'Segoe UI', sans-serif;
        }

        .container {
            margin-top: 40px;
        }

        .checkout-box {
            background-color: white;
            border-radius: 8px;
            padding: 30px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .section-title {
            font-weight: 600;
            font-size: 20px;
            margin-bottom: 20px;
        }

        .address-box, .payment-box {
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 25px;
        }

        .confirm-btn {
            background-color: #fb641b;
            border: none;
            color: white;
            width: 100%;
            padding: 14px;
            font-size: 18px;
            border-radius: 5px;
            transition: 0.3s ease-in-out;
        }

        .confirm-btn:hover {
            background-color: #e7601f;
        }

        .order-confirmation {
            display: none;
            text-align: center;
            padding: 20px;
            background-color: #d4edda;
            color: #155724;
            border-radius: 5px;
            margin-top: 20px;
        }

        .total-price {
            font-size: 22px;
            font-weight: bold;
            color: #2e7d32;
        }
    </style>

    <script>
        function togglePaymentFields(paymentMethod) {
            document.getElementById('upiFields').style.display = 'none';
            if (paymentMethod === 'UPI') {
                document.getElementById('upiFields').style.display = 'block';
            }
        }

        function handleOrderSubmit() {
            const paymentMethod = document.querySelector('input[name="paymentMethod"]:checked').value;

            if (paymentMethod === 'COD') {
                document.getElementById('orderConfirmation').style.display = 'block';
                document.getElementById('orderConfirmation').innerHTML = `
                    <h4>Order Placed Successfully!</h4>
                    <p>Redirecting to pharmacy...</p>
                `;
                setTimeout(() => {
                    document.forms[0].submit();
                }, 2000);
                return false;
            } else {
                alert("Only Cash on Delivery is supported.");
                return false;
            }
        }
    </script>
</head>
<body>

<%@ include file="pharmacy_navbar.jsp" %>

<div class="container">
    <div class="checkout-box">
        <h4 class="section-title">Confirm Your Order</h4>

        <div class="address-box">
            <h5>Delivery Address</h5>
            <p><%= (selectedAddress != null && !selectedAddress.isEmpty()) ? selectedAddress : "No address selected!" %></p>
        </div>

        <div class="payment-box">
            <h5>Payment Method</h5>
            <form action="orderHandler" method="post" onsubmit="return handleOrderSubmit();">
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="paymentMethod" id="cod" value="COD" checked onclick="togglePaymentFields('COD')">
                    <label class="form-check-label" for="cod">Cash on Delivery (COD)</label>
                </div>

                <div class="form-check mt-2">
                    <input class="form-check-input" type="radio" name="paymentMethod" id="upi" value="UPI" onclick="togglePaymentFields('UPI')">
                    <label class="form-check-label" for="upi">UPI (Disabled)</label>
                </div>

                <div id="upiFields" style="display: none;" class="mt-3">
                    <label for="upiId">UPI ID</label>
                    <input type="text" class="form-control" id="upiId" name="upiId" placeholder="example@upi">
                </div>

                <input type="hidden" name="address" value="<%= selectedAddress %>">
                <input type="hidden" name="grandTotal" value="<%= grandTotal %>">

                <div class="mt-4">
                    <p class="total-price">Total: ₹<%= grandTotal %></p>
                    <button type="submit" class="confirm-btn">Confirm Order</button>
                </div>
            </form>
        </div>

        <div id="orderConfirmation" class="order-confirmation"></div>
    </div>
</div>

</body>
</html>
