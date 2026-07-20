package com.tap.DAO;

import java.util.List;
import com.tap.model.Order;

public interface OrderDAO {

    int saveOrder(Order order);

    List<Order> getOrdersByUserId(int userId);
}