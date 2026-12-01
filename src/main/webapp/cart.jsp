<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.dao.CartDao,com.entity.Cart,com.db.DBConnect,com.entity.User"%>

<%
User user = (User) session.getAttribute("userObj");
if (user == null) {
    response.sendRedirect("user_login.jsp");
    return;
}

CartDao cartDao = new CartDao(DBConnect.getConn());
List<Cart> cartItems = cartDao.getCartByUserId(user.getId());

if(cartItems==null){
    cartItems=new ArrayList<Cart>();
}

double grandTotal=0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Cart | MediSphere</title>

<%@include file="component/allcss.jsp"%>

<style>

body{
    background:#f5f7fb;
    font-family:'Segoe UI',sans-serif;
}

.cart-title{
    color:#0d6efd;
    font-size:32px;
    font-weight:bold;
}

.cart-card{
    background:#fff;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.1);
    margin-bottom:20px;
    padding:20px;
}

.cart-item{
    display:flex;
    align-items:center;
    justify-content:space-between;
    border-bottom:1px solid #eee;
    padding:15px 0;
}

.cart-item:last-child{
    border:none;
}

.cart-item img{
    width:90px;
    height:90px;
    border-radius:10px;
    object-fit:cover;
}

.item-details{
    flex:1;
    margin-left:20px;
}

.item-details h5{
    font-weight:bold;
}

.price{
    color:#198754;
    font-size:18px;
    font-weight:bold;
}

.qty-box{
    width:70px;
}

.summary-card{
    background:#fff;
    border-radius:15px;
    padding:20px;
    box-shadow:0 5px 15px rgba(0,0,0,.1);
    position:sticky;
    top:20px;
}

.checkout-btn{
    width:100%;
    border-radius:30px;
    padding:12px;
    font-size:18px;
}

.empty-cart{
    background:#fff;
    padding:60px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 5px 15px rgba(0,0,0,.1);
}

</style>

</head>

<body>

<%@include file="pharmacy_navbar.jsp"%>

<div class="container mt-5">

<%
String error=(String)session.getAttribute("errorMessage");
if(error!=null){
%>

<div class="alert alert-danger text-center">
<%=error%>
</div>

<%
session.removeAttribute("errorMessage");
}
%>

<h2 class="cart-title mb-4">
<i class="fa-solid fa-cart-shopping"></i>
Your Shopping Cart
</h2>

<%
if(cartItems.isEmpty()){
%>

<div class="empty-cart">
<h3>Your Cart is Empty</h3>
<p>Add medicines to continue shopping.</p>

<a href="medicine.jsp" class="btn btn-primary">
Continue Shopping
</a>

</div>

<%
}else{
%>

<div class="row">

<div class="col-md-8">

<div class="cart-card">

<%
for(Cart item:cartItems){

double total=item.getPrice()*item.getQuantity();
grandTotal+=total;
%>

<div class="cart-item">

<img src="medicines/<%=item.getPhoto()==null?"default.jpg":item.getPhoto()%>">

<div class="item-details">

<h5><%=item.getName()%></h5>

<p class="text-muted">
Price :
<span class="price">
₹<%=item.getPrice()%>
</span>
</p>
<div class="d-flex align-items-center">

<form action="updateCart" method="post" class="mr-2">

    <input type="hidden" name="cartId" value="<%=item.getId()%>">

    <input type="number"
           name="quantity"
           value="<%=item.getQuantity()%>"
           min="1"
           class="form-control qty-box mb-2">

    <button class="btn btn-success btn-sm">
        <i class="fa-solid fa-rotate"></i> Update
    </button>

</form>

<form action="removeFromCart" method="post">

    <input type="hidden" name="cartId" value="<%=item.getId()%>">

    <button class="btn btn-danger btn-sm">
        <i class="fa-solid fa-trash"></i> Remove
    </button>

</form>

</div>

</div>

<div>

<h5 class="price">
₹<%=total%>
</h5>

</div>

</div>

<%
}
%>

</div>

</div>

<div class="col-md-4">

<div class="summary-card">

<h3 class="text-center text-primary">
Order Summary
</h3>

<hr>

<div class="d-flex justify-content-between">

<span>Items Total</span>

<span>
₹<%=grandTotal%>
</span>

</div>

<div class="d-flex justify-content-between mt-2">

<span>Delivery</span>

<span class="text-success">
FREE
</span>

</div>

<hr>

<div class="d-flex justify-content-between">

<h4>Total</h4>

<h4 class="text-primary">
₹<%=grandTotal%>
</h4>

</div>

<a href="checkout.jsp"
class="btn btn-primary checkout-btn mt-4">

<i class="fa-solid fa-credit-card"></i>

Proceed to Checkout

</a>

<a href="medicine.jsp"
class="btn btn-outline-secondary checkout-btn mt-3">

<i class="fa-solid fa-arrow-left"></i>

Continue Shopping

</a>

</div>

</div>

</div>

<%
}
%>

</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>