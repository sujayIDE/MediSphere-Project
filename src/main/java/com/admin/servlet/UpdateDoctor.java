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

@WebServlet("/updateDoctor")
@MultipartConfig
public class UpdateDoctor extends HttpServlet {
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
            int id = Integer.parseInt(req.getParameter("id"));
            String oldPhoto = req.getParameter("oldPhoto");

            Part part = req.getPart("photo");
            String fileName = part.getSubmittedFileName();
            String photoFileName;

            String path = getServletContext().getRealPath("") + "doctor_img";
            File uploadDir = new File(path);
            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }

            if (fileName != null && !fileName.trim().isEmpty()) {
                // Save new photo
                part.write(path + File.separator + fileName);
                photoFileName = fileName;

                // Optional: delete old photo from folder
                File oldFile = new File(path + File.separator + oldPhoto);
                if (oldFile.exists()) {
                    oldFile.delete();
                }
            } else {
                // Keep the old photo if no new one is uploaded
                photoFileName = oldPhoto;
            }

            Doctor d = new Doctor(id, fullName, dob, qualification, spec, email, mobno, password, photoFileName);
            DoctorDao dao = new DoctorDao(DBConnect.getConn());
            HttpSession session = req.getSession();

            if (dao.updateDoctor(d)) {
                session.setAttribute("succMsg", "Doctor Updated Successfully.");
            } else {
                session.setAttribute("errorMsg", "Something went wrong on the server.");
            }
            resp.sendRedirect("admin/view_doctor.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
