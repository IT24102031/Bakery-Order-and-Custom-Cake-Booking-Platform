package com.bakery.controller;

import com.bakery.model.*;
import com.bakery.service.*;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Controller
public class MainController {

    @Autowired
    private UserService userService;
    @Autowired
    private ProductService productService;
    @Autowired
    private OrderService orderService;
    @Autowired
    private CustomCakeService customCakeService;

    @GetMapping("/")
    public String index(@RequestParam(required = false) String search, @RequestParam(required = false) String category,
            Model model, HttpSession session) {
        model.addAttribute("user", session.getAttribute("user"));

        List<Item> products = productService.getAllProducts();

        if (category != null && !category.isEmpty()) {
            final String cat = category.trim().toLowerCase();
            products = products.stream()
                    .filter(p -> {
                        // CustomCake MUST come before Cake (it extends Cake)
                        if (p instanceof CustomCake) {
                            return cat.equals("cake") || cat.equals("custom");
                        } else if (p instanceof Cake) {
                            String flavor = ((Cake) p).getFlavor();
                            if (cat.equals("cake")) {
                                // "Cake" tab: show regular Cakes (not sub-categories)
                                return flavor == null || flavor.isEmpty()
                                        || flavor.equalsIgnoreCase("cake")
                                        || flavor.equalsIgnoreCase("vanilla")
                                        || flavor.equalsIgnoreCase("chocolate")
                                        || flavor.equalsIgnoreCase("venila")
                                        || (!flavor.equalsIgnoreCase("cupcake")
                                            && !flavor.equalsIgnoreCase("donut")
                                            && !flavor.equalsIgnoreCase("pastry")
                                            && !flavor.equalsIgnoreCase("cookie")
                                            && !flavor.equalsIgnoreCase("beverage"));
                            }
                            // Cupcake, Donut, etc.: match by flavor field
                            return flavor != null && flavor.trim().equalsIgnoreCase(cat);
                        } else if (p instanceof StandardBakeryItem) {
                            String itemCat = ((StandardBakeryItem) p).getCategory();
                            return itemCat != null && itemCat.trim().equalsIgnoreCase(cat);
                        }
                        return false;
                    })
                    .toList();
        }


        if (search != null && !search.isEmpty()) {
            products = products.stream()
                    .filter(p -> p.getName().toLowerCase().contains(search.toLowerCase()))
                    .toList();
        }

        model.addAttribute("products", products);
        return "index";
    }

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String username, @RequestParam String password, HttpSession session,
            Model model) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("user", user);
            return "redirect:/";
        }
        model.addAttribute("error", "Invalid username or password");
        return "login";
    }

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(@RequestParam String username, @RequestParam String password, @RequestParam String email) {
        User user = new User(username, password, email, "CUSTOMER");
        userService.register(user);
        return "redirect:/login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    @GetMapping("/product/{id}")
    public String productDetail(@PathVariable String id, Model model) {
        Item item = productService.getProductById(id);
        model.addAttribute("product", item);
        return "product-detail";
    }

    @PostMapping("/cart/add")
    public String addToCart(@RequestParam String productId, @RequestParam(required = false) Double weight,
            @RequestParam(required = false) String frosting, @RequestParam(required = false) String toppings,
            @RequestParam(defaultValue = "1") int quantity, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";

        Item item = productService.getProductById(productId);
        double price = item.calculatePrice();

        if (item instanceof CustomCake && weight != null) {
            CustomCake cc = (CustomCake) item;
            cc.setWeight(weight);
            cc.setFrosting(frosting != null ? frosting : "");
            cc.setToppings(toppings != null ? toppings : "");
            price = cc.calculatePrice();
        } else if (weight != null) {
            price += (weight - 1.0) * 1000;
        }

        com.bakery.model.CartItem cartItem = new com.bakery.model.CartItem(productId, item.getName(), price, weight,
                frosting, toppings, quantity);

        java.util.List<com.bakery.model.CartItem> cart = (java.util.List<com.bakery.model.CartItem>) session
                .getAttribute("cart");
        if (cart == null) {
            cart = new java.util.ArrayList<>();
        }
        cart.add(cartItem);
        session.setAttribute("cart", cart);

        return "redirect:/cart";
    }

    @GetMapping("/cart")
    public String viewCart(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";

        java.util.List<com.bakery.model.CartItem> cart = (java.util.List<com.bakery.model.CartItem>) session
                .getAttribute("cart");
        if (cart == null) {
            cart = new java.util.ArrayList<>();
        }

        double total = cart.stream().mapToDouble(item -> item.getPrice() * item.getQuantity()).sum();
        model.addAttribute("cart", cart);
        model.addAttribute("total", total);

        return "cart";
    }

    @PostMapping("/cart/update")
    public String updateCartQuantity(@RequestParam String cartItemId, @RequestParam int quantity, HttpSession session) {
        java.util.List<com.bakery.model.CartItem> cart = (java.util.List<com.bakery.model.CartItem>) session
                .getAttribute("cart");
        if (cart != null) {
            for (com.bakery.model.CartItem item : cart) {
                if (item.getCartItemId().equals(cartItemId)) {
                    item.setQuantity(quantity > 0 ? quantity : 1);
                    break;
                }
            }
            session.setAttribute("cart", cart);
        }
        return "redirect:/cart";
    }

    @PostMapping("/cart/remove")
    public String removeFromCart(@RequestParam String cartItemId, HttpSession session) {
        java.util.List<com.bakery.model.CartItem> cart = (java.util.List<com.bakery.model.CartItem>) session
                .getAttribute("cart");
        if (cart != null) {
            cart.removeIf(item -> item.getCartItemId().equals(cartItemId));
            session.setAttribute("cart", cart);
        }
        return "redirect:/cart";
    }

    @GetMapping("/checkout")
    public String checkoutPage(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";

        java.util.List<com.bakery.model.CartItem> cart = (java.util.List<com.bakery.model.CartItem>) session
                .getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            return "redirect:/cart";
        }
        double total = cart.stream().mapToDouble(item -> item.getPrice() * item.getQuantity()).sum();
        model.addAttribute("cart", cart);
        model.addAttribute("total", total);

        return "checkout";
    }

    @PostMapping("/place-order")
    public String placeOrder(@RequestParam String customerName, @RequestParam String phoneNumber,
            @RequestParam String address, @RequestParam String paymentMethod, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";

        java.util.List<com.bakery.model.CartItem> cart = (java.util.List<com.bakery.model.CartItem>) session
                .getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            return "redirect:/cart";
        }

        double totalPrice = cart.stream().mapToDouble(item -> item.getPrice() * item.getQuantity()).sum();
        String orderId = java.util.UUID.randomUUID().toString().substring(0, 8);

        Order order = new Order(
                orderId,
                user.getUsername(),
                "MULTIPLE_ITEMS",
                totalPrice,
                "PENDING",
                java.time.LocalDateTime.now().toString(),
                customerName, phoneNumber, address, paymentMethod);

        orderService.placeOrder(order);
        orderService.saveOrderDetails(orderId, cart);

        session.removeAttribute("cart");
        return "redirect:/my-orders";
    }

    @GetMapping("/custom-cake-booking")
    public String customCakeBookingPage(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";
        return "custom-cake-booking";
    }

    @PostMapping("/custom-cake-booking")
    public String submitCustomCakeBooking(@RequestParam String cakeType, @RequestParam String cakeSize,
            @RequestParam String flavor, @RequestParam String customMessage, @RequestParam String deliveryDate,
            @RequestParam String specialInstructions, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";

        CustomCakeBooking booking = new CustomCakeBooking(user.getUsername(), cakeType, cakeSize, flavor, customMessage,
                deliveryDate, "", specialInstructions);
        customCakeService.saveBooking(booking);

        model.addAttribute("successMessage",
                "Your custom cake booking request has been submitted successfully! We will contact you soon.");
        return "custom-cake-booking";
    }

    @PostMapping("/update-order")
    public String updateOrder(@RequestParam String orderId, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";

        // Fetch details of the order
        java.util.List<com.bakery.model.CartItem> items = orderService.getOrderDetails(orderId);

        // If it's an older order (no details in txt), create a mock CartItem from the
        // order itself
        if (items.isEmpty()) {
            Order o = orderService.getAllOrders().stream().filter(or -> or.getOrderId().equals(orderId)).findFirst()
                    .orElse(null);
            if (o != null && !o.getItemId().equals("MULTIPLE_ITEMS")) {
                Item item = productService.getProductById(o.getItemId());
                if (item != null) {
                    items.add(new com.bakery.model.CartItem(o.getItemId(), item.getName(), o.getTotalPrice(), null,
                            null, null, 1));
                }
            }
        }

        // Cancel the existing order
        orderService.updateOrderStatus(orderId, "CANCELLED");

        // Load items into cart
        session.setAttribute("cart", items);

        return "redirect:/cart";
    }

    @PostMapping("/cancel-order")
    public String cancelOrder(@RequestParam String orderId, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";

        orderService.updateOrderStatus(orderId, "CANCELLED");
        return "redirect:/my-orders";
    }

    @GetMapping("/my-orders")
    public String myOrders(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null)
            return "redirect:/login";
        model.addAttribute("orders", orderService.getOrdersByCustomer(user.getUsername()));
        return "orders";
    }

    @GetMapping("/admin")
    public String adminDashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole()))
            return "redirect:/";
        model.addAttribute("products", productService.getAllProducts());
        model.addAttribute("orders", orderService.getAllOrders());
        return "admin";
    }

    @PostMapping("/admin/add-product")
    public String addProduct(@RequestParam String type, @RequestParam String name, @RequestParam double price,
            @RequestParam String extra, @RequestParam(required = false, defaultValue = "") String imageUrl,
            @RequestParam(required = false, defaultValue = "") String description,
            @RequestParam(required = false, defaultValue = "0") int availableQuantity,
            HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole()))
            return "redirect:/";

        Item item;
        String id = UUID.randomUUID().toString().substring(0, 5);
        if ("CAKE".equals(type)) {
            item = new Cake(id, name, price, extra, imageUrl, description, availableQuantity);
        } else if ("CUSTOM".equals(type)) {
            item = new CustomCake(id, name, price, extra, "", "", 1.0, imageUrl, description, availableQuantity);
        } else {
            item = new StandardBakeryItem(id, name, price, extra, imageUrl, description, availableQuantity);
        }
        productService.addProduct(item);
        return "redirect:/admin";
    }

    @GetMapping("/admin/edit-product/{id}")
    public String editProductPage(@PathVariable String id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole()))
            return "redirect:/";
        Item item = productService.getProductById(id);
        model.addAttribute("product", item);

        String extra = "";
        if (item instanceof Cake) {
            extra = ((Cake) item).getFlavor();
        } else if (item instanceof StandardBakeryItem) {
            extra = ((StandardBakeryItem) item).getCategory();
        }
        model.addAttribute("extra", extra);

        return "edit-product";
    }

    @PostMapping("/admin/update-product")
    public String updateProduct(@RequestParam String id, @RequestParam String type, @RequestParam String name,
            @RequestParam double price, @RequestParam String extra,
            @RequestParam(required = false, defaultValue = "") String imageUrl,
            @RequestParam(required = false, defaultValue = "") String description,
            @RequestParam(required = false, defaultValue = "0") int availableQuantity,
            HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole()))
            return "redirect:/";

        Item item;
        if ("CAKE".equals(type)) {
            item = new Cake(id, name, price, extra, imageUrl, description, availableQuantity);
        } else if ("CUSTOM".equals(type)) {
            item = new CustomCake(id, name, price, extra, "", "", 1.0, imageUrl, description, availableQuantity);
        } else {
            item = new StandardBakeryItem(id, name, price, extra, imageUrl, description, availableQuantity);
        }
        productService.updateProduct(item);
        return "redirect:/admin";
    }

    @GetMapping("/admin/delete-product/{id}")
    public String deleteProduct(@PathVariable String id, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole()))
            return "redirect:/";
        productService.deleteProduct(id);
        return "redirect:/admin";
    }

    @PostMapping("/admin/update-order-status")
    public String updateOrderStatus(@RequestParam String orderId, @RequestParam String status, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole()))
            return "redirect:/";
        orderService.updateOrderStatus(orderId, status);
        return "redirect:/admin";
    }

    @GetMapping("/admin/delete-order/{id}")
    public String deleteOrder(@PathVariable String id, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole()))
            return "redirect:/";
        orderService.deleteOrder(id);
        return "redirect:/admin";
    }
}
