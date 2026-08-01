package com.cart;

import java.io.IOException;

import com.dao.CartDao;
import com.dao.MedicineDao;
import com.db.DBConnect;
import com.entity.Cart;
import com.entity.Medicine;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            session.setAttribute("errorMessage", "Please login first.");
            response.sendRedirect("user_login.jsp");
            return;
        }

        int medicineId = Integer.parseInt(request.getParameter("medicineId"));
        int quantity = 1; // or get from request if input is given

        MedicineDao medDao = new MedicineDao(DBConnect.getConn());
        Medicine med = medDao.getMedicineById(medicineId);

        if (med == null) {
            session.setAttribute("errorMessage", "Invalid medicine.");
            response.sendRedirect("cart.jsp");
            return;
        }

        Cart cart = new Cart();
        cart.setMedicineId(medicineId);
        cart.setUserId(user.getId());
        cart.setQuantity(quantity);
        cart.setName(med.getName());
        cart.setPrice(med.getPrice());
        cart.setPhoto(med.getPhoto());
        cart.setTotalPrice(med.getPrice() * quantity);

        CartDao cartDao = new CartDao(DBConnect.getConn());
        boolean success = cartDao.addToCart(cart);

        if (success) {
            session.setAttribute("successMessage", "Added to cart successfully");
        } else {
            session.setAttribute("errorMessage", "Failed to add to cart");
        }

        response.sendRedirect("cart.jsp");
    }
}
