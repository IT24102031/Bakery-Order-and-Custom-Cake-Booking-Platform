package com.bakery.model;

/**
 * Inheritance: Extends Cake.
 * Polymorphism: Overrides calculatePrice().
 */
public class CustomCake extends Cake {
    private String frosting;
    private String toppings;
    private double weight; // in kg

    public CustomCake() { super(); }

    public CustomCake(String id, String name, double basePrice, String flavor, String frosting, String toppings, double weight, String imageUrl, String description, int availableQuantity) {
        super(id, name, basePrice, flavor, imageUrl, description, availableQuantity);
        this.frosting = frosting;
        this.toppings = toppings;
        this.weight = weight;
    }

    public CustomCake(String id, String name, double basePrice, String flavor, String frosting, String toppings, double weight, String imageUrl) {
        this(id, name, basePrice, flavor, frosting, toppings, weight, imageUrl, "", 0);
    }

    public CustomCake(String id, String name, double basePrice, String flavor, String frosting, String toppings, double weight) {
        this(id, name, basePrice, flavor, frosting, toppings, weight, "", "", 0);
    }

    public String getFrosting() { return frosting; }
    public void setFrosting(String frosting) { this.frosting = frosting; }

    public String getToppings() { return toppings; }
    public void setToppings(String toppings) { this.toppings = toppings; }

    public double getWeight() { return weight; }
    public void setWeight(double weight) { this.weight = weight; }

    @Override
    public String getType() {
        return "Custom Cake";
    }

    @Override
    public double calculatePrice() {
        // Polymorphism: Custom logic for price calculation
        // Base price per kg + frosting add-on (Rs.500) + toppings add-on (Rs.300)
        double frostingCost = (frosting == null || frosting.isEmpty()) ? 0 : 500.0;
        double toppingsCost = (toppings == null || toppings.isEmpty()) ? 0 : 300.0;
        return (getBasePrice() * weight) + frostingCost + toppingsCost;
    }

    @Override
    public String toString() {
        return "CUSTOM_CAKE," + getId() + "," + getName() + "," + getBasePrice() + "," + getFlavor() + ","
                + frosting + "," + toppings + "," + weight + "," + getImageUrl()
                + "," + getDescription() + "," + getAvailableQuantity();
    }

    public static CustomCake fromString(String line) {
        String[] parts = line.split(",", -1);
        if (parts[0].equals("CUSTOM_CAKE") && parts.length >= 8) {
            String imgUrl = parts.length > 8 ? parts[8] : "";
            String desc   = parts.length > 9 ? parts[9] : "";
            int qty       = parts.length > 10 ? Integer.parseInt(parts[10]) : 0;
            return new CustomCake(parts[1], parts[2], Double.parseDouble(parts[3]), parts[4],
                    parts[5], parts[6], Double.parseDouble(parts[7]), imgUrl, desc, qty);
        }
        return null;
    }
}
