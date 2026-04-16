package com.hospital.model;

/**
 * Appointment.java - Represents a booked appointment in the system.
 * 
 * This class holds all the details of an appointment booking including
 * the patient info, selected doctor, date, time slot, and the problem
 * description. Each appointment gets a unique ID when created.
 */
public class Appointment {

    private int id;                   // Unique appointment ID (auto-generated)
    private String patientName;       // Name of the patient
    private String patientPhone;      // Patient's phone number
    private int patientAge;           // Patient's age
    private String patientGender;     // Patient's gender
    private String doctorName;        // Selected doctor's name
    private String department;        // Department of the doctor
    private String date;              // Appointment date (yyyy-MM-dd format)
    private String timeSlot;          // Selected time slot (e.g., "10:00 AM")
    private String problemDescription; // Brief description of the health issue
    private String bookingTime;       // Timestamp when the booking was made

    // Default constructor
    public Appointment() {}

    // Parameterized constructor
    public Appointment(int id, String patientName, String patientPhone,
                       int patientAge, String patientGender,
                       String doctorName, String department,
                       String date, String timeSlot,
                       String problemDescription, String bookingTime) {
        this.id = id;
        this.patientName = patientName;
        this.patientPhone = patientPhone;
        this.patientAge = patientAge;
        this.patientGender = patientGender;
        this.doctorName = doctorName;
        this.department = department;
        this.date = date;
        this.timeSlot = timeSlot;
        this.problemDescription = problemDescription;
        this.bookingTime = bookingTime;
    }

    // ---- Getters and Setters ----

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }

    public String getPatientPhone() { return patientPhone; }
    public void setPatientPhone(String patientPhone) { this.patientPhone = patientPhone; }

    public int getPatientAge() { return patientAge; }
    public void setPatientAge(int patientAge) { this.patientAge = patientAge; }

    public String getPatientGender() { return patientGender; }
    public void setPatientGender(String patientGender) { this.patientGender = patientGender; }

    public String getDoctorName() { return doctorName; }
    public void setDoctorName(String doctorName) { this.doctorName = doctorName; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getTimeSlot() { return timeSlot; }
    public void setTimeSlot(String timeSlot) { this.timeSlot = timeSlot; }

    public String getProblemDescription() { return problemDescription; }
    public void setProblemDescription(String problemDescription) { this.problemDescription = problemDescription; }

    public String getBookingTime() { return bookingTime; }
    public void setBookingTime(String bookingTime) { this.bookingTime = bookingTime; }

    @Override
    public String toString() {
        return "Appointment{id=" + id + ", patient='" + patientName +
               "', doctor='" + doctorName + "', date='" + date + "'}";
    }
}
