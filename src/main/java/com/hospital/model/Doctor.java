package com.hospital.model;

/**
 * Doctor.java - Represents a doctor in the hospital.
 * 
 * This class stores all information about a doctor including
 * their name, department, qualifications, and experience.
 * Used throughout the application for displaying doctor lists
 * and booking appointments.
 */
public class Doctor {

    private int id;                 // Unique identifier for the doctor
    private String name;            // Full name (e.g., "Dr. Rajesh Kumar")
    private String department;      // Department name (e.g., "Cardiology")
    private String qualification;   // Degrees (e.g., "MBBS, MD - Cardiology")
    private int experience;         // Years of experience
    private String availableDays;   // Days available (e.g., "Mon - Fri")
    private String imageInitial;    // First letter of name for avatar display

    // Default constructor
    public Doctor() {}

    // Parameterized constructor for easy object creation
    public Doctor(int id, String name, String department, String qualification,
                  int experience, String availableDays) {
        this.id = id;
        this.name = name;
        this.department = department;
        this.qualification = qualification;
        this.experience = experience;
        this.availableDays = availableDays;
        // Extract first letter of first name for avatar
        this.imageInitial = name.replace("Dr. ", "").substring(0, 1).toUpperCase();
    }

    // ---- Getters and Setters ----

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public String getQualification() { return qualification; }
    public void setQualification(String qualification) { this.qualification = qualification; }

    public int getExperience() { return experience; }
    public void setExperience(int experience) { this.experience = experience; }

    public String getAvailableDays() { return availableDays; }
    public void setAvailableDays(String availableDays) { this.availableDays = availableDays; }

    public String getImageInitial() { return imageInitial; }
    public void setImageInitial(String imageInitial) { this.imageInitial = imageInitial; }

    @Override
    public String toString() {
        return "Doctor{id=" + id + ", name='" + name + "', department='" + department + "'}";
    }
}
