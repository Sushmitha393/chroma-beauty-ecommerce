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
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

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

        request.getRequestDispatcher("/login.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {

            request.setAttribute("error", "Please enter your email and password.");
            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
            return;
        }

        User user = userDAO.loginUser(email.trim().toLowerCase(), password);

        if (user != null) {

        	HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", user);

            // Redirect according to the user's role.
            if ("ADMIN".equals(user.getRole())) {

                response.sendRedirect(
                    request.getContextPath() + "/admin"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath() + "/account"
                );
            }
        } else {

            request.setAttribute("error", "Invalid email or password.");
            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }
}