package com.cart;

import java.io.IOException;

import com.dao.CartDao;
import com.db.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateCart")
public class UpdateCartServlet extends HttpServlet {
    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int cartId = Integer.parseInt(request.getParameter("cartId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        // Logic to update cart quantity
        CartDao cartDao = new CartDao(DBConnect.getConn());
        boolean success = cartDao.updateCartQuantity(cartId, quantity);

        HttpSession session = request.getSession();
        if (success) {
            session.setAttribute("successMessage", "Cart updated successfully.");
        } else {
            session.setAttribute("errorMessage", "Failed to update cart.");
        }

        response.sendRedirect("cart.jsp");
    }
}


