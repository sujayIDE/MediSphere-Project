package com.admin.servlet;

import java.io.IOException;

import com.dao.MedicineDao;
import com.db.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteMedicine")
public class DeleteMedicineServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get the ID from the request parameter
            String idParam = request.getParameter("id");
            if (idParam == null || idParam.isEmpty()) {
                response.sendRedirect("admin/view_medicine.jsp?msg=error");
                return;
            }

            int id = Integer.parseInt(idParam);  // Parse ID to integer
            MedicineDao dao = new MedicineDao(DBConnect.getConn());

            boolean success = dao.deleteMedicine(id);  // Attempt to delete the medicine

            // Check whether the deletion was successful
            if (success) {
                response.sendRedirect("admin/view_medicine.jsp?msg=deleted");
            } else {
                response.sendRedirect("admin/view_medicine.jsp?msg=error");
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("admin/view_medicine.jsp?msg=error");  // Redirect with error message
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/view_medicine.jsp?msg=error");  // Redirect with error message
        }
    }
}
