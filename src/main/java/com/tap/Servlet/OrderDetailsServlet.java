package com.tap.Servlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.DAO.OrderItemDAO;
import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.model.Order;
import com.tap.model.OrderItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/orderDetails")
public class OrderDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));

        // 1. Get Order (you can also fetch full order if needed)
        OrderDAO orderDAO = new OrderDAOImpl();
        List<Order> orders = orderDAO.getOrdersByUserId(1); // fallback

        Order selectedOrder = null;

        for (Order o : orders) {
            if (o.getOrderId() == orderId) {
                selectedOrder = o;
                break;
            }
        }

        // 2. Get Order Items
        OrderItemDAO itemDAO = new OrderItemDAOImpl();
        List<OrderItem> items = itemDAO.getItemsByOrderId(orderId);

        // 3. Attach data
        request.setAttribute("order", selectedOrder);
        request.setAttribute("items", items);

        request.getRequestDispatcher("order-details.jsp")
               .forward(request, response);
    }
}