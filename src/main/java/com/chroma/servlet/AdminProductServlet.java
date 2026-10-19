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

@WebServlet("/admin/products")
public class AdminProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Check the login session.
        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        // Check administrator privileges.
        User user = (User) session.getAttribute("loggedInUser");

        if (!"ADMIN".equals(user.getRole())) {
            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Access denied. Administrators only."
            );
            return;
        }

        // Retrieve all products from MySQL.
        List<Product> products = productDAO.getAllProducts();

        request.setAttribute("products", products);

        // Display the product-management page.
        request.getRequestDispatcher("/admin-products.jsp")
               .forward(request, response);
    }
}