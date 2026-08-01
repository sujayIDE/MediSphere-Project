package com.cart;

import java.io.IOException;
import java.util.List;

import com.dao.CartDao;
import com.dao.OrderDao;
import com.db.DBConnect;
import com.entity.Cart;
import com.entity.Order;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orderHandler")
public class OrderHandler extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            response.sendRedirect("user_login.jsp");
            return;
        }

        try {
            int userId = user.getId();
            String address = request.getParameter("address");
            String paymentMethod = request.getParameter("paymentMethod");
            double totalAmount = Double.parseDouble(request.getParameter("grandTotal"));
            String status = "Pending";

            // Fetch cart items
            CartDao cartDao = new CartDao(DBConnect.getConn());
            List<Cart> cartItems = cartDao.getCartByUserId(userId);

            // Build the item summary string
            StringBuilder itemsStr = new StringBuilder();
            for (Cart item : cartItems) {
                itemsStr.append(item.getName())
                        .append(" x")
                        .append(item.getQuantity())
                        .append(", ");
            }

            // Create the Order object using the new constructor
            Order order = new Order(userId, address, totalAmount, paymentMethod);
            order.setItems(itemsStr.toString());
            order.setStatus(status);

            // Save order
            OrderDao orderDao = new OrderDao(DBConnect.getConn());
            boolean saved = orderDao.saveOrder(order);

            if (saved) {
                // ✅ ONLY clear the cart
                cartDao.clearCart(userId);

                // ✅ Do NOT touch the order history
                response.sendRedirect("order.jsp");
            } else {
                session.setAttribute("errorMessage", "Order could not be placed.");
                response.sendRedirect("selectPayment.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Something went wrong while placing the order.");
            response.sendRedirect("selectPayment.jsp");
        }
    }
}
