package com.bakery.service;

import com.bakery.model.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class ProductService {

    @Autowired
    private FileStorageService fileService;

    private final String FILE_NAME = "cakes.txt";

    public void addProduct(Item item) {
        fileService.writeToFile(FILE_NAME, item.toString(), true);
    }

    public List<Item> getAllProducts() {
        return fileService.readFromFile(FILE_NAME).stream()
                .map(this::parseItem)
                .filter(Objects::nonNull)
                .collect(Collectors.toList());
    }

    public void deleteProduct(String id) {
        List<Item> products = getAllProducts();
        products.removeIf(p -> p.getId().equals(id));
        fileService.overwriteFile(FILE_NAME, products.stream().map(Item::toString).collect(Collectors.toList()));
    }

    public void updateProduct(Item updatedItem) {
        List<Item> products = getAllProducts();
        for (int i = 0; i < products.size(); i++) {
            if (products.get(i).getId().equals(updatedItem.getId())) {
                products.set(i, updatedItem);
                break;
            }
        }
        fileService.overwriteFile(FILE_NAME, products.stream().map(Item::toString).collect(Collectors.toList()));
    }

    public Item getProductById(String id) {
        return getAllProducts().stream()
                .filter(p -> p.getId().equals(id))
                .findFirst()
                .orElse(null);
    }

    private Item parseItem(String line) {
        if (line.startsWith("CAKE,")) return Cake.fromString(line);
        if (line.startsWith("CUSTOM_CAKE,")) return CustomCake.fromString(line);
        if (line.startsWith("STANDARD,")) return StandardBakeryItem.fromString(line);
        return null;
    }
}
