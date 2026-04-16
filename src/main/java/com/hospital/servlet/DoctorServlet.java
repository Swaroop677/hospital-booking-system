package com.hospital.servlet;

import com.hospital.data.HospitalData;
import com.hospital.model.Doctor;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * DoctorServlet.java - Handles requests for the Doctors/Departments page.
 * 
 * Supports optional filtering by department using the "dept" query parameter.
 * URL: /doctors or /doctors?dept=Cardiology
 */
public class DoctorServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if a department filter is applied
        String department = request.getParameter("dept");

        List<Doctor> doctorList;
        if (department != null && !department.isEmpty() && !department.equals("All")) {
            // Filter doctors by selected department
            doctorList = HospitalData.getDoctorsByDepartment(department);
            request.setAttribute("selectedDept", department);
        } else {
            // Show all doctors
            doctorList = HospitalData.getAllDoctors();
            request.setAttribute("selectedDept", "All");
        }

        // Set data for the JSP page
        request.setAttribute("doctors", doctorList);
        request.setAttribute("departments", HospitalData.getAllDepartments());

        // Forward to the doctors JSP page
        request.getRequestDispatcher("/WEB-INF/jsp/doctors.jsp").forward(request, response);
    }
}
