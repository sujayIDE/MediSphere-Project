<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<%@include file="component/allcss.jsp"%>

<title>Contact MediSphere</title>


<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">


<style>


body{

background:

linear-gradient(
135deg,
rgba(13,110,253,.85),
rgba(25,135,84,.85)
),
url("img/bg1.jpg");


background-size:cover;

background-position:center;

min-height:100vh;

padding-top:90px;

}



/* Main Card */


.contact-box{


width:90%;

max-width:1100px;

margin:auto;


background:rgba(255,255,255,.95);


border-radius:25px;


padding:40px;


box-shadow:

0 20px 50px rgba(0,0,0,.3);


}





.title{


text-align:center;

font-size:38px;

font-weight:800;


background:

linear-gradient(
90deg,
#0d6efd,
#198754
);


-webkit-background-clip:text;

-webkit-text-fill-color:transparent;


}




.subtitle{


text-align:center;

color:#555;

font-size:18px;

margin-bottom:30px;


}





/* Contact Cards */


.info-card{


background:#fff;


border-radius:18px;


padding:20px;


text-align:center;


box-shadow:

0 8px 20px rgba(0,0,0,.15);


height:150px;


}



.info-card i{


font-size:35px;

color:#198754;

margin-bottom:10px;


}



.info-card h5{


font-weight:700;


}







/* Form */


.form-control{


border-radius:12px;

padding:12px;


}



.form-control:focus{


border-color:#198754;


box-shadow:

0 0 10px rgba(25,135,84,.3);


}




label{


font-weight:600;


}







.send-btn{


width:100%;


padding:13px;


border:none;


border-radius:30px;


font-size:18px;


font-weight:700;


color:white;



background:

linear-gradient(
90deg,
#198754,
#20c997,
#0d6efd
);



background-size:200%;


transition:.5s;


}



.send-btn:hover{


background-position:right;


transform:translateY(-2px);


}




</style>


</head>



<body>


<%@include file="component/navbar.jsp"%>





<div class="contact-box">



<h1 class="title">

<i class="fa-solid fa-headset"></i>

Contact MediSphere

</h1>



<p class="subtitle">

We are here to help you with healthcare services and queries.

</p>






<div class="row g-4 mb-4">



<div class="col-md-4">

<div class="info-card">

<i class="fa-solid fa-location-dot"></i>

<h5>Location</h5>

<p>
MediSphere Healthcare
</p>


</div>

</div>





<div class="col-md-4">

<div class="info-card">

<i class="fa-solid fa-phone"></i>

<h5>Phone</h5>

<p>
+91-8975132553
</p>


</div>

</div>







<div class="col-md-4">

<div class="info-card">

<i class="fa-solid fa-envelope"></i>

<h5>Email</h5>

<p>
support@medisphere.in
</p>


</div>

</div>



</div>








<form action="contactServlet" method="post">



<div class="mb-3">

<label>

Your Name

</label>


<input type="text"
name="name"
class="form-control"
placeholder="Enter your name"
required>


</div>






<div class="mb-3">


<label>

Your Email

</label>


<input type="email"
name="email"
class="form-control"
placeholder="Enter your email"
required>


</div>







<div class="mb-3">


<label>

Message

</label>


<textarea name="message"
rows="5"
class="form-control"
placeholder="Write your message"
required></textarea>


</div>







<button class="send-btn">


<i class="fa-solid fa-paper-plane"></i>

Send Message


</button>





</form>




</div>







<%@include file="component/footer.jsp"%>



</body>

</html>