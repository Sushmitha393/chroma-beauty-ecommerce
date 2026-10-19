package com.chroma.servlet;

import java.io.IOException;
import java.util.List;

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

@WebServlet("/admin/products/add")
public class AdminAddProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAOImpl();
    }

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

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        request.getRequestDispatcher("/admin-add-product.jsp")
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

        try {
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

                request.setAttribute("error",
                        "Please fill in all required fields.");

                request.getRequestDispatcher("/admin-add-product.jsp")
                       .forward(request, response);
                return;
            }

            double price = Double.parseDouble(priceText);
            int stock = Integer.parseInt(stockText);
            int categoryId = Integer.parseInt(categoryText);

            if (price <= 0 || stock < 0 || categoryId <= 0) {
                request.setAttribute("error",
                        "Enter a valid price, stock quantity, and category.");

                request.getRequestDispatcher("/admin-add-product.jsp")
                       .forward(request, response);
                return;
            }

            Product product = new Product();

            product.setProductName(name.trim());
            product.setDescription(
                    description == null ? "" : description.trim());
            product.setPrice(price);
            product.setStockQuantity(stock);
            product.setCategoryId(categoryId);
            product.setImageUrl(imageUrl.trim());
            product.setFeatured("true".equals(featuredText));

            boolean added = productDAO.addProduct(product);

            if (added) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/products"
                );
            } else {
                request.setAttribute("error",
                        "Unable to add product. Check the product details and database.");

                request.getRequestDispatcher("/admin-add-product.jsp")
                       .forward(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("error",
                    "Price, stock, and category ID must contain valid numbers.");

            request.getRequestDispatcher("/admin-add-product.jsp")
                   .forward(request, response);
        }
    }
}