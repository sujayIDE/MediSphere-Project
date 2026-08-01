package com.admin.servlet;

import java.io.IOException;

import com.dao.OrderDao;
import com.db.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatus extends HttpServlet {
    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String newStatus = request.getParameter("newStatus");

        OrderDao orderDao = new OrderDao(DBConnect.getConn());

        // Update the order status in the database
        boolean isUpdated = orderDao.updateOrderStatus(orderId, newStatus);

        // Set a success message in the session
        if (isUpdated) {
            // Set success message
            request.getSession().setAttribute("msg", "Order status updated successfully!");
        } else {
            // Set error message if update fails
            request.getSession().setAttribute("msg", "Error updating order status. Please try again.");
        }

        // Redirect back to the admin order management page
        response.sendRedirect("admin/admin_order.jsp");
    }
}
