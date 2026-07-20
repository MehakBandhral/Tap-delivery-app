package com.tap.DAOImpl;

import java.sql.*;
import java.util.*;

import com.tap.DAO.OrderDAO;
import com.tap.DAO.OrderItemDAO;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.util.DBConnection;

public class OrderDAOImpl implements OrderDAO {


@Override
public int saveOrder(Order order) {

    int orderId = 0;

    try {

        Connection con = DBConnection.getConnection();

        String sql =
                "INSERT INTO orders " +
                "(user_id, restaurant_id, total_amount, status, order_date, " +
                "delivery_name, delivery_phone, delivery_address) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        PreparedStatement ps =
                con.prepareStatement(
                        sql,
                        Statement.RETURN_GENERATED_KEYS
                );

        ps.setInt(1, order.getUserId());
        ps.setInt(2, order.getRestaurantId());
        ps.setDouble(3, order.getTotalAmount());
        ps.setString(4, order.getStatus());
        ps.setString(5, order.getOrderDate());
        ps.setString(6, order.getDeliveryName());
        ps.setString(7, order.getDeliveryPhone());
        ps.setString(8, order.getDeliveryAddress());

        ps.executeUpdate();

        ResultSet rs = ps.getGeneratedKeys();

        if (rs.next()) {
            orderId = rs.getInt(1);
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    return orderId;
}

@Override
public List<Order> getOrdersByUserId(int userId) {

    List<Order> orders = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql =
                "SELECT * FROM orders " +
                "WHERE user_id = ? " +
                "ORDER BY order_id DESC";

        PreparedStatement ps =
                con.prepareStatement(sql);

        ps.setInt(1, userId);

        ResultSet rs =
                ps.executeQuery();

        while (rs.next()) {

            Order order = new Order();

            order.setOrderId(
                    rs.getInt("order_id")
            );

            order.setUserId(
                    rs.getInt("user_id")
            );

            order.setRestaurantId(
                    rs.getInt("restaurant_id")
            );

            order.setTotalAmount(
                    rs.getDouble("total_amount")
            );

            order.setStatus(
                    rs.getString("status")
            );

            order.setOrderDate(
                    rs.getString("order_date")
            );

            order.setDeliveryName(
                    rs.getString("delivery_name")
            );

            order.setDeliveryPhone(
                    rs.getString("delivery_phone")
            );

            order.setDeliveryAddress(
                    rs.getString("delivery_address")
            );

            OrderItemDAO orderItemDAO =
                    new OrderItemDAOImpl();

            List<OrderItem> items =
                    orderItemDAO.getItemsByOrderId(
                            order.getOrderId()
                    );

            order.setItems(items);

            orders.add(order);
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    return orders;
}


}
