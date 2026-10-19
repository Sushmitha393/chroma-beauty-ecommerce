package com.chroma.servlet;

import java.io.IOException;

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

@WebServlet("/admin/categories/add")
public class AdminAddCategoryServlet extends HttpServlet {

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

        request.getRequestDispatcher("/admin-add-category.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String categoryName = request.getParameter("categoryName");
        String description = request.getParameter("description");

        if (categoryName == null || categoryName.trim().isEmpty()) {

            request.setAttribute("error", "Category name is required.");

            request.getRequestDispatcher("/admin-add-category.jsp")
                   .forward(request, response);

            return;
        }

        Category category = new Category();

        category.setCategoryName(categoryName.trim());
        category.setDescription(
            description == null || description.trim().isEmpty()
                ? null
                : description.trim()
        );

        boolean added = categoryDAO.addCategory(category);

        if (added) {

            response.sendRedirect(
                request.getContextPath() + "/admin/categories"
            );

        } else {

            request.setAttribute(
                "error",
                "Unable to add category. Please check the server console."
            );

            request.getRequestDispatcher("/admin-add-category.jsp")
                   .forward(request, response);
        }
    }
}