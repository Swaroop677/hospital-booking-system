package com.hospital.servlet;

import com.hospital.data.HospitalData;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * HomeServlet.java - Handles requests for the Home page.
 * 
 * Loads departments and stats data, then forwards to home.jsp.
 * URL: /home
 */
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Load data for the home page
        request.setAttribute("departments", HospitalData.getAllDepartments());
        request.setAttribute("doctorCount", HospitalData.getAllDoctors().size());
        request.setAttribute("departmentCount", HospitalData.getAllDepartments().size());
        request.setAttribute("appointmentCount", HospitalData.getAppointmentCount());

        // Forward to the home JSP page
        request.getRequestDispatcher("/WEB-INF/jsp/home.jsp").forward(request, response);
    }
}
