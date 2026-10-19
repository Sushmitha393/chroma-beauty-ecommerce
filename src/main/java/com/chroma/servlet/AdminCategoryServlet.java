package com.chroma.servlet;

import java.io.IOException;
import java.util.List;

import com.chroma.dao.CategoryDAO;
import com.chroma.dao.impl.CategoryDAOImpl;
import com.chroma.model.Category;
import com.chroma.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/categories")
public class AdminCategoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CategoryDAO categoryDAO;

    @Override
    public void init() throws ServletException {
        categoryDAO = new CategoryDAOImpl();
    }

    private boolean isAdmin(HttpServletRequest request,
                            HttpServletResponse response)
                            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }

        User user = (User) session.getAttribute("loggedInUser");

        if (!"ADMIN".equals(user.getRole())) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Access denied. Administrators only."
            );

            return false;
        }

        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        List<Category> categories = categoryDAO.getAllCategories();

        request.setAttribute("categories", categories);

        request.getRequestDispatcher("/admin-categories.jsp")
               .forward(request, response);
    }
}