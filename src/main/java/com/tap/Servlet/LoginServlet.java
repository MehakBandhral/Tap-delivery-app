package com.tap.Servlet;

import java.io.IOException;

import com.tap.DAO.UserDAO;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Read form data
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validation
        if (email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            response.sendRedirect("login.jsp?error=empty");
            return;
        }

        // Validate User
        UserDAO userDAO = new UserDAOImpl();
        User user = userDAO.validateUser(email, password);

        if (user != null) {

            // IMPORTANT:
            // Do NOT invalidate the session.
            // Keep the existing session so the cart remains.
            HttpSession session = request.getSession();

            session.setAttribute("userId", user.getUserId());
            session.setAttribute("userName", user.getName());
            session.setAttribute("userEmail", user.getEmail());
            session.setAttribute("userPhone", user.getPhone());
            session.setAttribute("userAddress", user.getAddress());
            session.setAttribute("userRole", user.getRole());

            // Redirect back to checkout if user came from Place Order
            String redirectPage = (String) session.getAttribute("redirectAfterLogin");

            if (redirectPage != null) {

                session.removeAttribute("redirectAfterLogin");
                response.sendRedirect(redirectPage);

            } else {

                response.sendRedirect("restaurants");

            }

        } else {

            response.sendRedirect("login.jsp?error=invalid");

        }
    }
}