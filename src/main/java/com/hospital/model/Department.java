package com.hospital.model;

/**
 * Department.java - Represents a hospital department.
 * 
 * Each department has a name, description, and a Bootstrap icon class
 * for display on the website. Used on the home page and doctors page
 * to categorize medical services.
 */
public class Department {

    private int id;             // Unique identifier
    private String name;        // Department name (e.g., "Cardiology")
    private String description; // Short description of services
    private String icon;        // Bootstrap icon class (e.g., "bi-heart-pulse")

    // Default constructor
    public Department() {}

    // Parameterized constructor
    public Department(int id, String name, String description, String icon) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.icon = icon;
    }

    // ---- Getters and Setters ----

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getIcon() { return icon; }
    public void setIcon(String icon) { this.icon = icon; }

    @Override
    public String toString() {
        return "Department{id=" + id + ", name='" + name + "'}";
    }
}
