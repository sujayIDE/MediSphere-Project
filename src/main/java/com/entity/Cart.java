package com.entity;

public class Cart {

    private int id;             // Cart table's primary key (cart ID)
    private int userId;         // ID of the user who owns the cart
    private int medicineId;     // ID of the medicine
    private String name;        // Name of the medicine
    private double price;       // Unit price of the medicine
    private int quantity;       // Quantity of medicine in the cart
    private String photo;       // Medicine photo filename/path
    private double totalPrice;  // Computed as price * quantity

    public Cart() {
    }

    public Cart(int id, int userId, int medicineId, String name, double price, int quantity, String photo) {
        this.id = id;
        this.userId = userId;
        this.medicineId = medicineId;
        this.name = name;
        this.price = price;
        this.quantity = quantity;
        this.photo = photo;
        this.totalPrice = price * quantity;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getMedicineId() {
        return medicineId;
    }

    public void setMedicineId(int medicineId) {
        this.medicineId = medicineId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
        this.totalPrice = this.price * this.quantity;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
        this.totalPrice = this.price * this.quantity;
    }

    public String getPhoto() {
        return photo;
    }

    public void setPhoto(String photo) {
        this.photo = photo;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }
}
