package com.entity;

public class Medicine {
    private int id;
    private String name;
    private String productType;
    private String expiryDate;
    private int quantity;
    private double price;
    private String photo;
    private String description;

    public Medicine() {
    }

    public Medicine(int id, String name, String productType, String expiryDate, int quantity, double price, String photo, String description) {
        this.id = id;
        this.name = name;
        this.productType = productType;
        this.expiryDate = expiryDate;
        this.quantity = quantity;
        this.price = price;
        this.photo = photo;
        this.description = description;
    }

    // Getters and setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getExpiryDate() {
        return expiryDate;
    }

    public void setExpiryDate(String expiryDate) {
        this.expiryDate = expiryDate;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getPhoto() {
        return photo;
    }

    public void setPhoto(String photo) {
        this.photo = photo;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getProductType() {
        return productType;
    }

    public void setProductType(String productType) {
        this.productType = productType;
    }
}
