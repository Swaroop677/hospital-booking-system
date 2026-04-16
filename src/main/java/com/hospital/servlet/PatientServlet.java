package com.hospital.servlet;

import com.hospital.model.Patient;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * PatientServlet.java - Handles patient registration.
 * 
 * GET  /patient → Shows the registration form.
 * POST /patient → Saves patient info to session and redirects to booking.
 * 
 * The patient data is stored in the session so it can be used
 * to pre-fill the appointment booking form.
 */
public class PatientServlet extends HttpServlet {

    /** Display the patient registration form */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if patient is already registered in this session
        HttpSession session = request.getSession();
        Patient existingPatient = (Patient) session.getAttribute("patient");
        if (existingPatient != null) {
            request.setAttribute("patient", existingPatient);
        }

        request.getRequestDispatcher("/WEB-INF/jsp/patient.jsp").forward(request, response);
    }

    /** Process patient registration form */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read form fields
        String name = request.getParameter("name");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String address = request.getParameter("address");

        // Basic validation
        if (name == null || name.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Name and phone number are required.");
            request.getRequestDispatcher("/WEB-INF/jsp/patient.jsp").forward(request, response);
            return;
        }

        // Parse age
        int age = 0;
        try {
            age = Integer.parseInt(ageStr.trim());
        } catch (NumberFormatException e) {
            age = 0;
        }

        // Create patient object
        Patient patient = new Patient(
            1,                              // Simple static ID
            name.trim(),
            age,
            gender,
            phone.trim(),
            (email != null ? email.trim() : ""),
            (address != null ? address.trim() : "")
        );

        // Store patient in the session
        HttpSession session = request.getSession();
        session.setAttribute("patient", patient);

        // Set success message and redirect to booking
        session.setAttribute("successMessage", "Registration successful! You can now book an appointment.");
        response.sendRedirect(request.getContextPath() + "/booking");
    }
}
