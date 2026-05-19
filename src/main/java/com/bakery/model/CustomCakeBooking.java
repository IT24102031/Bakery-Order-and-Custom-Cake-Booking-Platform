package com.bakery.model;

import java.io.Serializable;
import java.util.UUID;

public class CustomCakeBooking implements Serializable {
    private String bookingId;
    private String customerUsername;
    private String cakeType;
    private String cakeSize;
    private String flavor;
    private String customMessage;
    private String deliveryDate;
    private String referenceImage;
    private String specialInstructions;

    public CustomCakeBooking() {
        this.bookingId = UUID.randomUUID().toString();
    }

    public CustomCakeBooking(String customerUsername, String cakeType, String cakeSize, String flavor, String customMessage, String deliveryDate, String referenceImage, String specialInstructions) {
        this.bookingId = UUID.randomUUID().toString();
        this.customerUsername = customerUsername;
        this.cakeType = cakeType;
        this.cakeSize = cakeSize;
        this.flavor = flavor;
        this.customMessage = customMessage;
        this.deliveryDate = deliveryDate;
        this.referenceImage = referenceImage;
        this.specialInstructions = specialInstructions;
    }

    public String getBookingId() { return bookingId; }
    public void setBookingId(String bookingId) { this.bookingId = bookingId; }

    public String getCustomerUsername() { return customerUsername; }
    public void setCustomerUsername(String customerUsername) { this.customerUsername = customerUsername; }

    public String getCakeType() { return cakeType; }
    public void setCakeType(String cakeType) { this.cakeType = cakeType; }

    public String getCakeSize() { return cakeSize; }
    public void setCakeSize(String cakeSize) { this.cakeSize = cakeSize; }

    public String getFlavor() { return flavor; }
    public void setFlavor(String flavor) { this.flavor = flavor; }

    public String getCustomMessage() { return customMessage; }
    public void setCustomMessage(String customMessage) { this.customMessage = customMessage; }

    public String getDeliveryDate() { return deliveryDate; }
    public void setDeliveryDate(String deliveryDate) { this.deliveryDate = deliveryDate; }

    public String getReferenceImage() { return referenceImage; }
    public void setReferenceImage(String referenceImage) { this.referenceImage = referenceImage; }

    public String getSpecialInstructions() { return specialInstructions; }
    public void setSpecialInstructions(String specialInstructions) { this.specialInstructions = specialInstructions; }

    @Override
    public String toString() {
        return bookingId + "," + customerUsername + "," + cakeType + "," + cakeSize + "," + flavor + "," + customMessage + "," + deliveryDate + "," + referenceImage + "," + specialInstructions;
    }
}
