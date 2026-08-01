<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm fixed-top w-100">
  <a class="navbar-brand fw-bold text-primary" href="services1.jsp">MediSphere</a>


    <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
      data-bs-target="#pharmacyNavbar" aria-controls="pharmacyNavbar"
      aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="pharmacyNavbar">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <!-- Home link -->
        <li class="nav-item">
          <a class="nav-link active" href="pharmacy.jsp">Home</a>
        </li>
        <!-- Cart link -->
        <li class="nav-item">
          <a class="nav-link" href="cart.jsp">Cart</a>
        </li>
        <!-- Orders link -->
        <li class="nav-item">
          <a class="nav-link" href="order.jsp">Orders</a>
        </li>
        
        <!-- Check if user is logged in and display their name -->
        <c:if test="${not empty userObj}">
          <li class="nav-item dropdown">
            <span class="nav-link dropdown-toggle fw-semibold" role="button"
              data-bs-toggle="dropdown" aria-expanded="false">
              <i class="fa fa-user me-1"></i> ${userObj.fullName}
            </span>
            
          </li>
        </c:if>
      </ul>
    </div>

</nav>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
