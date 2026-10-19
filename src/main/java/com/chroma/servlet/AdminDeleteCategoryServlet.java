package com.chroma.servlet;

import java.io.IOException;

import com.chroma.dao.CategoryDAO;
import com.chroma.dao.impl.CategoryDAOImpl;
import com.chroma.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/categories/delete")
public class AdminDeleteCategoryServlet extends HttpServlet {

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
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        String idText = request.getParameter("categoryId");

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

            boolean deleted = categoryDAO.deleteCategory(categoryId);

            if (deleted) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/categories?deleted=true"
                );
            } else {
                response.sendRedirect(
                    request.getContextPath() + "/admin/categories?deleteError=true"
                );
            }

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Category ID must be a valid number."
            );
        }
    }
}