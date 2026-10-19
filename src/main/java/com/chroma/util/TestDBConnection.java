package com.chroma.util;

import java.sql.Connection;
import java.sql.SQLException;

public class TestDBConnection {

	public static void main(String[] args) {

		Connection con = DBConnection.getConnection();

		if (con != null) {
			System.out.println("CHROMA database connection successful!");
			try {
				con.close();
				System.out.println("Database connection closed.");
			} catch (SQLException e) {
				e.printStackTrace();
			}
		} else {
			System.out.println("Database connection failed!");
		}
	}
}