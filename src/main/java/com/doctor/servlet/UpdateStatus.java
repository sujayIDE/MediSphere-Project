package com.doctor.servlet;

import java.io.IOException;

import com.dao.AppointmentDAO;
import com.db.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateStatus")
public class UpdateStatus extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            int did = Integer.parseInt(req.getParameter("did"));
            String status = req.getParameter("status");

            AppointmentDAO dao = new AppointmentDAO(DBConnect.getConn());
            HttpSession session = req.getSession();

            boolean success;

            if (status != null && !status.trim().isEmpty()) {
                success = dao.updateCommentStatus(id, did, status);
            } else {
                success = dao.updateCommentStatus(id, did, status);
            }

            if (success) {
                session.setAttribute("succMsg", "Status Updated");
            } else {
                session.setAttribute("errorMsg", "Something went wrong on server");
            }
            resp.sendRedirect("doctor/patient.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}