package com.chroma.dao;

import java.util.List;
import com.chroma.model.User;

public interface UserDAO {

    boolean registerUser(User user);

    User loginUser(String email, String password);

    List<User> getAllUsers();
}