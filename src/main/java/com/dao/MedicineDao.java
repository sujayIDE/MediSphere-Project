package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Medicine;

public class MedicineDao {
    private Connection conn;

    public MedicineDao(Connection conn) {
        this.conn = conn;
    }

    public boolean addMedicine(Medicine med) {
        boolean f = false;
        String sql = "INSERT INTO medicine(name, expiry_date, productType, quantity, price, photo, description) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, med.getName());
            ps.setString(2, med.getExpiryDate());
            ps.setString(3, med.getProductType()); // Set product type
            ps.setInt(4, med.getQuantity());
            ps.setDouble(5, med.getPrice());
            ps.setString(6, med.getPhoto());
            ps.setString(7, med.getDescription());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    public List<Medicine> getAllMedicines() {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicine ORDER BY id ASC";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Medicine med = new Medicine();
                med.setId(rs.getInt("id"));
                med.setName(rs.getString("name"));
                med.setExpiryDate(rs.getString("expiry_date"));
                med.setQuantity(rs.getInt("quantity"));
                med.setPrice(rs.getDouble("price"));
                med.setPhoto(rs.getString("photo"));
                med.setDescription(rs.getString("description"));
                med.setProductType(rs.getString("productType")); // Retrieve product type
                list.add(med);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Medicine getMedicineById(int id) {
        Medicine medicine = null;
        String sql = "SELECT * FROM medicine WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    medicine = new Medicine();
                    medicine.setId(rs.getInt("id"));
                    medicine.setName(rs.getString("name"));
                    medicine.setExpiryDate(rs.getString("expiry_date"));
                    medicine.setQuantity(rs.getInt("quantity"));
                    medicine.setPrice(rs.getDouble("price"));
                    medicine.setPhoto(rs.getString("photo"));
                    medicine.setDescription(rs.getString("description"));
                    medicine.setProductType(rs.getString("productType")); // Retrieve product type
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return medicine;
    }

    public boolean deleteMedicine(int id) {
        boolean f = false;
        String sql = "DELETE FROM medicine WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            int rows = ps.executeUpdate();
            System.out.println("Rows affected: " + rows); // Debugging line
            if (rows == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    public boolean updateMedicine(Medicine med) {
        boolean f = false;
        String sql = "UPDATE medicine SET name=?, expiry_date=?, productType=?, quantity=?, price=?, photo=?, description=? WHERE id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, med.getName());
            ps.setString(2, med.getExpiryDate());
            ps.setString(3, med.getProductType()); // Update product type
            ps.setInt(4, med.getQuantity());
            ps.setDouble(5, med.getPrice());
            ps.setString(6, med.getPhoto());
            ps.setString(7, med.getDescription());
            ps.setInt(8, med.getId());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    public List<Medicine> searchMedicineByName(String keyword) {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicine WHERE name LIKE ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Medicine m = new Medicine();
                    m.setId(rs.getInt("id"));
                    m.setName(rs.getString("name"));
                    m.setDescription(rs.getString("description"));
                    m.setPrice(rs.getDouble("price"));
                    m.setExpiryDate(rs.getString("expiry_date"));
                    m.setPhoto(rs.getString("photo"));
                    m.setProductType(rs.getString("productType")); // Retrieve product type
                    list.add(m);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Medicine> searchMedicineByNameAndType(String keyword, String productType) {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicine WHERE name LIKE ? AND productType LIKE ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + productType + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Medicine m = new Medicine();
                    m.setId(rs.getInt("id"));
                    m.setName(rs.getString("name"));
                    m.setDescription(rs.getString("description"));
                    m.setPrice(rs.getDouble("price"));
                    m.setExpiryDate(rs.getString("expiry_date"));
                    m.setPhoto(rs.getString("photo"));
                    m.setProductType(rs.getString("productType"));
                    list.add(m);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }


    public List<Medicine> searchMedicineByType(String productType) {
        List<Medicine> list = new ArrayList<>();
        String sql = "SELECT * FROM medicine WHERE productType = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, productType);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Medicine m = new Medicine();
                    m.setId(rs.getInt("id"));
                    m.setName(rs.getString("name"));
                    m.setDescription(rs.getString("description"));
                    m.setPrice(rs.getDouble("price"));
                    m.setExpiryDate(rs.getString("expiry_date"));
                    m.setPhoto(rs.getString("photo"));
                    m.setProductType(rs.getString("productType"));
                    list.add(m);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }


}
