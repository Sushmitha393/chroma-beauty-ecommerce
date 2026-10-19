package com.chroma.dao;

import java.util.List;
import com.chroma.model.Order;

public interface AdminOrderDAO {

    List<Order> getAllOrders();

    Order getOrderDetails(int orderId);

    boolean updateOrderStatus(int orderId, String status);
}