package com.hospital.model;

/**
 * Patient.java - Represents a patient registering in the system.
 * 
 * This class stores patient details like name, age, gender, and contact info.
 * Patient data is stored in the session after registration so it can
 * be pre-filled on the appointment booking form.
 */
public class Patient {

    private int id;          // Unique identifier
    private String name;     // Full name of the patient
    private int age;         // Age in years
    private String gender;   // Gender (Male/Female/Other)
    private String phone;    // Contact phone number
    private String email;    // Email address
    private String address;  // Residential address

    // Default constructor
    public Patient() {}

    // Parameterized constructor
    public Patient(int id, String name, int age, String gender,
                   String phone, String email, String address) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.gender = gender;
        this.phone = phone;
        this.email = email;
        this.address = address;
    }

    // ---- Getters and Setters ----

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    @Override
    public String toString() {
        return "Patient{id=" + id + ", name='" + name + "', phone='" + phone + "'}";
    }
}
