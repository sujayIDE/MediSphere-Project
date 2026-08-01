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

@WebServlet("/removeFromCart")
public class RemoveFromCartServlet extends HttpServlet {
    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int cartId = Integer.parseInt(request.getParameter("cartId"));

        CartDao cartDao = new CartDao(DBConnect.getConn());
        boolean success = cartDao.removeFromCart(cartId);

        HttpSession session = request.getSession();
        if (success) {
            session.setAttribute("successMessage", "Item removed from cart.");
        } else {
            session.setAttribute("errorMessage", "Failed to remove item from cart.");
        }

        response.sendRedirect("cart.jsp");
    }
}

