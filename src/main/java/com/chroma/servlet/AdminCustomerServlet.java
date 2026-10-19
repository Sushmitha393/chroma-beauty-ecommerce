package com.chroma.servlet;

import java.io.IOException;
import java.util.List;

import com.chroma.dao.UserDAO;
import com.chroma.dao.impl.UserDAOImpl;
import com.chroma.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/customers")
public class AdminCustomerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the user is logged in as ADMIN
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User loggedInUser = (User) session.getAttribute("loggedInUser");

        // Prevent customers from accessing the admin page
        if (!"ADMIN".equals(loggedInUser.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "You are not authorized to access this page.");
            return;
        }

        // Retrieve all registered users
        List<User> users = userDAO.getAllUsers();

        // Send the list to the JSP
        request.setAttribute("users", users);

        // Open the customer management page
        request.getRequestDispatcher("/admin-customers.jsp")
               .forward(request, response);
    }
}