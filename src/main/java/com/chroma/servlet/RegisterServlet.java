package com.chroma.servlet;

import java.io.IOException;

import com.chroma.dao.UserDAO;
import com.chroma.dao.impl.UserDAOImpl;
import com.chroma.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/register.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        if (fullName == null || fullName.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {

            request.setAttribute(
                "error",
                "Please fill in your name, email, and password."
            );

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        if (password.length() < 8) {
            request.setAttribute(
                "error",
                "Password must contain at least 8 characters."
            );

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        User user = new User();

        user.setFullName(fullName.trim());
        user.setEmail(email.trim().toLowerCase());
        user.setPassword(password);
        user.setPhone(phone == null ? "" : phone.trim());

        boolean registered = userDAO.registerUser(user);

        if (registered) {

            response.sendRedirect(
                request.getContextPath() + "/login?registered=true"
            );

        } else {

            request.setAttribute(
                "error",
                "Registration failed. This email may already be registered."
            );

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
        }
    }
}