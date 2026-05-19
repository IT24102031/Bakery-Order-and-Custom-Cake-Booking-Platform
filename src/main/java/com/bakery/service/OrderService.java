package com.bakery.service;

import com.bakery.model.Order;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class OrderService {

    @Autowired
    private FileStorageService fileService;

    private final String FILE_NAME = "orders.txt";

    public void placeOrder(Order order) {
        fileService.writeToFile(FILE_NAME, order.toString(), true);
    }

    public void saveOrderDetails(String orderId, List<com.bakery.model.CartItem> items) {
        for (com.bakery.model.CartItem item : items) {
            String line = orderId + "," + item.toString();
            fileService.writeToFile("order_details.txt", line, true);
        }
    }

    public List<com.bakery.model.CartItem> getOrderDetails(String orderId) {
        List<com.bakery.model.CartItem> items = new ArrayList<>();
        List<String> lines = fileService.readFromFile("order_details.txt");
        for (String line : lines) {
            String[] parts = line.split(",", -1);
            if (parts.length >= 8 && parts[0].equals(orderId)) {
                com.bakery.model.CartItem item = new com.bakery.model.CartItem();
                item.setCartItemId(parts[1]);
                item.setProductId(parts[2]);
                item.setName(parts[3]);
                item.setPrice(Double.parseDouble(parts[4]));
                item.setWeight(parts[5].isEmpty() ? null : Double.parseDouble(parts[5]));
                item.setFrosting(parts[6].isEmpty() ? null : parts[6]);
                item.setToppings(parts[7].isEmpty() ? null : parts[7]);
                if (parts.length >= 9) {
                    item.setQuantity(Integer.parseInt(parts[8]));
                } else {
                    item.setQuantity(1); // fallback for older orders
                }
                items.add(item);
            }
        }
        return items;
    }

    public void deleteOrderDetails(String orderId) {
        List<String> lines = fileService.readFromFile("order_details.txt");
        lines.removeIf(line -> line.startsWith(orderId + ","));
        fileService.overwriteFile("order_details.txt", lines);
    }

    public List<Order> getAllOrders() {
        return fileService.readFromFile(FILE_NAME).stream()
                .map(Order::fromString)
                .filter(Objects::nonNull)
                .collect(Collectors.toList());
    }

    public List<Order> getOrdersByCustomer(String username) {
        return getAllOrders().stream()
                .filter(o -> o.getCustomerUsername().equals(username))
                .collect(Collectors.toList());
    }

    public void updateOrderStatus(String orderId, String newStatus) {
        List<Order> orders = getAllOrders();
        for (Order o : orders) {
            if (o.getOrderId().equals(orderId)) {
                o.setStatus(newStatus);
                break;
            }
        }
        fileService.overwriteFile(FILE_NAME, orders.stream().map(Order::toString).collect(Collectors.toList()));
    }

    public void deleteOrder(String orderId) {
        List<Order> orders = getAllOrders();
        orders.removeIf(o -> o.getOrderId().equals(orderId));
        fileService.overwriteFile(FILE_NAME, orders.stream().map(Order::toString).collect(Collectors.toList()));
    }
}
