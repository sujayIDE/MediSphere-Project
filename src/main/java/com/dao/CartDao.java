package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.entity.Cart;

public class CartDao {

    private Connection conn;

    public CartDao(Connection conn) {
        this.conn = conn;
    }

    public List<Cart> getCartByUserId(int userId) {
        List<Cart> cartList = new ArrayList<>();
        try {
            String sql = "SELECT * FROM cart WHERE user_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Cart cart = new Cart();
                cart.setId(rs.getInt("id"));
                cart.setUserId(rs.getInt("user_id"));
                cart.setMedicineId(rs.getInt("medicine_id"));
                cart.setName(rs.getString("name"));
                cart.setPrice(rs.getDouble("price"));
                cart.setQuantity(rs.getInt("quantity"));
                cart.setPhoto(rs.getString("photo"));
                cart.setTotalPrice(rs.getDouble("total_price"));
                cartList.add(cart);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return cartList;
    }

    public boolean addToCart(Cart cart) {
        boolean f = false;
        try {
            String sql = "INSERT INTO cart(user_id, medicine_id, name, price, quantity, photo, total_price) VALUES(?,?,?,?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, cart.getUserId());
            ps.setInt(2, cart.getMedicineId());
            ps.setString(3, cart.getName());
            ps.setDouble(4, cart.getPrice());
            ps.setInt(5, cart.getQuantity());
            ps.setString(6, cart.getPhoto());
            ps.setDouble(7, cart.getTotalPrice());

            f = ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }


    public boolean updateCartQuantity(int cartId, int quantity) {
        boolean f = false;
        try {
            String sql = "UPDATE cart SET quantity = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, quantity);
            ps.setInt(2, cartId);

            int i = ps.executeUpdate();
            if (i > 0) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }


    public boolean removeFromCart(int cartId) {
        boolean f = false;
        try {
            String sql = "DELETE FROM cart WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, cartId);
            f = ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    public Cart getCartByMedicineAndUser(int medicineId, int userId) {
        Cart cart = null;
        try {
            String sql = "SELECT * FROM cart WHERE medicine_id=? AND user_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, medicineId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                cart = new Cart();
                cart.setId(rs.getInt("id"));
                cart.setUserId(rs.getInt("user_id"));
                cart.setMedicineId(rs.getInt("medicine_id"));
                cart.setName(rs.getString("name"));
                cart.setPrice(rs.getDouble("price"));
                cart.setQuantity(rs.getInt("quantity"));
                cart.setPhoto(rs.getString("photo"));
                cart.setTotalPrice(rs.getDouble("total_price"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return cart;
    }


    public void clearCart(int userId) {
        try {
            String query = "DELETE FROM cart WHERE user_id=?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setInt(1, userId);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

}
