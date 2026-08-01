<%@ page import="com.dao.MedicineDao" %>
<%@ page import="com.db.DBConnect" %>
<%@ page import="com.entity.Medicine" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    MedicineDao dao = new MedicineDao(DBConnect.getConn());
    Medicine med = dao.getMedicineById(id);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Medicine</title>
    <%@ include file="../component/allcss.jsp" %>
    <style>
        .form-container {
            max-width: 700px;
            margin: auto;
            margin-top: 50px;
            padding: 30px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
            background-color: #fff;
        }
    </style>
</head>
<body>
    <%@ include file="admin/navbar.jsp" %>

    <div class="form-container">
        <h3 class="mb-4 text-center">Edit Medicine</h3>
        <form action="updateMedicine" method="post" enctype="multipart/form-data">
            <input type="hidden" name="id" value="<%= med.getId() %>">

            <div class="mb-3">
                <label>Name</label>
                <input type="text" name="name" class="form-control" value="<%= med.getName() %>" required>
            </div>

            <div class="mb-3">
                <label>Expiry Date</label>
                <input type="date" name="expiryDate" class="form-control" value="<%= med.getExpiryDate() %>" required>
            </div>

            <div class="mb-3">
                <label>Quantity</label>
                <input type="number" name="quantity" class="form-control" value="<%= med.getQuantity() %>" required>
            </div>

            <div class="mb-3">
                <label>Price</label>
                <input type="number" name="price" class="form-control" value="<%= med.getPrice() %>" step="0.01" required>
            </div>

            <div class="mb-3">
                <label>Product Type</label>
                <select name="productType" class="form-control" required>
                    <option value="Tablet" <%= med.getProductType().equals("Tablet") ? "selected" : "" %>>Tablet</option>
                    <option value="Syrup" <%= med.getProductType().equals("Syrup") ? "selected" : "" %>>Syrup</option>
                    <option value="Injection" <%= med.getProductType().equals("Injection") ? "selected" : "" %>>Injection</option>
                    <option value="Cream" <%= med.getProductType().equals("Cream") ? "selected" : "" %>>Cream</option>
                    <option value="Other" <%= med.getProductType().equals("Other") ? "selected" : "" %>>Other</option>
                </select>
            </div>

            <div class="mb-3">
                <label>Upload New Photo (optional)</label>
                <input type="file" name="photo" class="form-control">
            </div>

            <div class="mb-3">
                <label>Description</label>
                <textarea name="description" class="form-control" rows="4"><%= med.getDescription() %></textarea>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary">Update Medicine</button>
            </div>
        </form>
    </div>
</body>
</html>
