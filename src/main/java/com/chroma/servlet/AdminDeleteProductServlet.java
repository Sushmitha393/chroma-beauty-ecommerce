package com.chroma.servlet;

import java.io.IOException;

import com.chroma.dao.ProductDAO;
import com.chroma.dao.impl.ProductDAOImpl;
import com.chroma.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/products/delete")
public class AdminDeleteProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAOImpl();
    }

    // Verify that the logged-in user is an administrator
    private boolean isAdmin(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login"
            );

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

    // Delete the selected product
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        String productIdText = request.getParameter("productId");

        try {

            if (productIdText == null ||
                productIdText.trim().isEmpty()) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Product ID is required."
                );

                return;
            }

            int productId = Integer.parseInt(productIdText);

            if (productId <= 0) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid product ID."
                );

                return;
            }

            boolean deleted = productDAO.deleteProduct(productId);

            if (deleted) {

                response.sendRedirect(
                    request.getContextPath() + "/admin/products"
                );

            } else {

                response.sendError(
                    HttpServletResponse.SC_CONFLICT,
                    "Unable to delete the product. It may not exist or may be referenced by other records."
                );
            }

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Product ID must be a valid number."
            );
        }
    }
}