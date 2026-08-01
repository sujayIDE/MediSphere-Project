package com.admin.servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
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

@WebServlet("/updateMedicine")
@MultipartConfig
public class UpdateMedicineServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String expiryDate = request.getParameter("expiryDate");
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double price = Double.parseDouble(request.getParameter("price"));
            String description = request.getParameter("description");
            String productType = request.getParameter("productType");  // Added productType

            Part filePart = request.getPart("photo");
            String fileName = filePart.getSubmittedFileName();

            MedicineDao dao = new MedicineDao(DBConnect.getConn());
            Medicine existing = dao.getMedicineById(id);
            String oldPhoto = existing.getPhoto();

            // If a new file is uploaded, use it, otherwise retain the old photo
            String newPhoto = fileName != null && !fileName.isEmpty() ? fileName : oldPhoto;

            // Create the Medicine object for update
            Medicine med = new Medicine();
            med.setId(id);
            med.setName(name);
            med.setExpiryDate(expiryDate);
            med.setQuantity(quantity);
            med.setPrice(price);
            med.setDescription(description);
            med.setProductType(productType);  // Set the productType
            med.setPhoto(newPhoto);

            boolean updated = dao.updateMedicine(med);

            if (updated) {
                // If a new photo is uploaded, save it
                if (fileName != null && !fileName.isEmpty()) {
                    String uploadPath = getServletContext().getRealPath("") + "medicines";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdir();  // Ensure the directory exists
                    }

                    File file = new File(uploadPath + File.separator + fileName);
                    try (InputStream input = filePart.getInputStream()) {
                        Files.copy(input, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
                    }
                }

                // Redirect after successful update
                response.sendRedirect("admin/view_medicine.jsp?msg=updated");
            } else {
                // Redirect on error
                response.sendRedirect("admin/view_medicine.jsp?msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            // Redirect after exception
            response.sendRedirect("admin/view_medicine.jsp?msg=error");
        }
    }
}
