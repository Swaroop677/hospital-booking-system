package com.hospital.data;

import com.hospital.model.Appointment;
import com.hospital.model.Department;
import com.hospital.model.Doctor;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

/**
 * HospitalData.java - Central data store for the application.
 * 
 * This class holds all the sample data used in the application:
 * - List of departments
 * - List of doctors  
 * - Available time slots
 * - Booked appointments (stored in memory)
 * 
 * In a real application, this data would come from a database.
 * For this college project, we use hardcoded sample data and
 * an in-memory ArrayList for appointments.
 * 
 * All methods are static so they can be called from any servlet
 * without creating an instance of this class.
 */
public class HospitalData {

    // =============================================
    //             DEPARTMENTS DATA
    // =============================================
    private static final List<Department> departments = new ArrayList<>(Arrays.asList(
        new Department(1, "Cardiology",
            "Expert care for heart diseases, hypertension, and cardiovascular conditions.",
            "bi-heart-pulse"),
        new Department(2, "Neurology",
            "Specialized treatment for brain, spine, and nervous system disorders.",
            "bi-activity"),
        new Department(3, "Orthopedics",
            "Comprehensive care for bones, joints, muscles, and sports injuries.",
            "bi-bandaid"),
        new Department(4, "Pediatrics",
            "Dedicated healthcare for infants, children, and adolescents.",
            "bi-emoji-smile"),
        new Department(5, "General Medicine",
            "Primary healthcare services for common illnesses and preventive care.",
            "bi-clipboard2-pulse"),
        new Department(6, "Dermatology",
            "Treatment for skin conditions, allergies, and cosmetic dermatology.",
            "bi-shield-plus"),
        new Department(7, "ENT",
            "Care for ear, nose, throat conditions and hearing disorders.",
            "bi-ear"),
        new Department(8, "Ophthalmology",
            "Complete eye care including vision correction and eye surgeries.",
            "bi-eye")
    ));

    // =============================================
    //               DOCTORS DATA
    // =============================================
    private static final List<Doctor> doctors = new ArrayList<>(Arrays.asList(
        // Cardiology Doctors
        new Doctor(1, "Dr. Rajesh Kumar", "Cardiology",
            "MBBS, MD - Cardiology, DM", 15, "Mon - Fri"),
        new Doctor(2, "Dr. Priya Sharma", "Cardiology",
            "MBBS, DNB - Cardiology", 10, "Mon - Sat"),

        // Neurology Doctors
        new Doctor(3, "Dr. Amit Patel", "Neurology",
            "MBBS, MD - Neurology, DM", 12, "Tue - Sat"),
        new Doctor(4, "Dr. Sneha Reddy", "Neurology",
            "MBBS, DNB - Neurology", 8, "Mon - Fri"),

        // Orthopedics Doctors
        new Doctor(5, "Dr. Vikram Singh", "Orthopedics",
            "MBBS, MS - Orthopedics", 18, "Mon - Fri"),
        new Doctor(6, "Dr. Kavitha Nair", "Orthopedics",
            "MBBS, DNB - Orthopedics", 9, "Mon - Sat"),

        // Pediatrics Doctors
        new Doctor(7, "Dr. Suresh Menon", "Pediatrics",
            "MBBS, MD - Pediatrics", 14, "Mon - Sat"),
        new Doctor(8, "Dr. Anjali Gupta", "Pediatrics",
            "MBBS, DCH, DNB", 7, "Tue - Sat"),

        // General Medicine Doctors
        new Doctor(9, "Dr. Ramesh Iyer", "General Medicine",
            "MBBS, MD - General Medicine", 20, "Mon - Sat"),
        new Doctor(10, "Dr. Deepa Joshi", "General Medicine",
            "MBBS, DNB - Family Medicine", 11, "Mon - Fri"),

        // Dermatology
        new Doctor(11, "Dr. Neha Kapoor", "Dermatology",
            "MBBS, MD - Dermatology", 9, "Mon - Fri"),

        // ENT
        new Doctor(12, "Dr. Arun Bhat", "ENT",
            "MBBS, MS - ENT", 13, "Mon - Sat"),

        // Ophthalmology
        new Doctor(13, "Dr. Meera Desai", "Ophthalmology",
            "MBBS, MS - Ophthalmology", 16, "Tue - Sat")
    ));

    // =============================================
    //            AVAILABLE TIME SLOTS
    // =============================================
    private static final List<String> timeSlots = new ArrayList<>(Arrays.asList(
        "09:00 AM", "09:30 AM",
        "10:00 AM", "10:30 AM",
        "11:00 AM", "11:30 AM",
        "12:00 PM", "12:30 PM",
        "02:00 PM", "02:30 PM",
        "03:00 PM", "03:30 PM",
        "04:00 PM", "04:30 PM",
        "05:00 PM"
    ));

    // =============================================
    //          BOOKED APPOINTMENTS STORAGE
    // =============================================
    // This list stores all appointments in memory.
    // Data will be lost when the server restarts.
    private static final List<Appointment> appointments = new ArrayList<>();

    // Counter for generating unique appointment IDs
    private static int appointmentIdCounter = 1000;

    // =============================================
    //             DEPARTMENT METHODS
    // =============================================

    /** Get all departments */
    public static List<Department> getAllDepartments() {
        return departments;
    }

    /** Find a department by its name */
    public static Department getDepartmentByName(String name) {
        for (Department dept : departments) {
            if (dept.getName().equalsIgnoreCase(name)) {
                return dept;
            }
        }
        return null;
    }

    // =============================================
    //              DOCTOR METHODS
    // =============================================

    /** Get all doctors */
    public static List<Doctor> getAllDoctors() {
        return doctors;
    }

    /** Get doctors filtered by department name */
    public static List<Doctor> getDoctorsByDepartment(String department) {
        // Use Java streams to filter doctors by department
        return doctors.stream()
            .filter(d -> d.getDepartment().equalsIgnoreCase(department))
            .collect(Collectors.toList());
    }

    /** Find a specific doctor by their ID */
    public static Doctor getDoctorById(int id) {
        for (Doctor doctor : doctors) {
            if (doctor.getId() == id) {
                return doctor;
            }
        }
        return null;
    }

    /** Find a doctor by their name */
    public static Doctor getDoctorByName(String name) {
        for (Doctor doctor : doctors) {
            if (doctor.getName().equals(name)) {
                return doctor;
            }
        }
        return null;
    }

    // =============================================
    //            TIME SLOT METHODS
    // =============================================

    /** Get all available time slots */
    public static List<String> getTimeSlots() {
        return timeSlots;
    }

    // =============================================
    //           APPOINTMENT METHODS
    // =============================================

    /** 
     * Add a new appointment to the list.
     * Generates a unique ID and returns the created appointment.
     */
    public static synchronized Appointment addAppointment(Appointment appointment) {
        appointment.setId(appointmentIdCounter++);
        appointments.add(appointment);
        return appointment;
    }

    /** Get all booked appointments */
    public static List<Appointment> getAllAppointments() {
        return appointments;
    }

    /** Find a specific appointment by its ID */
    public static Appointment getAppointmentById(int id) {
        for (Appointment appt : appointments) {
            if (appt.getId() == id) {
                return appt;
            }
        }
        return null;
    }

    /** Get the total number of booked appointments */
    public static int getAppointmentCount() {
        return appointments.size();
    }
}
