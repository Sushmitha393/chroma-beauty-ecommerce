package com.chroma.servlet;

import java.io.IOException;

import com.chroma.dao.ProductDAO;
import com.chroma.dao.impl.ProductDAOImpl;
import com.chroma.model.Product;
import com.chroma.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/products/edit")
public class AdminEditProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAOImpl();
    }

    // Check whether the current user is an administrator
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

    // GET: Load the existing product
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        try {
            int productId = Integer.parseInt(
                request.getParameter("id")
            );

            Product product = productDAO.getProductById(productId);

            if (product == null) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Product not found."
                );
                return;
            }

            request.setAttribute("product", product);

            request.getRequestDispatcher("/admin-edit-product.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid product ID."
            );
        }
    }

    // POST: Update the product
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");

        try {
            int productId = Integer.parseInt(
                request.getParameter("productId")
            );

            String name = request.getParameter("productName");
            String description = request.getParameter("description");
            String priceText = request.getParameter("price");
            String stockText = request.getParameter("stockQuantity");
            String categoryText = request.getParameter("categoryId");
            String imageUrl = request.getParameter("imageUrl");
            String featuredText = request.getParameter("featured");

            if (name == null || name.trim().isEmpty()
                    || priceText == null || stockText == null
                    || categoryText == null
                    || imageUrl == null || imageUrl.trim().isEmpty()) {

                showError(request, response,
                    "Please fill in all required fields.", productId);
                return;
            }

            double price = Double.parseDouble(priceText);
            int stock = Integer.parseInt(stockText);
            int categoryId = Integer.parseInt(categoryText);

            if (price <= 0 || stock < 0 || categoryId <= 0) {

                showError(request, response,
                    "Enter a valid price, stock quantity, and category.",
                    productId);
                return;
            }

            // Confirm that the product exists
            Product product = productDAO.getProductById(productId);

            if (product == null) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Product not found."
                );
                return;
            }

            product.setProductName(name.trim());

            product.setDescription(
                description == null ? "" : description.trim()
            );

            product.setPrice(price);
            product.setStockQuantity(stock);
            product.setCategoryId(categoryId);
            product.setImageUrl(imageUrl.trim());
            product.setFeatured("true".equals(featuredText));

            boolean updated = productDAO.updateProduct(product);

            if (updated) {

                response.sendRedirect(
                    request.getContextPath() + "/admin/products"
                );

            } else {

                request.setAttribute("product", product);
                request.setAttribute("error",
                    "Unable to update the product. Please check the details.");

                request.getRequestDispatcher("/admin-edit-product.jsp")
                       .forward(request, response);
            }

        } catch (NumberFormatException e) {

            request.setAttribute("error",
                "Product ID, price, stock, and category must be valid numbers.");

            request.getRequestDispatcher("/admin/products")
                   .forward(request, response);
        }
    }

    // Display an error while retaining the selected product
    private void showError(HttpServletRequest request,
                           HttpServletResponse response,
                           String message,
                           int productId)
            throws ServletException, IOException {

        Product product = productDAO.getProductById(productId);

        request.setAttribute("product", product);
        request.setAttribute("error", message);

        request.getRequestDispatcher("/admin-edit-product.jsp")
               .forward(request, response);
    }
}