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

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {

        userDAO = new UserDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the user is logged in
        if (session == null || session.getAttribute("userId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );

            return;
        }

        // Get user ID from session
        int userId =
            (Integer) session.getAttribute("userId");

        // Get updated values from the form
        String userName =
            request.getParameter("userName");

        String email =
            request.getParameter("email");

        String phone =
            request.getParameter("phone");

        String address =
            request.getParameter("address");

        // Create User object
        User user = new User();

        user.setUserId(userId);
        user.setName(userName);
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);

        // Update database
        userDAO.updateUser(user);

        // Update session values
        session.setAttribute("userName", userName);
        session.setAttribute("userEmail", email);
        session.setAttribute("userPhone", phone);
        session.setAttribute("userAddress", address);

        // Go back to profile page
        response.sendRedirect(
            request.getContextPath() + "/profile"
        );
    }
}