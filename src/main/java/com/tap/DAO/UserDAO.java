package com.tap.DAO;

import com.tap.model.User;

public interface UserDAO {

    User validateUser(String email, String password);

    void addUser(User user);

    void updateUser(User user);
}