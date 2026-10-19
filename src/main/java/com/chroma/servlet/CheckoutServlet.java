package com.chroma.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.chroma.dao.OrderDAO;
import com.chroma.dao.impl.OrderDAOImpl;
import com.chroma.model.CartItem;
import com.chroma.model.Order;
import com.chroma.model.OrderItem;
import com.chroma.model.User;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final OrderDAO orderDAO = new OrderDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login");
            return;
        }

        Object cartObject = session.getAttribute("cart");

        if (!(cartObject instanceof List<?>) ||
            ((List<?>) cartObject).isEmpty()) {

            response.sendRedirect(
                request.getContextPath() + "/cart");
            return;
        }

        List<CartItem> cart = getCart(session);

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(
                request.getContextPath() + "/cart");
            return;
        }

        double total = calculateTotal(cart);

        request.setAttribute("cart", cart);
        request.setAttribute("cartTotal", total);

        request.getRequestDispatcher("/checkout.jsp")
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
                request.getContextPath() + "/login");
            return;
        }

        Object cartObject = session.getAttribute("cart");

        if (!(cartObject instanceof List<?>) ||
            ((List<?>) cartObject).isEmpty()) {

            response.sendRedirect(
                request.getContextPath() + "/cart");
            return;
        }

        List<CartItem> cart = getCart(session);

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(
                request.getContextPath() + "/cart");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String pincode = request.getParameter("pincode");
        String paymentMethod = request.getParameter("paymentMethod");

        if (isBlank(fullName) || isBlank(email) ||
            isBlank(phone) || isBlank(address) ||
            isBlank(city) || isBlank(state) ||
            isBlank(pincode)) {

            request.setAttribute(
                "errorMessage",
                "Please fill in all delivery details.");

            request.setAttribute("cart", cart);
            request.setAttribute("cartTotal", calculateTotal(cart));

            request.getRequestDispatcher("/checkout.jsp")
                   .forward(request, response);
            return;
        }

        if (!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$") ||
            !phone.matches("[0-9]{10}") ||
            !pincode.matches("[0-9]{6}")) {

            request.setAttribute(
                "errorMessage",
                "Please enter a valid email, 10-digit phone number, " +
                "and 6-digit PIN code.");

            request.setAttribute("cart", cart);
            request.setAttribute("cartTotal", calculateTotal(cart));

            request.getRequestDispatcher("/checkout.jsp")
                   .forward(request, response);
            return;
        }

        // This checkout version supports Cash on Delivery only.
        if (!"COD".equals(paymentMethod)) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Unsupported payment method.");
            return;
        }

        Order order = new Order();

        order.setUserId(user.getUserId());
        order.setFullName(fullName.trim());
        order.setEmail(email.trim());
        order.setPhone(phone.trim());
        order.setAddress(address.trim());
        order.setCity(city.trim());
        order.setState(state.trim());
        order.setPincode(pincode.trim());
        order.setPaymentMethod("COD");

        List<OrderItem> orderItems = new ArrayList<>();

        for (CartItem cartItem : cart) {

            OrderItem item = new OrderItem();

            item.setProductId(cartItem.getProductId());
            item.setProductName(cartItem.getProductName());
            item.setQuantity(cartItem.getQuantity());

            orderItems.add(item);
        }

        boolean placed = orderDAO.placeOrder(order, orderItems);

        if (placed) {

            session.removeAttribute("cart");

            session.setAttribute(
                "lastPlacedOrderId",
                order.getOrderId());

            response.sendRedirect(
                request.getContextPath() + "/order-confirmation");

        } else {

            request.setAttribute(
                "errorMessage",
                "We couldn't place your order. Please check product " +
                "availability and try again.");

            request.setAttribute("cart", cart);
            request.setAttribute("cartTotal", calculateTotal(cart));

            request.getRequestDispatcher("/checkout.jsp")
                   .forward(request, response);
        }
    }

    private List<CartItem> getCart(HttpSession session) {

        Object cartObject = session.getAttribute("cart");

        if (!(cartObject instanceof List<?>)) {
            return null;
        }

        List<?> rawCart = (List<?>) cartObject;
        List<CartItem> cart = new ArrayList<>();

        for (Object item : rawCart) {

            if (!(item instanceof CartItem)) {
                return null;
            }

            cart.add((CartItem) item);
        }

        return cart;
    }

    private double calculateTotal(List<CartItem> cart) {

        double total = 0;

        for (CartItem item : cart) {
            total += item.getPrice() * item.getQuantity();
        }

        return total;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}