package com.bakery.model;

/**
 * Inheritance: Extends Item for standard items like bread or cookies.
 */
public class StandardBakeryItem extends Item {
    private String category; // e.g., "Bread", "Cookie"

    public StandardBakeryItem() { super(); }

    public StandardBakeryItem(String id, String name, double basePrice, String category, String imageUrl, String description, int availableQuantity) {
        super(id, name, basePrice, imageUrl, description, availableQuantity);
        this.category = category;
    }

    public StandardBakeryItem(String id, String name, double basePrice, String category, String imageUrl) {
        this(id, name, basePrice, category, imageUrl, "", 0);
    }

    public StandardBakeryItem(String id, String name, double basePrice, String category) {
        this(id, name, basePrice, category, "", "", 0);
    }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    @Override
    public String getType() {
        return (category != null && !category.isEmpty()) ? category : "Bakery Item";
    }

    @Override
    public double calculatePrice() {
        return getBasePrice();
    }

    @Override
    public String toString() {
        return "STANDARD," + getId() + "," + getName() + "," + getBasePrice() + "," + category + "," + getImageUrl()
                + "," + getDescription() + "," + getAvailableQuantity();
    }

    public static StandardBakeryItem fromString(String line) {
        String[] parts = line.split(",", -1);
        if (parts[0].equals("STANDARD") && parts.length >= 5) {
            String imgUrl = parts.length > 5 ? parts[5] : "";
            String desc   = parts.length > 6 ? parts[6] : "";
            int qty       = parts.length > 7 ? Integer.parseInt(parts[7]) : 0;
            return new StandardBakeryItem(parts[1], parts[2], Double.parseDouble(parts[3]), parts[4], imgUrl, desc, qty);
        }
        return null;
    }
}
