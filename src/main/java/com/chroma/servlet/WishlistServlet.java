package com.chroma.servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.chroma.dao.WishlistDAO;
import com.chroma.dao.impl.WishlistDAOImpl;
import com.chroma.model.User;
import com.chroma.model.Wishlist;

@WebServlet("/wishlist")
public class WishlistServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private WishlistDAO wishlistDAO;

    @Override
    public void init() {
        wishlistDAO = new WishlistDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        List<Wishlist> wishlist =
                wishlistDAO.getWishlistByUserId(user.getUserId());

        request.setAttribute("wishlist", wishlist);

        request.getRequestDispatcher("/wishlist.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        String action = request.getParameter("action");
        String productIdValue = request.getParameter("productId");

        if (action == null || productIdValue == null) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Missing wishlist action or product ID."
            );
            return;
        }

        int productId;

        try {
            productId = Integer.parseInt(productIdValue);

            if (productId <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid product ID."
            );
            return;
        }

        boolean success;

        if ("add".equals(action)) {

            success = wishlistDAO.addToWishlist(
                user.getUserId(), productId
            );

            if (!success) {
                session.setAttribute(
                    "wishlistMessage",
                    "This product may already be in your wishlist, or it could not be saved."
                );
            } else {
                session.setAttribute(
                    "wishlistMessage",
                    "Product added to your wishlist!"
                );
            }

        } else if ("remove".equals(action)) {

            success = wishlistDAO.removeFromWishlist(
                user.getUserId(), productId
            );

            session.setAttribute(
                "wishlistMessage",
                success
                    ? "Product removed from your wishlist."
                    : "Could not remove the product."
            );

        } else {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid wishlist action."
            );
            return;
        }

        response.sendRedirect(
            request.getContextPath() + "/wishlist"
        );
    }
}
