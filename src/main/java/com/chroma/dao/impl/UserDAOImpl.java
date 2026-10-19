package com.chroma.dao.impl;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.chroma.dao.UserDAO;
import com.chroma.model.User;
import com.chroma.util.DBConnection;

import org.mindrot.jbcrypt.BCrypt;

public class UserDAOImpl implements UserDAO {

	@Override
	public boolean registerUser(User user) {

	    String countSql = "SELECT COUNT(*) FROM users";

	    String insertSql = "INSERT INTO users "
	            + "(full_name, email, password, phone, role) "
	            + "VALUES (?, ?, ?, ?, ?)";

	    try (Connection con = DBConnection.getConnection()) {

	        // Check whether any user has already registered
	        String role;

	        try (PreparedStatement countPs =
	                     con.prepareStatement(countSql);
	             ResultSet rs = countPs.executeQuery()) {

	            rs.next();

	            if (rs.getInt(1) == 0) {
	                role = "ADMIN";
	            } else {
	                role = "CUSTOMER";
	            }
	        }

	        // Hash the password before storing it
	        String hashedPassword = BCrypt.hashpw(
	                user.getPassword(),
	                BCrypt.gensalt(12)
	        );

	        // Insert the new user
	        try (PreparedStatement ps = con.prepareStatement(insertSql)) {

	            ps.setString(1, user.getFullName());
	            ps.setString(2, user.getEmail());
	            ps.setString(3, hashedPassword);
	            ps.setString(4, user.getPhone());
	            ps.setString(5, role);

	            return ps.executeUpdate() > 0;
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	        return false;
	    }
	}

    @Override
    public User loginUser(String email, String password) {

        String sql = "SELECT * FROM users WHERE email = ?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                return null;
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        String hashedPassword =
                            rs.getString("password");

                        if (BCrypt.checkpw(password, hashedPassword)) {

                            User user = new User();

                            user.setUserId(rs.getInt("user_id"));
                            user.setFullName(rs.getString("full_name"));
                            user.setEmail(rs.getString("email"));
                            user.setPhone(rs.getString("phone"));
                            user.setRole(rs.getString("role"));

                            return user;
                        }
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        

        return null;
    }

    @Override
    public List<User> getAllUsers() {

        List<User> users = new ArrayList<>();

        String query = "SELECT user_id, full_name, email, phone, role, created_at "
                     + "FROM users ORDER BY user_id DESC";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                User user = new User();

                user.setUserId(rs.getInt("user_id"));
                user.setFullName(rs.getString("full_name"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setRole(rs.getString("role"));

                users.add(user);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return users;
    }
}
