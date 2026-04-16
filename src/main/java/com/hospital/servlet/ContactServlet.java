package com.hospital.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * ContactServlet.java - Handles the Contact Us page.
 * 
 * GET  /contact → Shows the contact form.
 * POST /contact → Processes the form (shows a success message).
 * 
 * In a real application, the POST would send an email or save
 * the message to a database. Here we simply show a confirmation.
 * 
 * URL: /contact
 */
public class ContactServlet extends HttpServlet {

    /** Display the contact form */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/jsp/contact.jsp").forward(request, response);
    }

    /** Process the contact form submission */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read form fields
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        // Basic validation
        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            message == null || message.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Please fill in all required fields.");
            request.getRequestDispatcher("/WEB-INF/jsp/contact.jsp").forward(request, response);
            return;
        }

        // In a real app, we would send an email or save to database here.
        // For this demo, we just show a success message.
        request.setAttribute("successMessage",
            "Thank you, " + name.trim() + "! Your message has been received. " +
            "We will get back to you at " + email.trim() + " shortly.");

        request.getRequestDispatcher("/WEB-INF/jsp/contact.jsp").forward(request, response);
    }
}
