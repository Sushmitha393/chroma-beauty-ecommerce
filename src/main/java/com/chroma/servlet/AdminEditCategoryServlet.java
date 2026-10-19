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

@WebServlet("/admin/categories/edit")
public class AdminEditCategoryServlet extends HttpServlet {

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

        String idText = request.getParameter("id");

        try {
            if (idText == null || idText.trim().isEmpty()) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Category ID is required."
                );
                return;
            }

            int categoryId = Integer.parseInt(idText);

            if (categoryId <= 0) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid category ID."
                );
                return;
            }

            Category category = categoryDAO.getCategoryById(categoryId);

            if (category == null) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Category not found."
                );
                return;
            }

            request.setAttribute("category", category);

            request.getRequestDispatcher("/admin-edit-category.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Category ID must be a valid number."
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String idText = request.getParameter("categoryId");
        String categoryName = request.getParameter("categoryName");
        String description = request.getParameter("description");

        try {
            if (idText == null || idText.trim().isEmpty()) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Category ID is required."
                );
                return;
            }

            int categoryId = Integer.parseInt(idText);

            if (categoryId <= 0) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid category ID."
                );
                return;
            }

            if (categoryName == null ||
                categoryName.trim().isEmpty()) {

                request.setAttribute("error", "Category name is required.");

                Category category =
                    categoryDAO.getCategoryById(categoryId);

                request.setAttribute("category", category);

                request.getRequestDispatcher("/admin-edit-category.jsp")
                       .forward(request, response);

                return;
            }

            Category category = new Category();

            category.setCategoryId(categoryId);
            category.setCategoryName(categoryName.trim());
            category.setDescription(
                description == null || description.trim().isEmpty()
                    ? null
                    : description.trim()
            );

            boolean updated = categoryDAO.updateCategory(category);

            if (updated) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/categories"
                );
            } else {
                request.setAttribute(
                    "error",
                    "Unable to update category. Please check the server console."
                );

                request.setAttribute("category", category);

                request.getRequestDispatcher("/admin-edit-category.jsp")
                       .forward(request, response);
            }

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Category ID must be a valid number."
            );
        }
    }
}