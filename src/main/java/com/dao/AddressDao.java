package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.entity.Address;

public class AddressDao {
    private Connection conn;

    public AddressDao(Connection conn) {
        this.conn = conn;
    }

    // Get all addresses for a user
    public List<Address> getAddressesByUserId(int userId) {
        List<Address> list = new ArrayList<>();
        String sql = "SELECT * FROM addresses WHERE user_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Address addr = new Address();
                    addr.setId(rs.getInt("id"));
                    addr.setUserId(rs.getInt("user_id"));
                    addr.setAddress(rs.getString("address"));
                    list.add(addr);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();  // Consider logging this error instead
        }
        return list;
    }

    // Add a new address for a user
    public boolean addAddress(int userId, String address) {
        String sql = "INSERT INTO addresses(user_id, address) VALUES(?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, address);
            return ps.executeUpdate() == 1;  // Returns true if exactly one row was inserted
        } catch (SQLException e) {
            e.printStackTrace();  // Consider logging this error instead
        }
        return false;  // Returns false if insert failed
    }

    // Get a single address by its ID
    public Address getAddressById(int addressId) {
        Address address = null;
        String sql = "SELECT * FROM addresses WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, addressId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    address = new Address();
                    address.setId(rs.getInt("id"));
                    address.setUserId(rs.getInt("user_id"));
                    address.setAddress(rs.getString("address"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();  // Consider logging this error instead
        }
        return address;
    }
}
