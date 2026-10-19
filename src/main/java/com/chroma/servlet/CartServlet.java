package com.chroma.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.chroma.dao.ProductDAO;
import com.chroma.dao.impl.ProductDAOImpl;
import com.chroma.model.CartItem;
import com.chroma.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
    	String action = request.getParameter("action");

    	if ("remove".equals(action)) {

    	    String productIdValue = request.getParameter("productId");

    	    try {
    	        int productId = Integer.parseInt(productIdValue);

    	        HttpSession session = request.getSession(false);

    	        if (session != null) {
    	            @SuppressWarnings("unchecked")
    	            List<CartItem> cart =
    	                (List<CartItem>) session.getAttribute("cart");

    	            if (cart != null) {
    	                cart.removeIf(item ->
    	                    item.getProductId() == productId
    	                );
    	            }
    	        }

    	        response.sendRedirect(request.getContextPath() + "/cart");
    	        return;

    	    } catch (NumberFormatException e) {
    	        response.sendError(
    	            HttpServletResponse.SC_BAD_REQUEST,
    	            "Invalid product ID"
    	        );
    	        return;
    	    }
    	    
    	}
    	if ("update".equals(action)) {

    	    try {
    	        int productId = Integer.parseInt(
    	            request.getParameter("productId")
    	        );

    	        int quantity = Integer.parseInt(
    	            request.getParameter("quantity")
    	        );

    	        HttpSession session = request.getSession(false);

    	        if (session == null) {
    	            response.sendRedirect(
    	                request.getContextPath() + "/cart"
    	            );
    	            return;
    	        }

    	        @SuppressWarnings("unchecked")
    	        List<CartItem> cart =
    	            (List<CartItem>) session.getAttribute("cart");

    	        if (cart != null) {

    	            CartItem selectedItem = null;

    	            for (CartItem item : cart) {
    	                if (item.getProductId() == productId) {
    	                    selectedItem = item;
    	                    break;
    	                }
    	            }

    	            if (selectedItem == null) {
    	                response.sendError(
    	                    HttpServletResponse.SC_NOT_FOUND,
    	                    "Cart item not found"
    	                );
    	                return;
    	            }

    	            if (quantity <= 0) {
    	                response.sendError(
    	                    HttpServletResponse.SC_BAD_REQUEST,
    	                    "Quantity must be greater than zero"
    	                );
    	                return;
    	            }

    	            Product product = productDAO.getProductById(productId);

    	            if (product == null ||
    	                quantity > product.getStockQuantity()) {

    	                response.sendError(
    	                    HttpServletResponse.SC_BAD_REQUEST,
    	                    "Requested quantity exceeds available stock"
    	                );
    	                return;
    	            }

    	            selectedItem.setQuantity(quantity);
    	        }

    	        response.sendRedirect(
    	            request.getContextPath() + "/cart"
    	        );
    	        return;

    	    } catch (NumberFormatException e) {

    	        response.sendError(
    	            HttpServletResponse.SC_BAD_REQUEST,
    	            "Invalid product ID or quantity"
    	        );
    	        return;
    	    }
    	}

        String productIdValue = request.getParameter("productId");
        String quantityValue = request.getParameter("quantity");

        try {
            int productId = Integer.parseInt(productIdValue);
            int quantity = Integer.parseInt(quantityValue);

            if (productId <= 0 || quantity <= 0) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid product ID or quantity"
                );
                return;
            }

            Product product = productDAO.getProductById(productId);

            if (product == null) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Product not found"
                );
                return;
            }

            if (quantity > product.getStockQuantity()) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Requested quantity exceeds available stock"
                );
                return;
            }

            HttpSession session = request.getSession();

            @SuppressWarnings("unchecked")
            List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

            if (cart == null) {
                cart = new ArrayList<>();
                session.setAttribute("cart", cart);
            }

            CartItem existingItem = null;

            for (CartItem item : cart) {
                if (item.getProductId() == productId) {
                    existingItem = item;
                    break;
                }
            }

            if (existingItem != null) {

                int newQuantity = existingItem.getQuantity() + quantity;

                if (newQuantity > product.getStockQuantity()) {
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Total cart quantity exceeds available stock"
                    );
                    return;
                }

                existingItem.setQuantity(newQuantity);

            } else {

                CartItem item = new CartItem();

                item.setProductId(product.getProductId());
                item.setProductName(product.getProductName());
                item.setImageUrl(product.getImageUrl());
                item.setPrice(product.getPrice());
                item.setQuantity(quantity);

                cart.add(item);
            }

            response.sendRedirect(
                request.getContextPath() + "/cart"
            );

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Product ID and quantity must be valid numbers"
            );
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        List<CartItem> cart =
            (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        double total = 0;

        for (CartItem item : cart) {
            total += item.getSubtotal();
        }

        request.setAttribute("cart", cart);
        request.setAttribute("cartTotal", total);

        request.getRequestDispatcher("/cart.jsp")
               .forward(request, response);
    }
    @Override
    protected void doDelete(HttpServletRequest request,
                            HttpServletResponse response)
            throws ServletException, IOException {

        String productIdValue = request.getParameter("productId");

        try {
            int productId = Integer.parseInt(productIdValue);

            HttpSession session = request.getSession(false);

            if (session != null) {

                @SuppressWarnings("unchecked")
                List<CartItem> cart =
                    (List<CartItem>) session.getAttribute("cart");

                if (cart != null) {
                    cart.removeIf(item ->
                        item.getProductId() == productId
                    );
                }
            }

            response.sendRedirect(request.getContextPath() + "/cart");

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid product ID"
            );
        }
    }
}