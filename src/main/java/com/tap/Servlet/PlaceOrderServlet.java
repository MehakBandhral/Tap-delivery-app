package com.tap.Servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.DAO.OrderItemDAO;
import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {


private static final long serialVersionUID = 1L;

@Override
protected void doPost(HttpServletRequest request,
                       HttpServletResponse response)
        throws ServletException, IOException {

    doGet(request, response);
}

@Override
protected void doGet(HttpServletRequest request,
                      HttpServletResponse response)
        throws ServletException, IOException {

    HttpSession session = request.getSession();

    Integer userId = (Integer) session.getAttribute("userId");

    if (userId == null) {

        session.setAttribute("redirectAfterLogin", "checkout.jsp");

        response.sendRedirect("login.jsp");
        return;
    }

    Cart cart = (Cart) session.getAttribute("cart");

    if (cart == null || cart.getItems() == null || cart.getItems().isEmpty()) {
        response.sendRedirect("cart.jsp");
        return;
    }

    String deliveryName = request.getParameter("customerName");
    String deliveryPhone = request.getParameter("phone");
    String deliveryAddress = request.getParameter("address");

    double itemsTotal = cart.getTotalPrice();
    double platformFee = 10;
    double grandTotal = itemsTotal + platformFee;

    Order order = new Order();

    order.setUserId(userId);
    order.setRestaurantId(1);
    order.setTotalAmount(grandTotal);
    order.setStatus("PLACED");
    order.setOrderDate(LocalDate.now().toString());

    order.setDeliveryName(deliveryName);
    order.setDeliveryPhone(deliveryPhone);
    order.setDeliveryAddress(deliveryAddress);

    List<OrderItem> orderItems = new ArrayList<>();

    for (CartItem cItem : cart.getItems()) {

        if (cItem == null)
            continue;

        OrderItem oItem = new OrderItem();
        oItem.setMenuId(cItem.getMenuId());
        oItem.setItemName(cItem.getItemName());
        oItem.setQuantity(cItem.getQuantity());
        oItem.setPrice(cItem.getPrice());

        orderItems.add(oItem);
    }

    order.setItems(orderItems);

    OrderDAO orderDAO = new OrderDAOImpl();
    int orderId = orderDAO.saveOrder(order);

    order.setOrderId(orderId);

    OrderItemDAO orderItemDAO = new OrderItemDAOImpl();

    for (OrderItem item : order.getItems()) {
        item.setOrderId(orderId);
    }

    orderItemDAO.saveOrderItems(order.getItems());

    cart.clearCart();
    session.setAttribute("cart", cart);

    request.setAttribute("order", order);
    request.getRequestDispatcher("order-success.jsp").forward(request, response);
}


}