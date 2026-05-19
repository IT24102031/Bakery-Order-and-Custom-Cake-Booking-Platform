package com.bakery.model;

import java.io.Serializable;
import java.util.UUID;

public class CartItem implements Serializable {
    private String cartItemId;
    private String productId;
    private String name;
    private double price;
    private Double weight;
    private String frosting;
    private String toppings;
    private int quantity;

    public CartItem() {
        this.cartItemId = UUID.randomUUID().toString();
        this.quantity = 1;
    }

    public CartItem(String productId, String name, double price, Double weight, String frosting, String toppings, int quantity) {
        this.cartItemId = UUID.randomUUID().toString();
        this.productId = productId;
        this.name = name;
        this.price = price;
        this.weight = weight;
        this.frosting = frosting;
        this.toppings = toppings;
        this.quantity = quantity;
    }

    public String getCartItemId() { return cartItemId; }
    public void setCartItemId(String cartItemId) { this.cartItemId = cartItemId; }

    public String getProductId() { return productId; }
    public void setProductId(String productId) { this.productId = productId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public Double getWeight() { return weight; }
    public void setWeight(Double weight) { this.weight = weight; }

    public String getFrosting() { return frosting; }
    public void setFrosting(String frosting) { this.frosting = frosting; }

    public String getToppings() { return toppings; }
    public void setToppings(String toppings) { this.toppings = toppings; }
    
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    
    @Override
    public String toString() {
        return cartItemId + "," + productId + "," + name + "," + price + "," + (weight != null ? weight : "") + "," + (frosting != null ? frosting : "") + "," + (toppings != null ? toppings : "") + "," + quantity;
    }
}
