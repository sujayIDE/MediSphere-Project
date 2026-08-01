package com.admin.servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

import com.dao.MedicineDao;
import com.db.DBConnect;
import com.entity.Medicine;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/addMedicine")
@MultipartConfig
public class AddMedicine extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String expiryDate = request.getParameter("expiry_date");
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        double price = Double.parseDouble(request.getParameter("price"));
        String description = request.getParameter("description");
        String productType = request.getParameter("product_type"); // Corrected for product type

        Part part = request.getPart("photo");
        String fileName = part.getSubmittedFileName();

        // Path to save images
        String appPath = getServletContext().getRealPath(""); // App root
        String folderName = "medicines";
        String uploadPath = appPath + File.separator + folderName;

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs(); // Creates the directory if it doesn't exist
        }

        File file = new File(uploadPath, fileName);
        Files.copy(part.getInputStream(), file.toPath(), StandardCopyOption.REPLACE_EXISTING);

        Medicine med = new Medicine();
        med.setName(name);
        med.setExpiryDate(expiryDate);
        med.setQuantity(quantity);
        med.setPrice(price);
        med.setPhoto(fileName);
        med.setDescription(description);
        med.setProductType(productType); // Set the product type

        MedicineDao dao = new MedicineDao(DBConnect.getConn());
        boolean success = dao.addMedicine(med);

        if (success) {
            response.sendRedirect("admin/add_medicine.jsp?success=1");  // Send success message
        } else {
            response.sendRedirect("admin/add_medicine.jsp?error=1");  // Send error message
        }
    }
}
