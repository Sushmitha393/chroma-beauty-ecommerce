package com.chroma.servlet;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;

import com.chroma.dao.AdminOrderDAO;
import com.chroma.dao.impl.AdminOrderDAOImpl;
import com.chroma.model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/update-order-status")
public class AdminUpdateOrderStatusServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AdminOrderDAO orderDAO =
            new AdminOrderDAOImpl();

    private static final List<String> ALLOWED_STATUSES =
            Arrays.asList(
                "PLACED",
                "CONFIRMED",
                "SHIPPED",
                "DELIVERED",
                "CANCELLED"
            );

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession session =
                request.getSession(false);

        User user = session == null
                ? null
                : (User) session.getAttribute("loggedInUser");

        if (user == null ||
                !"ADMIN".equalsIgnoreCase(user.getRole())) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Admin access is required."
            );

            return;
        }

        int orderId;

        try {

            orderId = Integer.parseInt(
                request.getParameter("orderId")
            );

            if (orderId <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid order ID."
            );

            return;
        }

        String status =
                request.getParameter("orderStatus");

        if (status == null ||
                !ALLOWED_STATUSES.contains(
                    status.trim().toUpperCase()
                )) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid order status."
            );

            return;
        }

        try {

            boolean updated =
                    orderDAO.updateOrderStatus(
                        orderId, status
                    );

            if (!updated) {

                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Order not found or not updated."
                );

                return;
            }

            response.sendRedirect(
                request.getContextPath()
                + "/admin/order-details?id="
                + orderId
                + "&updated=1"
            );

        } catch (RuntimeException e) {

            getServletContext().log(
                "Unable to update order status.", e
            );

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Unable to update order status."
            );
        }
    }
}