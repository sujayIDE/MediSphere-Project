<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.dao.*, com.entity.*, com.db.DBConnect" %>

<%
    User user = (User) session.getAttribute("userObj");

    if(user == null){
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

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">


<style>

body{
    background:#f5f7fb;
}

.checkout-card{
    background:white;
    border-radius:15px;
    padding:30px;
    box-shadow:0 5px 20px rgba(0,0,0,0.1);
}

.title{
    font-weight:600;
    color:#343a40;
}

.table th{
    background:#007bff;
    color:white;
}

.total-box{
    background:#e9f5ff;
    padding:15px;
    border-radius:10px;
    font-size:20px;
}

.btn-pay{
    background:#007bff;
    color:white;
    padding:12px 35px;
    border-radius:25px;
}

.btn-pay:hover{
    background:#0056b3;
    color:white;
}

</style>

</head>


<body>

<%@ include file="pharmacy_navbar.jsp" %>


<div class="container mt-5 mb-5">

<div class="checkout-card">


<h3 class="title mb-4">
🛒 Checkout
</h3>


<% if(cartItems.isEmpty()){ %>


<div class="alert alert-info text-center">
Your cart is empty.
</div>


<% } else { %>


<form action="selectPayment.jsp" method="post">


<h5 class="mb-3">
Order Summary
</h5>


<div class="table-responsive">

<table class="table table-bordered text-center">

<thead>

<tr>
<th>Medicine</th>
<th>Price</th>
<th>Quantity</th>
<th>Total</th>
</tr>

</thead>


<tbody>


<%
for(Cart item : cartItems){

double total = item.getPrice()*item.getQuantity();

grandTotal += total;

%>


<tr>

<td>
<%=item.getName()%>
</td>


<td>
₹ <%=item.getPrice()%>
</td>


<td>
<%=item.getQuantity()%>
</td>


<td>
₹ <%=total%>
</td>


</tr>


<%
}
%>


</tbody>

</table>

</div>



<div class="total-box text-right mb-4">

Grand Total :
<b>
₹ <%=grandTotal%>
</b>

</div>



<input type="hidden"
name="grandTotal"
value="<%=grandTotal%>">



<h5>
Shipping Address
</h5>



<% if(!savedAddresses.isEmpty()){ %>


<select name="addressId"
class="form-control mb-3">


<option value="">
Select Saved Address
</option>


<%
for(Address addr : savedAddresses){
%>


<option value="<%=addr.getId()%>">

<%=addr.getAddress()%>

</option>


<%
}
%>


</select>


<% } %>




<label>
Or Add New Address
</label>


<textarea
name="newAddress"
class="form-control mb-4"
rows="4"
placeholder="Enter new delivery address">
</textarea>



<div class="text-right">


<button class="btn btn-pay">
Continue To Payment
</button>


</div>


</form>


<% } %>


</div>

</div>


</body>
</html>