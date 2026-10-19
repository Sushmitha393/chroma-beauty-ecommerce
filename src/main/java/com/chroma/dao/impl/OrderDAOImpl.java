package com.chroma.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.chroma.dao.OrderDAO;
import com.chroma.model.Order;
import com.chroma.model.OrderItem;
import com.chroma.util.DBConnection;

public class OrderDAOImpl implements OrderDAO {

    @Override
    public boolean placeOrder(Order order, List<OrderItem> orderItems) {

        String orderSQL =
            "INSERT INTO orders (user_id, full_name, email, phone, address, " +
            "city, state, pincode, total_amount, payment_method, order_status) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        String itemSQL =
            "INSERT INTO order_items (order_id, product_id, product_name, " +
            "price, quantity, subtotal) VALUES (?, ?, ?, ?, ?, ?)";

        String productCheckSQL =
            "SELECT product_name, price, stock_quantity " +
            "FROM products WHERE product_id = ? FOR UPDATE";

        Connection con = null;

        try {
            con = DBConnection.getConnection();

            if (con == null) {
                throw new Exception("Database connection failed.");
            }

            con.setAutoCommit(false);

            double verifiedTotal = 0.0;
            int generatedOrderId;

            /*
             * STEP 1: Validate products, retrieve current prices,
             * check stock, and calculate the verified total.
             */
            try (PreparedStatement productPS =
                     con.prepareStatement(productCheckSQL)) {

                for (OrderItem item : orderItems) {

                    productPS.setInt(1, item.getProductId());

                    try (ResultSet rs = productPS.executeQuery()) {

                        if (!rs.next()) {
                            throw new Exception(
                                "Product not found: " + item.getProductId()
                            );
                        }

                        String currentProductName =
                            rs.getString("product_name");

                        double currentPrice =
                            rs.getDouble("price");

                        int availableStock =
                            rs.getInt("stock_quantity");

                        if (item.getQuantity() <= 0 ||
                            item.getQuantity() > availableStock) {

                            throw new Exception(
                                "Insufficient stock for " +
                                currentProductName
                            );
                        }

                        // Use the current product details from MySQL.
                        item.setProductName(currentProductName);
                        item.setPrice(currentPrice);

                        double subtotal =
                            currentPrice * item.getQuantity();

                        item.setSubtotal(subtotal);

                        // Add the verified subtotal to the order total.
                        verifiedTotal += subtotal;
                    }
                }
            }

            /*
             * STEP 2: Store the verified total in the Order object.
             */
            order.setTotalAmount(verifiedTotal);

            /*
             * STEP 3: Insert the order and retrieve its generated ID.
             */
            try (PreparedStatement ps = con.prepareStatement(
                    orderSQL, Statement.RETURN_GENERATED_KEYS)) {

                ps.setInt(1, order.getUserId());
                ps.setString(2, order.getFullName());
                ps.setString(3, order.getEmail());
                ps.setString(4, order.getPhone());
                ps.setString(5, order.getAddress());
                ps.setString(6, order.getCity());
                ps.setString(7, order.getState());
                ps.setString(8, order.getPincode());
                ps.setDouble(9, verifiedTotal);
                ps.setString(10, order.getPaymentMethod());
                ps.setString(11, "PLACED");

                ps.executeUpdate();

                try (ResultSet rs = ps.getGeneratedKeys()) {

                    if (!rs.next()) {
                        throw new Exception(
                            "Order ID was not generated."
                        );
                    }

                    generatedOrderId = rs.getInt(1);
                }
            }

            /*
             * STEP 4: Insert the order items using the generated order ID.
             */
            try (PreparedStatement itemPS =
                     con.prepareStatement(itemSQL)) {

                for (OrderItem item : orderItems) {

                    itemPS.setInt(1, generatedOrderId);
                    itemPS.setInt(2, item.getProductId());
                    itemPS.setString(3, item.getProductName());
                    itemPS.setDouble(4, item.getPrice());
                    itemPS.setInt(5, item.getQuantity());
                    itemPS.setDouble(6, item.getSubtotal());

                    itemPS.executeUpdate();
                }
            }

            /*
             * STEP 5: Reduce stock for the ordered products.
             */
            try (PreparedStatement stockPS = con.prepareStatement(
                    "UPDATE products " +
                    "SET stock_quantity = stock_quantity - ? " +
                    "WHERE product_id = ? AND stock_quantity >= ?")) {

                for (OrderItem item : orderItems) {

                    stockPS.setInt(1, item.getQuantity());
                    stockPS.setInt(2, item.getProductId());
                    stockPS.setInt(3, item.getQuantity());

                    stockPS.addBatch();
                }

                int[] updateResults = stockPS.executeBatch();

                for (int result : updateResults) {

                    if (result == 0) {
                        throw new Exception(
                            "Stock update failed. Please try again."
                        );
                    }
                }
            }

            /*
             * STEP 6: Commit the transaction.
             */
            con.commit();

            order.setOrderId(generatedOrderId);

            return true;

        } catch (Exception e) {

            if (con != null) {
                try {
                    con.rollback();
                } catch (Exception rollbackError) {
                    rollbackError.printStackTrace();
                }
            }

            e.printStackTrace();

            return false;

        } finally {

            if (con != null) {
                try {
                    con.setAutoCommit(true);
                    con.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
    }

    @Override
    public List<Order> getOrdersByUserId(int userId) {

        List<Order> orders = new ArrayList<>();

        String sql =
            "SELECT * FROM orders " +
            "WHERE user_id = ? ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Order order = mapOrder(rs);
                    orders.add(order);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }

    @Override
    public Order getOrderById(int orderId) {

        String sql =
            "SELECT * FROM orders WHERE order_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, orderId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return mapOrder(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    private Order mapOrder(ResultSet rs) throws Exception {

        Order order = new Order();

        order.setOrderId(rs.getInt("order_id"));
        order.setUserId(rs.getInt("user_id"));
        order.setFullName(rs.getString("full_name"));
        order.setEmail(rs.getString("email"));
        order.setPhone(rs.getString("phone"));
        order.setAddress(rs.getString("address"));
        order.setCity(rs.getString("city"));
        order.setState(rs.getString("state"));
        order.setPincode(rs.getString("pincode"));
        order.setTotalAmount(rs.getDouble("total_amount"));
        order.setPaymentMethod(rs.getString("payment_method"));
        order.setOrderStatus(rs.getString("order_status"));

        Timestamp timestamp = rs.getTimestamp("order_date");
        order.setOrderDate(timestamp);

        return order;
    }
}