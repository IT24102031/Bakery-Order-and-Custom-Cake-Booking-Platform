package com.bakery.model;

import java.io.Serializable;

/**
 * Encapsulation: Private attributes with public getters and setters.
 */
public class User implements Serializable {
    private String username;
    private String password;
    private String email;
    private String role; // "CUSTOMER" or "ADMIN"

    public User() {}

    public User(String username, String password, String email, String role) {
        this.username = username;
        this.password = password;
        this.email = email;
        this.role = role;
    }

    // Getters and Setters
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    @Override
    public String toString() {
        return username + "," + password + "," + email + "," + role;
    }

    public static User fromString(String line) {
        String[] parts = line.split(",");
        if (parts.length == 4) {
            return new User(parts[0], parts[1], parts[2], parts[3]);
        }
        return null;
    }
}
