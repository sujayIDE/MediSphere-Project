<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.*, com.entity.*, java.util.*, com.db.DBConnect" %>
<%
    // Check user session
    User user = (User) session.getAttribute("userObj");
    if (user == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }

    try {
        int userId = user.getId();

        // Retrieve address, payment method, total amount
        String address = request.getParameter("address");
        String paymentMethod = request.getParameter("paymentMethod");
        double totalAmount = Double.parseDouble(request.getParameter("grandTotal"));

        // Fetch cart items
        CartDao cartDao = new CartDao(DBConnect.getConn());
        List<Cart> cartItems = cartDao.getCartByUserId(userId);

        // Build order item summary
        StringBuilder itemsStr = new StringBuilder();
        for (Cart c : cartItems) {
            itemsStr.append(c.getName())
                    .append(" x")
                    .append(c.getQuantity())
                    .append(", ");
        }

        // Create Order object
        Order order = new Order();
        order.setUserId(userId);
        order.setItems(itemsStr.toString());
        order.setAddress(address);
        order.setPaymentMethod(paymentMethod);
        order.setTotalAmount(totalAmount);

        // Save order to DB
        OrderDao orderDao = new OrderDao(DBConnect.getConn());
        boolean saved = orderDao.saveOrder(order);

        if (saved) {
            // Clear the user's cart after successful order
            cartDao.clearCart(userId); // Ensure this method exists in CartDao
            response.sendRedirect("order.jsp");
        } else {
            session.setAttribute("errorMessage", "Order could not be placed.");
            response.sendRedirect("selectPayment.jsp");
        }

    } catch (Exception e) {
        e.printStackTrace();
        session.setAttribute("errorMessage", "Something went wrong during order placement.");
        response.sendRedirect("selectPayment.jsp");
    }
%>
