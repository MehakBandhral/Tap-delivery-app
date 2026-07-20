package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderItemDAO;
import com.tap.model.OrderItem;
import com.tap.util.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

    // ============================
    // SAVE ORDER ITEMS
    // ============================

    @Override
    public void saveOrderItems(List<OrderItem> items) {

        if (items == null || items.isEmpty()) {
            return;
        }

        String sql =
                "INSERT INTO order_items " +
                "(order_id, menu_id, item_name, quantity, price, total_price) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)
        ) {

            for (OrderItem item : items) {

                ps.setInt(
                        1,
                        item.getOrderId()
                );

                ps.setInt(
                        2,
                        item.getMenuId()
                );

                ps.setString(
                        3,
                        item.getItemName()
                );

                ps.setInt(
                        4,
                        item.getQuantity()
                );

                ps.setDouble(
                        5,
                        item.getPrice()
                );

                ps.setDouble(
                        6,
                        item.getPrice()
                                * item.getQuantity()
                );

                ps.addBatch();
            }

            ps.executeBatch();

        } catch (Exception e) {

            e.printStackTrace();

        }
    }


    // ============================
    // GET ITEMS BY ORDER ID
    // ============================

    @Override
    public List<OrderItem> getItemsByOrderId(int orderId) {

        List<OrderItem> items =
                new ArrayList<>();

        String sql =
                "SELECT * FROM order_items " +
                "WHERE order_id = ?";

        try (
                Connection con = DBConnection.getConnection();
                PreparedStatement ps =
                        con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    orderId
            );

            try (
                    ResultSet rs =
                            ps.executeQuery()
            ) {

                while (rs.next()) {

                    OrderItem item =
                            new OrderItem();


                    item.setOrderItemId(
                            rs.getInt(
                                    "order_item_id"
                            )
                    );


                    item.setOrderId(
                            rs.getInt(
                                    "order_id"
                            )
                    );


                    item.setMenuId(
                            rs.getInt(
                                    "menu_id"
                            )
                    );


                    item.setItemName(
                            rs.getString(
                                    "item_name"
                            )
                    );


                    item.setQuantity(
                            rs.getInt(
                                    "quantity"
                            )
                    );


                    item.setPrice(
                            rs.getDouble(
                                    "price"
                            )
                    );


                    items.add(item);

                }

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return items;

    }

}