package com.tap.DAO;

import java.util.List;
import com.tap.model.OrderItem;

public interface OrderItemDAO {

    void saveOrderItems(List<OrderItem> items);

    List<OrderItem> getItemsByOrderId(int orderId);
}