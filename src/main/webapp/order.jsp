<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="com.dao.OrderDao, com.entity.Order, com.db.DBConnect, com.entity.User, java.util.*" %>


<%

User user=(User)session.getAttribute("userObj");

if(user==null){

response.sendRedirect("user_login.jsp");
return;

}


OrderDao orderDao=new OrderDao(DBConnect.getConn());

List<Order> orders=orderDao.getOrdersByUserId(user.getId());


%>



<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Orders</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">


<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">



<style>


body{

background:#f5f7fb;

}


.container{

margin-top:90px;

}



/* Order Card */


.order-card{

background:white;
border:none;
border-radius:18px;
box-shadow:0 5px 20px rgba(0,0,0,0.08);
overflow:hidden;

}



.order-header{

background:#0d6efd;
color:white;
padding:15px;

}



.order-body{

padding:25px;

}



.info{

font-size:15px;
line-height:2;

}



.total{

font-size:22px;
font-weight:bold;
color:#198754;

}



/* Status Tracker */


.tracker{

display:flex;
justify-content:space-between;
margin-top:25px;

}



.step{

flex:1;
text-align:center;
padding:10px 5px;
margin:5px;
border-radius:20px;
font-size:13px;

}


.completed{

background:#198754;
color:white;

}



.active{

background:#0d6efd;
color:white;
font-weight:bold;

}



.pending{

background:#e9ecef;
color:#6c757d;

}



/* Cancel */


.cancel-btn{

background:#dc3545;
color:white;
border:none;
padding:8px 20px;
border-radius:25px;

}


.cancel-btn:hover{

background:#bb2d3b;

}



.cancel-text{

color:#dc3545;
font-weight:bold;
font-size:18px;

}



</style>


</head>


<body>


<%@ include file="pharmacy_navbar.jsp" %>



<div class="container">


<h2 class="mb-4 fw-bold">

<i class="fa-solid fa-box"></i>
My Orders

</h2>



<%

if(orders==null || orders.isEmpty()){

%>


<div class="alert alert-info text-center">

<i class="fa-solid fa-cart-shopping"></i>

No orders found.

</div>


<%

}else{


for(Order o:orders){


boolean cancelled="Cancelled".equalsIgnoreCase(o.getStatus());


%>





<div class="card order-card mb-4">



<div class="order-header">

<i class="fa-solid fa-calendar"></i>

Order Date :

<%=o.getOrderDate()%>


</div>




<div class="order-body">


<div class="info">


<p>

<b>
<i class="fa-solid fa-pills"></i>
Items :
</b>

<%=o.getItems()%>

</p>



<p>

<b>
<i class="fa-solid fa-location-dot"></i>
Address :
</b>

<%=o.getAddress()%>

</p>




<p>

<b>
<i class="fa-solid fa-credit-card"></i>
Payment :
</b>

<%=o.getPaymentMethod()%>

</p>




<p class="total">

Total :
₹ <%=o.getTotalAmount()%>

</p>



</div>





<%

if(cancelled){

%>


<div class="cancel-text text-center mt-3">

<i class="fa-solid fa-circle-xmark"></i>

Order Cancelled

</div>



<%

}else{


String[] steps={
"Pending",
"Packaging",
"Shipped",
"Out for Delivery",
"Delivered"
};


String status=o.getStatus();

boolean reached=false;


%>



<div class="tracker">


<%

for(String step:steps){


String css="pending";


if(step.equals(status)){

css="active";
reached=true;

}else if(!reached){

css="completed";

}


%>


<div class="step <%=css%>">

<%=step%>

</div>


<%

}

%>


</div>






<%

if(!"Delivered".equalsIgnoreCase(o.getStatus())){

%>


<form action="cancelOrder" method="post" class="mt-4">


<input type="hidden"
name="orderId"
value="<%=o.getId()%>">


<button class="cancel-btn">

<i class="fa-solid fa-xmark"></i>

Cancel Order

</button>


</form>



<%

}

}


%>



</div>


</div>



<%

}

}

%>



</div>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>