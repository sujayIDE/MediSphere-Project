package com.cart;

import java.io.IOException;

import com.dao.OrderDao;
import com.db.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cancelOrder")
public class CancelOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String orderIdStr = request.getParameter("orderId");

        try {
            int orderId = Integer.parseInt(orderIdStr);
            OrderDao orderDao = new OrderDao(DBConnect.getConn());

            // Cancel the order by setting the status to 'Canceled'
            boolean success = orderDao.cancelOrderById(orderId);

            if (success) {
                // Set the message for order cancellation
                session.setAttribute("msg", "Order ID " + orderId + " has been canceled.");
                session.setAttribute("canceledOrderId", orderId); // Store the canceled order ID to display on the card
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Error during order cancellation.");
        }

        // Redirect back to the user orders page to show the cancellation message
        response.sendRedirect("order.jsp");
    }
}