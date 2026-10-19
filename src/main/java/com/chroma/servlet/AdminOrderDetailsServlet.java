package com.chroma.servlet;

import java.io.IOException;

import com.chroma.dao.AdminOrderDAO;
import com.chroma.dao.impl.AdminOrderDAOImpl;
import com.chroma.model.Order;
import com.chroma.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/order-details")
public class AdminOrderDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AdminOrderDAO orderDAO =
            new AdminOrderDAOImpl();

    private boolean requireAdmin(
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

            return false;
        }

        return true;
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!requireAdmin(request, response)) {
            return;
        }

        int orderId;

        try {

            orderId = Integer.parseInt(
                request.getParameter("id")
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

        try {

            Order order =
                    orderDAO.getOrderDetails(orderId);

            if (order == null) {

                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Order not found."
                );

                return;
            }

            request.setAttribute("order", order);

            request.getRequestDispatcher(
                "/admin-order-details.jsp"
            ).forward(request, response);

        } catch (RuntimeException e) {

            getServletContext().log(
                "Unable to load order details.", e
            );

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Unable to load order details."
            );
        }
    }
}