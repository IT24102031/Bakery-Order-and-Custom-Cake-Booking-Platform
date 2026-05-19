package com.bakery.model;

import java.io.Serializable;

/**
 * Base abstract class for items. Encapsulation + Abstraction.
 */
public abstract class Item implements Serializable {
    private String id;
    private String name;
    private double basePrice;
    private String imageUrl;
    private String description;
    private int availableQuantity;

    public Item() {}

    public Item(String id, String name, double basePrice, String imageUrl, String description, int availableQuantity) {
        this.id = id;
        this.name = name;
        this.basePrice = basePrice;
        this.imageUrl = imageUrl;
        this.description = description;
        this.availableQuantity = availableQuantity;
    }

    public Item(String id, String name, double basePrice, String imageUrl) {
        this(id, name, basePrice, imageUrl, "", 0);
    }

    public Item(String id, String name, double basePrice) {
        this(id, name, basePrice, "", "", 0);
    }

    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getBasePrice() { return basePrice; }
    public void setBasePrice(double basePrice) { this.basePrice = basePrice; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public int getAvailableQuantity() { return availableQuantity; }
    public void setAvailableQuantity(int availableQuantity) { this.availableQuantity = availableQuantity; }

    public String getType() {
        return this.getClass().getSimpleName(); // overridden in subclasses
    }

    /**
     * Polymorphism: Abstract method to be implemented by subclasses.
     */
    public abstract double calculatePrice();

    @Override
    public abstract String toString();
}
