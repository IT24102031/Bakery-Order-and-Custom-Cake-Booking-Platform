package com.bakery.model;

import java.io.Serializable;
import java.time.LocalDateTime;

public class Order implements Serializable {
    private String orderId;
    private String customerUsername;
    private String itemId;
    private double totalPrice;
    private String status; // "PENDING", "READY", "DELIVERED"
    private String orderDate;
    private String customerName;
    private String phoneNumber;
    private String address;
    private String paymentMethod;

    public Order() {}

    public Order(String orderId, String customerUsername, String itemId, double totalPrice, String status, String orderDate, String customerName, String phoneNumber, String address, String paymentMethod) {
        this.orderId = orderId;
        this.customerUsername = customerUsername;
        this.itemId = itemId;
        this.totalPrice = totalPrice;
        this.status = status;
        this.orderDate = orderDate;
        this.customerName = customerName;
        this.phoneNumber = phoneNumber;
        this.address = address;
        this.paymentMethod = paymentMethod;
    }

    // Getters and Setters
    public String getOrderId() { return orderId; }
    public void setOrderId(String orderId) { this.orderId = orderId; }

    public String getCustomerUsername() { return customerUsername; }
    public void setCustomerUsername(String customerUsername) { this.customerUsername = customerUsername; }

    public String getItemId() { return itemId; }
    public void setItemId(String itemId) { this.itemId = itemId; }

    public double getTotalPrice() { return totalPrice; }
    public void setTotalPrice(double totalPrice) { this.totalPrice = totalPrice; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getOrderDate() { return orderDate; }
    public void setOrderDate(String orderDate) { this.orderDate = orderDate; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

    @Override
    public String toString() {
        return orderId + "|" + customerUsername + "|" + itemId + "|" + totalPrice + "|" + status + "|" + orderDate
                + "|" + customerName + "|" + phoneNumber + "|" + address + "|" + paymentMethod;
    }

    public static Order fromString(String line) {
        // Support both | (new) and , (legacy) delimiters
        String delimiter = line.contains("|") ? "\\|" : ",";
        String[] parts = line.split(delimiter, -1);
        if (parts.length >= 10) {
            return new Order(parts[0], parts[1], parts[2], Double.parseDouble(parts[3]), parts[4], parts[5],
                    parts[6], parts[7], parts[8], parts[9]);
        } else if (parts.length >= 6) {
            return new Order(parts[0], parts[1], parts[2], Double.parseDouble(parts[3]), parts[4], parts[5],
                    "", "", "", "");
        }
        return null;
    }
}
