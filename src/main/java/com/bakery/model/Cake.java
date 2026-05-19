package com.bakery.model;

/**
 * Inheritance: Extends Item.
 */
public class Cake extends Item {
    private String flavor;

    public Cake() { super(); }

    public Cake(String id, String name, double basePrice, String flavor, String imageUrl, String description, int availableQuantity) {
        super(id, name, basePrice, imageUrl, description, availableQuantity);
        this.flavor = flavor;
    }

    public Cake(String id, String name, double basePrice, String flavor, String imageUrl) {
        this(id, name, basePrice, flavor, imageUrl, "", 0);
    }

    public Cake(String id, String name, double basePrice, String flavor) {
        this(id, name, basePrice, flavor, "", "", 0);
    }

    public String getFlavor() { return flavor; }
    public void setFlavor(String flavor) { this.flavor = flavor; }

    @Override
    public String getType() {
        return (flavor != null && !flavor.isEmpty()) ? flavor : "Cake";
    }

    @Override
    public double calculatePrice() {
        return getBasePrice();
    }

    @Override
    public String toString() {
        return "CAKE," + getId() + "," + getName() + "," + getBasePrice() + "," + flavor + "," + getImageUrl()
                + "," + getDescription() + "," + getAvailableQuantity();
    }

    public static Cake fromString(String line) {
        String[] parts = line.split(",", -1);
        if (parts[0].equals("CAKE") && parts.length >= 5) {
            String imgUrl = parts.length > 5 ? parts[5] : "";
            String desc   = parts.length > 6 ? parts[6] : "";
            int qty       = parts.length > 7 ? Integer.parseInt(parts[7]) : 0;
            return new Cake(parts[1], parts[2], Double.parseDouble(parts[3]), parts[4], imgUrl, desc, qty);
        }
        return null;
    }
}
