package com.chroma.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.chroma.dao.OrderDAO;
import com.chroma.dao.impl.OrderDAOImpl;
import com.chroma.model.Order;
import com.chroma.model.User;

@WebServlet("/order-confirmation")
public class OrderConfirmationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderDAO orderDAO = new OrderDAOImpl();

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

        Object orderIdObject =
            session.getAttribute("lastPlacedOrderId");

        if (orderIdObject == null) {
            response.sendRedirect(
                request.getContextPath() + "/account"
            );
            return;
        }

        int orderId = (Integer) orderIdObject;

        Order order = orderDAO.getOrderById(orderId);

        if (order == null || order.getUserId() != user.getUserId()) {

            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "Order not found."
            );
            return;
        }

        request.setAttribute("order", order);

        request.getRequestDispatcher("/order-confirmation.jsp")
               .forward(request, response);
    }
}