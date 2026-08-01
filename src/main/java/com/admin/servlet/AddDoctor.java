package com.admin.servlet;

import java.io.File;
import java.io.IOException;

import com.dao.DoctorDao;
import com.db.DBConnect;
import com.entity.Doctor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/addDoctor")
@MultipartConfig
public class AddDoctor extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String fullName = req.getParameter("fullname");
            String dob = req.getParameter("dob");
            String qualification = req.getParameter("qualification");
            String spec = req.getParameter("spec");
            String email = req.getParameter("email");
            String mobno = req.getParameter("mobno");
            String password = req.getParameter("password");

            Part part = req.getPart("photo");
            String fileName = part.getSubmittedFileName();

            // Default image if no photo is uploaded
            if (fileName == null || fileName.isEmpty()) {
                fileName = "default.jpg";
            }

            String path = getServletContext().getRealPath("") + File.separator + "doctor_img";
            File uploadDir = new File(path);
            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }

            // Save the uploaded photo
            part.write(path + File.separator + fileName);

            // Create doctor object
            Doctor d = new Doctor(fullName, dob, qualification, spec, email, mobno, password, fileName);
            DoctorDao dao = new DoctorDao(DBConnect.getConn());

            HttpSession session = req.getSession();

            if (dao.registerDoctor(d)) {
                session.setAttribute("succMsg", "Doctor Added Successfully.");
            } else {
                session.setAttribute("errorMsg", "Something went wrong on the server.");
            }

            resp.sendRedirect("admin/doctor.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = req.getSession();
            session.setAttribute("errorMsg", "An error occurred while adding the doctor.");
            resp.sendRedirect("admin/doctor.jsp");
        }
    }
}
