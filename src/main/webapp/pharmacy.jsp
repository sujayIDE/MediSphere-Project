<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.dao.MedicineDao"%>
<%@ page import="com.entity.Medicine"%>
<%@ page import="com.db.DBConnect"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pharmacy</title>

    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <%@ include file="pharmacy_navbar.jsp"%>
    <style>
        .card-img-top {
            height: 140px;
            object-fit: cover;
        }

        .card-title {
            font-size: 1rem;
        }

        .card-text {
            font-size: 0.85rem;
        }

        .btn-sm-custom {
            font-size: 0.75rem;
            padding: 4px 10px;
        }

        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }

        .page-content {
            margin-top: 80px;
        }

        .filter-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .filter-buttons {
            display: flex;
            gap: 10px;
        }

        .filter-buttons select,
        .filter-buttons button {
            margin-left: 10px;
        }

        .product-type {
            font-size: 0.8rem;
            color: #6c757d;
            margin-top: 5px;
        }
    </style>
</head>
<body>

    <div class="container mt-5 pt-3">
        <% 
        Boolean orderSuccess = (Boolean) session.getAttribute("orderSuccess");
        if (orderSuccess != null && orderSuccess) { 
        %>
        <div class="alert alert-success">Order placed successfully!</div>
        <% 
        session.removeAttribute("orderSuccess");
        }
        %>

        <!-- Filter Bar (Search bar and filter beside it) -->
        <div class="filter-bar">
            <!-- Search Bar -->
            <form method="get" class="form-inline mb-3">
                <input type="text" name="search" class="form-control mr-2"
                    placeholder="Search medicine"
                    value="<%=request.getParameter("search") != null ? request.getParameter("search") : ""%>">
                <button type="submit" class="btn btn-outline-success">Search</button>
            </form>

            <!-- Product Type Filter -->
            <form method="get" class="form-inline mb-3">
                <select name="productType" class="form-control mr-2">
                    <option value="">All Types</option>
                    <option value="Tablets" <%= "Tablets".equals(request.getParameter("productType")) ? "selected" : "" %>>Tablet</option>
                    <option value="Syrup" <%= "Syrup".equals(request.getParameter("productType")) ? "selected" : "" %>>Syrup</option>
                    <option value="Sprays" <%= "Sprays".equals(request.getParameter("productType")) ? "selected" : "" %>>Spray</option>
                    <option value="Injection" <%= "Injection".equals(request.getParameter("productType")) ? "selected" : "" %>>Injection</option>
                    <option value="Cream" <%= "Cream".equals(request.getParameter("productType")) ? "selected" : "" %>>Cream</option>
                </select>
                <button type="submit" class="btn btn-outline-success">Filter</button>
            </form>
        </div>

        <div class="card-grid">
            <%
            MedicineDao dao = new MedicineDao(DBConnect.getConn());
            String keyword = request.getParameter("search");
            String productType = request.getParameter("productType");
            List<Medicine> medicines = null;

            // Apply filters: search by keyword and product type
            if (keyword != null && !keyword.trim().isEmpty()) {
                if (productType != null && !productType.trim().isEmpty()) {
                    medicines = dao.searchMedicineByNameAndType(keyword.trim(), productType);
                } else {
                    medicines = dao.searchMedicineByName(keyword.trim());
                }
            } else if (productType != null && !productType.trim().isEmpty()) {
                medicines = dao.searchMedicineByType(productType);
            } else {
                medicines = dao.getAllMedicines();
            }

            if (medicines != null && !medicines.isEmpty()) {
                for (Medicine med : medicines) {
            %>
            <div class="card h-100">
                <img src="<%=request.getContextPath() + "/medicines/" + med.getPhoto()%>" class="card-img-top" alt="<%=med.getName()%>">
                <div class="card-body">
                    <h5 class="card-title"><%=med.getName()%></h5>
                    <p class="card-text">
                        <strong>Price:</strong> ₹<%=med.getPrice()%><br>
                        <strong>Expiry:</strong> <%=med.getExpiryDate()%><br>
                        <strong>Description:</strong> <%=med.getDescription()%><br>
                        <strong>Product Type:</strong><%=med.getProductType() %><br>
                    </p>
                    <form action="addToCart" method="post">
                        <input type="hidden" name="medicineId" value="<%=med.getId()%>">
                        <input type="hidden" name="quantity" value="1">
                        <button type="submit" class="btn btn-primary btn-sm-custom">Add to Cart</button>
                    </form>
                </div>
            </div>
            <%
                }
            } else {
            %>
            <p class="text-center">No medicines available right now.</p>
            <% 
            }
            %>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.0/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
