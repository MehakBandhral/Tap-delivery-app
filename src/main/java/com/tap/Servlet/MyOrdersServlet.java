package com.tap.Servlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/myOrders")
public class MyOrdersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        HttpSession session =
                request.getSession(false);


        if (session == null) {

            response.sendRedirect(
                    "login.jsp"
            );

            return;

        }


        Integer userId =
                (Integer) session.getAttribute(
                        "userId"
                );


        if (userId == null) {

            response.sendRedirect(
                    "login.jsp"
            );

            return;

        }


        OrderDAO orderDAO =
                new OrderDAOImpl();


        List<Order> orders =
                orderDAO.getOrdersByUserId(
                        userId
                );


        request.setAttribute(
                "orders",
                orders
        );


        request.getRequestDispatcher(
                "my-orders.jsp"
        ).forward(
                request,
                response
        );

    }

}