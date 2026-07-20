package com.tap.Servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.tap.DAO.RestaurantDAO;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		RestaurantDAO restaurantDAO = new RestaurantDAOImpl();

		List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();

		request.setAttribute("restaurants", restaurants);

		request.getRequestDispatcher("restaurant.jsp")
		.forward(request, response);
	}
}


