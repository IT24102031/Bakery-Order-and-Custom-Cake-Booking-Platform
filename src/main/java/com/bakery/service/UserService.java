package com.bakery.service;

import com.bakery.model.User;
import jakarta.annotation.PostConstruct;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class UserService {

    @Autowired
    private FileStorageService fileService;

    private final String FILE_NAME = "customers.txt";

    /**
     * Automatically creates a default admin account when the app starts,
     * if one does not already exist.
     * Username: admin | Password: admin123
     */
    @PostConstruct
    public void seedAdminAccount() {
        boolean adminExists = getAllUsers().stream()
                .anyMatch(u -> "ADMIN".equals(u.getRole()));
        if (!adminExists) {
            User admin = new User("admin", "admin123", "admin@bakery.com", "ADMIN");
            fileService.writeToFile(FILE_NAME, admin.toString(), true);
        }
    }

    public void register(User user) {
        fileService.writeToFile(FILE_NAME, user.toString(), true);
    }

    public User login(String username, String password) {
        return getAllUsers().stream()
                .filter(u -> u.getUsername().equals(username) && u.getPassword().equals(password))
                .findFirst()
                .orElse(null);
    }

    public List<User> getAllUsers() {
        return fileService.readFromFile(FILE_NAME).stream()
                .map(User::fromString)
                .filter(Objects::nonNull)
                .collect(Collectors.toList());
    }

    public void updateUser(User updatedUser) {
        List<User> users = getAllUsers();
        for (int i = 0; i < users.size(); i++) {
            if (users.get(i).getUsername().equals(updatedUser.getUsername())) {
                users.set(i, updatedUser);
                break;
            }
        }
        fileService.overwriteFile(FILE_NAME, users.stream().map(User::toString).collect(Collectors.toList()));
    }
}
