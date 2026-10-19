package com.chroma.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;


import com.chroma.dao.AdminOrderDAO;
import com.chroma.model.Order;
import com.chroma.model.OrderItem;
import com.chroma.util.DBConnection;

public class AdminOrderDAOImpl implements AdminOrderDAO {

    private static final List<String> ALLOWED_STATUSES =
            Arrays.asList(
                "PLACED",
                "CONFIRMED",
                "SHIPPED",
                "DELIVERED",
                "CANCELLED"
            );

    @Override
    public List<Order> getAllOrders() {

        List<Order> orders = new ArrayList<>();

        String sql =
            "SELECT order_id, user_id, full_name, email, phone, " +
            "address, city, state, pincode, total_amount, " +
            "payment_method, order_status, order_date " +
            "FROM orders " +
            "ORDER BY order_date DESC, order_id DESC";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                Order order = mapOrder(rs);

                orders.add(order);
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to retrieve orders.", e
            );
        }

        return orders;
    }

    @Override
    public Order getOrderDetails(int orderId) {

        String orderSql =
            "SELECT order_id, user_id, full_name, email, phone, " +
            "address, city, state, pincode, total_amount, " +
            "payment_method, order_status, order_date " +
            "FROM orders WHERE order_id = ?";

        String itemSql =
            "SELECT order_item_id, order_id, product_id, " +
            "product_name, price, quantity, subtotal " +
            "FROM order_items " +
            "WHERE order_id = ? " +
            "ORDER BY order_item_id";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement orderPs =
                con.prepareStatement(orderSql)
        ) {

            orderPs.setInt(1, orderId);

            try (ResultSet rs = orderPs.executeQuery()) {

                if (!rs.next()) {
                    return null;
                }

                Order order = mapOrder(rs);

                List<OrderItem> items = new ArrayList<>();

                try (
                    PreparedStatement itemPs =
                        con.prepareStatement(itemSql)
                ) {

                    itemPs.setInt(1, orderId);

                    try (ResultSet itemRs =
                            itemPs.executeQuery()) {

                        while (itemRs.next()) {

                            OrderItem item = new OrderItem();

                            item.setOrderItemId(
                                itemRs.getInt("order_item_id")
                            );

                            item.setOrderId(
                                itemRs.getInt("order_id")
                            );

                            item.setProductId(
                                itemRs.getInt("product_id")
                            );

                            item.setProductName(
                                itemRs.getString("product_name")
                            );

                            item.setPrice(
                                itemRs.getDouble("price")
                            );

                            item.setQuantity(
                                itemRs.getInt("quantity")
                            );

                            item.setSubtotal(
                                itemRs.getDouble("subtotal")
                            );

                            items.add(item);
                        }
                    }
                }

                order.setOrderItems(items);

                return order;
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to retrieve order details.", e
            );
        }
    }

    @Override
    public boolean updateOrderStatus(
            int orderId, String status) {

        if (status == null) {
            return false;
        }

        String normalizedStatus =
                status.trim().toUpperCase();

        if (!ALLOWED_STATUSES.contains(normalizedStatus)) {
            return false;
        }

        String sql =
            "UPDATE orders SET order_status = ? " +
            "WHERE order_id = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, normalizedStatus);
            ps.setInt(2, orderId);

            return ps.executeUpdate() == 1;

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to update order status.", e
            );
        }
    }

    private Order mapOrder(ResultSet rs)
            throws SQLException {

        Order order = new Order();

        order.setOrderId(rs.getInt("order_id"));
        order.setUserId(rs.getInt("user_id"));

        order.setFullName(
            rs.getString("full_name")
        );

        order.setEmail(
            rs.getString("email")
        );

        order.setPhone(
            rs.getString("phone")
        );

        order.setAddress(
            rs.getString("address")
        );

        order.setCity(
            rs.getString("city")
        );

        order.setState(
            rs.getString("state")
        );

        order.setPincode(
            rs.getString("pincode")
        );

        order.setTotalAmount(
            rs.getDouble("total_amount")
        );

        order.setPaymentMethod(
            rs.getString("payment_method")
        );

        order.setOrderStatus(
            rs.getString("order_status")
        );

        order.setOrderDate(
            rs.getTimestamp("order_date")
        );

        return order;
    }
}