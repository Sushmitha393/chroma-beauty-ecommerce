package com.chroma.servlet;

import java.io.IOException;

import com.chroma.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the user is logged in.
        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        // Get the currently logged-in user.
        User user = (User) session.getAttribute("loggedInUser");

        // Allow only ADMIN users.
        if (!"ADMIN".equals(user.getRole())) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Access denied. Administrators only."
            );
            return;
        }

        // Open the admin dashboard.
        request.getRequestDispatcher("/admin.jsp")
               .forward(request, response);
    }
}