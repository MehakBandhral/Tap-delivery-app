package com.tap.Servlet;

import java.io.IOException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.tap.model.Cart;
import com.tap.model.CartItem;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws IOException {

        HttpSession session = request.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
        }

        String menuIdStr = request.getParameter("menuId");
        String restaurantIdStr = request.getParameter("restaurantId");
        String itemName = request.getParameter("itemName");
        String priceStr = request.getParameter("price");
        String imagePath = request.getParameter("imagePath");

        // safety check (IMPORTANT)
        if (menuIdStr == null || restaurantIdStr == null || priceStr == null) {
            response.sendRedirect("restaurants");
            return;
        }

        int menuId = Integer.parseInt(menuIdStr);
        int restaurantId = Integer.parseInt(restaurantIdStr);
        double price = Double.parseDouble(priceStr);

        CartItem item = new CartItem(
                menuId,
                restaurantId,
                itemName,
                1,
                price,
                imagePath
        );

        cart.addItem(item);

        session.setAttribute("cart", cart);

        response.sendRedirect("cart.jsp");
    }


    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws IOException {

        HttpSession session = request.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        String action = request.getParameter("action");
        String menuIdStr = request.getParameter("menuId");

        // ✅ CASE 1: NAVBAR CLICK (/cart)
        if (action == null && menuIdStr == null) {
            response.sendRedirect("cart.jsp");
            return;
        }

        // safety check for item actions
        if (cart != null && menuIdStr != null) {

            int menuId = Integer.parseInt(menuIdStr);

            if ("increase".equals(action)) {
                cart.incrementItem(menuId);

            } else if ("decrease".equals(action)) {
                cart.decrementItem(menuId);

            } else if ("remove".equals(action)) {
                cart.removeItem(menuId);
            }

            session.setAttribute("cart", cart);
        }

        response.sendRedirect("cart.jsp");
    }
}