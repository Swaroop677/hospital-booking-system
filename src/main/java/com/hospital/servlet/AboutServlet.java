package com.hospital.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AboutServlet.java - Serves the About Us page.
 * 
 * Simple servlet that forwards to the about.jsp view.
 * No data processing needed for this static page.
 * 
 * URL: /about
 */
public class AboutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/jsp/about.jsp").forward(request, response);
    }
}
