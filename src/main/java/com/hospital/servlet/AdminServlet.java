package com.hospital.servlet;

import com.hospital.data.HospitalData;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminServlet.java - Dashboard for viewing all booked appointments.
 * 
 * This servlet loads all appointments from the data store and
 * displays them in a table format on the admin page.
 * 
 * In a real application, this page would require authentication.
 * For this college project, it is publicly accessible.
 * 
 * URL: /admin
 */
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Load all booked appointments
        request.setAttribute("appointments", HospitalData.getAllAppointments());
        request.setAttribute("totalAppointments", HospitalData.getAppointmentCount());
        request.setAttribute("totalDoctors", HospitalData.getAllDoctors().size());
        request.setAttribute("totalDepartments", HospitalData.getAllDepartments().size());

        // Forward to admin dashboard JSP
        request.getRequestDispatcher("/WEB-INF/jsp/admin.jsp").forward(request, response);
    }
}
