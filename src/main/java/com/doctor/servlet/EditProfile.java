package com.doctor.servlet;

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

@WebServlet("/doctorUpdateProfile")
@MultipartConfig
public class EditProfile extends HttpServlet {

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
            int id = Integer.parseInt(req.getParameter("id"));

            Part part = req.getPart("photo");
            String fileName = part.getSubmittedFileName();

            // Define upload path
            String path = getServletContext().getRealPath("") + "doctor_img";
            File uploadDir = new File(path);
            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }

            if (fileName != null && !fileName.trim().isEmpty()) {
                part.write(path + File.separator + fileName);
            }

            // Create doctor object
            Doctor d = new Doctor(id, fullName, dob, qualification, spec, email, mobno, "", fileName);

            DoctorDao dao = new DoctorDao(DBConnect.getConn());
            HttpSession session = req.getSession();

            if (dao.editDoctorProfile(d)) {
                Doctor updateDoctor = dao.getDoctorById(id);
                session.setAttribute("succMsgd", "Doctor Updated Successfully.");
                session.setAttribute("doctObj", updateDoctor);
                resp.sendRedirect("doctor/edit_profile.jsp");
            } else {
                session.setAttribute("errorMsgd", "Something went wrong on server.");
                resp.sendRedirect("doctor/edit_profile.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("errorMsgd", "Exception occurred: " + e.getMessage());
            resp.sendRedirect("doctor/edit_profile.jsp");
        }
    }
}