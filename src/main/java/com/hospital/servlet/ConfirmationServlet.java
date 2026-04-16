package com.hospital.servlet;

import com.hospital.data.HospitalData;
import com.hospital.model.Appointment;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * ConfirmationServlet.java - Displays booking confirmation.
 * 
 * After a successful booking, the user is redirected here with
 * the appointment ID as a query parameter. This servlet fetches
 * the appointment details and shows the confirmation page.
 * 
 * URL: /confirmation?id=1001
 */
public class ConfirmationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get the appointment ID from the URL
        String idStr = request.getParameter("id");

        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);

                // Look up the appointment in our data store
                Appointment appointment = HospitalData.getAppointmentById(id);

                if (appointment != null) {
                    // Appointment found - set it for the JSP page
                    request.setAttribute("appointment", appointment);
                } else {
                    // No appointment with this ID
                    request.setAttribute("errorMessage", "Appointment not found.");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid appointment ID.");
            }
        } else {
            request.setAttribute("errorMessage", "No appointment ID provided.");
        }

        // Forward to the confirmation JSP page
        request.getRequestDispatcher("/WEB-INF/jsp/confirmation.jsp").forward(request, response);
    }
}
