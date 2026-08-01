package com.doctor.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctorLogout")
public class DoctorLogout extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        HttpSession session = req.getSession();

        // Remove doctor object from session (logged out)
        session.removeAttribute("doctObj");

        // Set a session message that will be used to trigger the toast
        session.setAttribute("logoutMsg", "Doctor Logout Successfully");

        // Redirect back to login page
        resp.sendRedirect("doctor_login.jsp");
    }
}
