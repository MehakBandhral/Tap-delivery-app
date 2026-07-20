package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.tap.DAO.UserDAO;
import com.tap.model.User;
import com.tap.util.DBConnection;

public class UserDAOImpl implements UserDAO {
	
	
	@Override
	public void updateUser(User user) {

	    String sql = "UPDATE user SET userName=?, email=?, phone=?, address=? WHERE userId=?";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, user.getName());
	        ps.setString(2, user.getEmail());
	        ps.setString(3, user.getPhone());
	        ps.setString(4, user.getAddress());
	        ps.setInt(5, user.getUserId());

	        int rows = ps.executeUpdate();

	        if (rows > 0) {
	            System.out.println("User Profile Updated Successfully.");
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

    @Override
    public void addUser(User user) {

        String sql = "INSERT INTO user(userName, email, password, phone, address, role) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getPhone());
            ps.setString(5, user.getAddress());
            ps.setString(6, user.getRole());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                System.out.println("User Registered Successfully.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public User validateUser(String email, String password) {

        User user = null;

        String sql = "SELECT * FROM user WHERE email=? AND password=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                user = new User();

                user.setUserId(rs.getInt("userId"));
                user.setName(rs.getString("userName"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setPhone(rs.getString("phone"));
                user.setAddress(rs.getString("address"));
                user.setRole(rs.getString("role"));
            }

            rs.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }
}