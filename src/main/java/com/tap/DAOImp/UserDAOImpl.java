package com.tap.DAOImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.*;

import com.tap.Dao.UserDAO;
import com.tap.Model.User;
import com.tap.connection.DBConnection;

public class UserDAOImpl implements UserDAO {

	private static final String GET_USER_QUERY = "select * from `User` where `userId`=? ";
	private static final String GET_ALL_USERS_QUERY = "select * from `user`";
	private static final String INSERT_USER = "insert into `user` (`username`,`password`,`email`,`phone`,`address`,`createddate`,`lastLoginDate`)"
			+ "values(?,?,?,?,?,?,?)";
	private static final String DELETE_USER = "delete from `user` where userId=?";
	private static final String UPDATE_USER = "update `user` set `username`=?,`password`=?,`email`=?,`phone`=?,`address`=?,`role`=? where `userId`=?";
	private static final String LOGIN_USER = "SELECT `password` FROM `user` WHERE `email`=?";
	private static final String GET_USER_BY_EMAIL = "SELECT * FROM `user` WHERE `email`=?";

	
	
	@Override
	public User getUserByEmail(String email) {

	    User user = null;

	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement preparedStatement = conn.prepareStatement(GET_USER_BY_EMAIL);) {

	        preparedStatement.setString(1, email);

	        try (ResultSet res = preparedStatement.executeQuery()) {

	            if (res.next()) {
	                user = new User(
	                        res.getInt("userId"),
	                        res.getString("username"),
	                        res.getString("password"),
	                        res.getString("email"),
	                        res.getString("phone"),
	                        res.getString("address"),
	                        res.getString("role"),
	                        res.getTimestamp("createdDate"),
	                        res.getTimestamp("lastLoginDate")
	                );
	            }
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return user;
	}

	
	
	public String userLogin(String email)
	{
		try(Connection conn = DBConnection.getConnection();
				PreparedStatement preparedStatement = conn.prepareStatement(LOGIN_USER);)
		{
			preparedStatement.setString(1, email);

			try(ResultSet res = preparedStatement.executeQuery())
			{
				if(res.next())
				{
			        String pswd=res.getString("password");
			        return pswd;
				}
			  
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return null;
	}
	
	
	
	
	
	
	@Override
	public User getUser(int id) {

		User user = null;
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement preparedStatement = conn.prepareStatement(GET_USER_QUERY);) {

			preparedStatement.setInt(1, id);

			ResultSet res = preparedStatement.executeQuery();

			while (res.next()) {
				user = new User(res.getInt("userId"), res.getString("username"), res.getString("password"),
						res.getString("email"), res.getString("phone"), res.getString("address"), res.getString("role"),
						res.getTimestamp("createdDate"), res.getTimestamp("lastLoginDate"));
			}

		} catch (SQLException e) {

			e.printStackTrace();
		}
		return user;
	}

	@Override
	public List<User> getAllUser() {

		User user = null;

		List<User> list = new ArrayList<User>();

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement preparedStatement = conn.prepareStatement(GET_ALL_USERS_QUERY);) {

			ResultSet res = preparedStatement.executeQuery();

			while (res.next()) {
				user = new User(res.getInt("userId"), res.getString("username"), res.getString("password"),
						res.getString("email"), res.getString("phone"), res.getString("address"), res.getString("role"),
						res.getTimestamp("createdDate"), res.getTimestamp("lastLoginDate"));

				list.add(user);
			}

		} catch (SQLException e) {

			e.printStackTrace();
		}

		return list;
	}

	@Override
	public int insertUser(User user) {
         int res=0;
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement preparedStatement = conn.prepareStatement(INSERT_USER);) {

			
			preparedStatement.setString(1, user.getUsername());
			preparedStatement.setString(2, user.getPassword());
			preparedStatement.setString(3, user.getEmail());
			preparedStatement.setString(4, user.getPhone());
			preparedStatement.setString(5, user.getAddress());
			preparedStatement.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			preparedStatement.setTimestamp(7, new Timestamp(System.currentTimeMillis()));

			res = preparedStatement.executeUpdate();

		} catch (SQLException e) {   

			e.printStackTrace();
		}
		
		return res;

	}

	@Override
	public void updateUser(User user) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement preparedStatement = conn.prepareStatement(UPDATE_USER);) {

			preparedStatement.setString(1, user.getUsername());
			preparedStatement.setString(2, user.getPassword());
			preparedStatement.setString(3, user.getEmail());
			preparedStatement.setString(4, user.getPhone());
			preparedStatement.setString(5, user.getAddress());
			preparedStatement.setString(6, user.getRole());
			preparedStatement.setInt(7, user.getUserId());

			preparedStatement.executeUpdate();

		} catch (SQLException e) {

			e.printStackTrace();
		}

	}

	@Override
	public void deleteUser(int id) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(DELETE_USER)) {

			ps.setInt(1, id);

			int rowsDeleted = ps.executeUpdate();
			if (rowsDeleted > 0) {
				System.out.println("User and all related records deleted successfully for userId: " + id);
			} else {
				System.out.println("No user found with userId: " + id);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	

}
