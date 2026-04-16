package com.hospital.servlet;

import com.hospital.data.HospitalData;
import com.hospital.model.Appointment;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * BookingServlet.java - Handles appointment booking.
 * 
 * GET  /booking  → Shows the booking form with doctors, departments, and time slots.
 * POST /booking  → Validates and processes the booking form submission.
 *                   On success, redirects to the confirmation page.
 *                   On failure, redisplays the form with error messages.
 */
public class BookingServlet extends HttpServlet {

    /**
     * Display the appointment booking form.
     * Pre-loads doctors, departments, and available time slots.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Load form data
        request.setAttribute("doctors", HospitalData.getAllDoctors());
        request.setAttribute("departments", HospitalData.getAllDepartments());
        request.setAttribute("timeSlots", HospitalData.getTimeSlots());

        // Check if a specific doctor was pre-selected (from doctor page "Book Now" button)
        String doctorId = request.getParameter("doctorId");
        if (doctorId != null) {
            request.setAttribute("preSelectedDoctor", doctorId);
        }

        // Forward to the booking form JSP
        request.getRequestDispatcher("/WEB-INF/jsp/booking.jsp").forward(request, response);
    }

    /**
     * Process the booking form submission.
     * Validates required fields, creates an appointment, and redirects to confirmation.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ---- Step 1: Read form data ----
        String patientName = request.getParameter("patientName");
        String patientPhone = request.getParameter("patientPhone");
        String ageStr = request.getParameter("patientAge");
        String patientGender = request.getParameter("patientGender");
        String department = request.getParameter("department");
        String doctorName = request.getParameter("doctorName");
        String date = request.getParameter("appointmentDate");
        String timeSlot = request.getParameter("timeSlot");
        String problem = request.getParameter("problemDescription");

        // ---- Step 2: Validate required fields ----
        StringBuilder errors = new StringBuilder();

        if (patientName == null || patientName.trim().isEmpty()) {
            errors.append("Patient name is required. ");
        }
        if (patientPhone == null || patientPhone.trim().isEmpty()) {
            errors.append("Phone number is required. ");
        }
        if (ageStr == null || ageStr.trim().isEmpty()) {
            errors.append("Age is required. ");
        }
        if (department == null || department.trim().isEmpty()) {
            errors.append("Please select a department. ");
        }
        if (doctorName == null || doctorName.trim().isEmpty()) {
            errors.append("Please select a doctor. ");
        }
        if (date == null || date.trim().isEmpty()) {
            errors.append("Please select an appointment date. ");
        }
        if (timeSlot == null || timeSlot.trim().isEmpty()) {
            errors.append("Please select a time slot. ");
        }

        // If there are validation errors, redisplay the form
        if (errors.length() > 0) {
            request.setAttribute("errorMessage", errors.toString());
            request.setAttribute("doctors", HospitalData.getAllDoctors());
            request.setAttribute("departments", HospitalData.getAllDepartments());
            request.setAttribute("timeSlots", HospitalData.getTimeSlots());
            request.getRequestDispatcher("/WEB-INF/jsp/booking.jsp").forward(request, response);
            return;
        }

        // ---- Step 3: Parse age safely ----
        int patientAge = 0;
        try {
            patientAge = Integer.parseInt(ageStr.trim());
        } catch (NumberFormatException e) {
            patientAge = 0; // Default if parsing fails
        }

        // ---- Step 4: Create the appointment object ----
        String bookingTime = LocalDateTime.now()
            .format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss"));

        Appointment appointment = new Appointment(
            0,                          // ID will be auto-generated
            patientName.trim(),
            patientPhone.trim(),
            patientAge,
            patientGender,
            doctorName,
            department,
            date,
            timeSlot,
            (problem != null ? problem.trim() : "Not specified"),
            bookingTime
        );

        // ---- Step 5: Save the appointment ----
        Appointment saved = HospitalData.addAppointment(appointment);

        // ---- Step 6: Redirect to confirmation page ----
        response.sendRedirect(request.getContextPath() + "/confirmation?id=" + saved.getId());
    }
}
