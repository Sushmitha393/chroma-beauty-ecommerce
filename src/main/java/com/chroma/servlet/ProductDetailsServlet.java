package com.chroma.servlet;

import java.io.IOException;

import com.chroma.dao.ProductDAO;
import com.chroma.dao.impl.ProductDAOImpl;
import com.chroma.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/product-details")
public class ProductDetailsServlet extends HttpServlet {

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

        String id = request.getParameter("id");

        // Check whether the product ID is valid.
        if (id == null || !id.matches("\\d+")) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid product ID"
            );
            return;
        }

        int productId = Integer.parseInt(id);

        // Retrieve the selected product through the DAO.
        Product product = productDAO.getProductById(productId);

        // Handle products that do not exist.
        if (product == null) {
            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "Product not found"
            );
            return;
        }

        // Send the selected product to the JSP.
        request.setAttribute("product", product);

        request.getRequestDispatcher("/product-details.jsp")
               .forward(request, response);
    }
}