package com.chroma.dao;

import java.util.List;

import com.chroma.model.Order;
import com.chroma.model.OrderItem;

public interface OrderDAO {

    boolean placeOrder(Order order, List<OrderItem> orderItems);

    List<Order> getOrdersByUserId(int userId);

    Order getOrderById(int orderId);

}