package com.chroma.servlet;

import java.io.IOException;
import java.util.List;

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

@WebServlet("/admin/orders")
public class AdminOrdersServlet extends HttpServlet {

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

        try {

            List<Order> orders =
                    orderDAO.getAllOrders();

            request.setAttribute("orders", orders);

            request.getRequestDispatcher(
                "/admin-orders.jsp"
            ).forward(request, response);

        } catch (RuntimeException e) {

            getServletContext().log(
                "Unable to load admin orders.", e
            );

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Unable to load orders."
            );
        }
    }
}