<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<%@include file="component/allcss.jsp"%>

<title>MediSphere Services</title>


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
url("img/bg2.jpg");


background-size:cover;

background-position:center;

min-height:100vh;

padding-top:90px;

}




.service-header{


text-align:center;

color:white;

margin-bottom:40px;


}



.service-header h1{


font-size:55px;

font-weight:800;


}



.service-header p{


font-size:20px;

}



/* Service Card */


.service-card{


background:white;


height:250px;


border-radius:25px;


display:flex;


flex-direction:column;


justify-content:center;


align-items:center;


padding:25px;


box-shadow:

0 15px 35px rgba(0,0,0,.25);


transition:.4s;


}




.service-card:hover{


transform:translateY(-12px);


background:

linear-gradient(
135deg,
#ffffff,
#e8fff5
);


}





.service-card i{


font-size:65px;


color:#198754;


margin-bottom:20px;


}




.service-card img{


width:80px;

height:80px;

object-fit:contain;

margin-bottom:20px;


}



.service-card h5{


font-size:20px;

font-weight:700;

color:#333;


}





</style>


</head>



<body>


<%@include file="component/navbar.jsp"%>





<div class="container">



<div class="service-header">


<h1>

<i class="fa-solid fa-hospital"></i>

Support Services

</h1>


<p>

Complete healthcare solutions under one platform

</p>


</div>





<div class="row g-4">





<%

String[][] services={


{"fa-user-doctor","Doctor Specialists"},

{"fa-stethoscope","Out Patient Service"},

{"fa-house-medical","Home Health Care"},

{"fa-truck-medical","Emergency Care 24×7"},

{"fa-heart-pulse","Physiotherapy"},

{"fa-pills","Pharmacy"},

{"fa-microscope","Clinical Research"},

{"fa-x-ray","Radiology & Imaging"},

{"fa-utensils","Diet Management"},

{"fa-vial","Pathology"},

{"fa-bed-pulse","Intensive Care"},

{"fa-ambulance","Ambulance Service"}


};


for(String[] s:services){

%>




<div class="col-lg-3 col-md-4 col-sm-6">



<div class="service-card">



<i class="fa-solid <%=s[0]%>"></i>



<h5>

<%=s[1]%>

</h5>



</div>


</div>




<%

}

%>





</div>


</div>






<%@include file="component/footer.jsp"%>


</body>

</html>