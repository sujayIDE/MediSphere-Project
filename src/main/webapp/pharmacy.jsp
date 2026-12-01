<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.dao.MedicineDao"%>
<%@ page import="com.entity.Medicine"%>
<%@ page import="com.db.DBConnect"%>


<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Medicare Pharmacy</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" rel="stylesheet">


<style>

body{
    background:#f5f7fb;
}


/* Medicine grid */

.medicine-grid{

    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(230px,1fr));
    gap:25px;

}



/* Card */

.medicine-card{

    background:white;
    border:none;
    border-radius:15px;
    overflow:hidden;
    box-shadow:0 5px 20px rgba(0,0,0,0.08);
    transition:0.3s;

}


.medicine-card:hover{

    transform:translateY(-5px);
    box-shadow:0 10px 25px rgba(0,0,0,0.15);

}



/* Image */

.medicine-img{

    height:180px;
    width:100%;
    object-fit:contain;
    padding:15px;

}



/* Card content */

.card-body{

    padding:20px;

}


.medicine-name{

    font-size:18px;
    font-weight:600;

}


.price{

    color:#198754;
    font-size:20px;
    font-weight:bold;

}


.details{

    font-size:14px;
    line-height:1.8;

}


.type{

    background:#e7f1ff;
    padding:5px 12px;
    border-radius:20px;
    font-size:12px;

}



.cart-btn{

    width:100%;
    border-radius:25px;
    padding:10px;

}



/* Search box */


.filter-box{

    background:white;
    padding:20px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.08);
    margin-bottom:30px;

}


</style>


</head>


<body>


<%@ include file="pharmacy_navbar.jsp"%>



<div class="container mt-5 pt-4">


<%
Boolean orderSuccess=(Boolean)session.getAttribute("orderSuccess");

if(orderSuccess!=null && orderSuccess){

%>

<div class="alert alert-success text-center">

Order placed successfully!

</div>


<%

session.removeAttribute("orderSuccess");

}

%>




<!-- Search and Filter -->


<div class="filter-box">


<div class="row">


<div class="col-md-6">


<form method="get" class="form-inline">


<input type="text"
name="search"
class="form-control mr-2"
placeholder="Search medicine"
value="<%=request.getParameter("search")!=null?request.getParameter("search"):""%>"
>


<button class="btn btn-success">

Search

</button>


</form>


</div>




<div class="col-md-6">


<form method="get" class="form-inline">


<select name="productType"
class="form-control mr-2">


<option value="">
All Types
</option>


<option value="Tablets">
Tablets
</option>


<option value="Syrup">
Syrup
</option>


<option value="Sprays">
Spray
</option>


<option value="Injection">
Injection
</option>


<option value="Cream">
Cream
</option>


</select>



<button class="btn btn-success">

Filter

</button>


</form>


</div>


</div>


</div>





<div class="medicine-grid">


<%


MedicineDao dao=new MedicineDao(DBConnect.getConn());


String keyword=request.getParameter("search");

String productType=request.getParameter("productType");


List<Medicine> medicines;



if(keyword!=null && !keyword.trim().isEmpty()){


    if(productType!=null && !productType.trim().isEmpty()){

        medicines=dao.searchMedicineByNameAndType(keyword,productType);

    }else{

        medicines=dao.searchMedicineByName(keyword);

    }


}else if(productType!=null && !productType.trim().isEmpty()){


    medicines=dao.searchMedicineByType(productType);


}else{


    medicines=dao.getAllMedicines();


}




if(medicines!=null && !medicines.isEmpty()){


for(Medicine med:medicines){


%>




<div class="medicine-card">


<img class="medicine-img"
src="<%=request.getContextPath()%>/medicines/<%=med.getPhoto()%>"
alt="medicine">


<div class="card-body">


<div class="medicine-name">

<%=med.getName()%>

</div>


<div class="price">

₹ <%=med.getPrice()%>

</div>



<div class="details">


<b>Expiry:</b>
<%=med.getExpiryDate()%>

<br>


<b>Description:</b>
<%=med.getDescription()%>


<br><br>


<span class="type">

<%=med.getProductType()%>

</span>


</div>



<br>



<form action="addToCart" method="post">


<input type="hidden"
name="medicineId"
value="<%=med.getId()%>"
>


<input type="hidden"
name="quantity"
value="1"
>


<button class="btn btn-primary cart-btn">

🛒 Add To Cart

</button>


</form>



</div>


</div>



<%


}

}else{


%>


<div class="text-center w-100">

<h5>
No medicines available
</h5>

</div>


<%


}


%>



</div>


</div>



<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>