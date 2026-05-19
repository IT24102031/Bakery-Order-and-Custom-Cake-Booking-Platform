package com.bakery.service;

import com.bakery.model.CustomCakeBooking;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class CustomCakeService {

    @Autowired
    private FileStorageService fileService;

    private final String FILE_NAME = "custom_cakes.txt";

    public void saveBooking(CustomCakeBooking booking) {
        // Since we are writing to a CSV-like text file, let's sanitize inputs that might have commas
        String sanitizedMessage = booking.getCustomMessage() != null ? booking.getCustomMessage().replace(",", " ") : "";
        String sanitizedInstructions = booking.getSpecialInstructions() != null ? booking.getSpecialInstructions().replace(",", " ") : "";
        
        booking.setCustomMessage(sanitizedMessage);
        booking.setSpecialInstructions(sanitizedInstructions);

        fileService.writeToFile(FILE_NAME, booking.toString(), true);
    }
}
