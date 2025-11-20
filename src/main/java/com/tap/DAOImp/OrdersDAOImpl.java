package com.tap.DAOImp;
import java.sql.Statement;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;


import com.tap.Dao.OrdersDAO;
import com.tap.Model.Orders;
import com.tap.connection.DBConnection;

public class OrdersDAOImpl implements OrdersDAO {

	private static final String GET_EACH_ORDER = "select * from `Orders` where `orderId`=?";
	private static final String GET_EACH_ORDER_BY_EACH_USER = "select * from `Orders` where `userId`=?";
	private static final String GET_EACH_RESTAURANT_ORDERS = "select * from `Orders` where `restaurantId`=?";
	private static final String GET_ALL_ORDERS = "select * from `Orders`";
	private static final String SET_ORDER = "insert into `orders` (`userId`,`restaurantId`,`orderdate`,`totalamount`,`status`,`paymentMode`) values"
			+ "(?,?,?,?,?,?)";
	private static final String UPDATE_ORDER = "update `Orders` set `userId`=?,`restaurantId`=?,`totalamount`=?,`status`=?,`paymentMode`=? where `orderId`=?";
	private static final String DELETE_ORDER = "delete from `Orders` where `orderId`=?";

	@Override
	public Orders getOrder(int id) {

		Orders order = null;
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_EACH_ORDER);) {

			statement.setInt(1, id);

			ResultSet res = statement.executeQuery();

			while (res.next()) {
				order = new Orders(res.getInt("orderId"), res.getInt("userId"), res.getInt("restaurantId"),
						res.getTimestamp("orderDate"), res.getFloat("totalAmount"), res.getString("status"),
						res.getString("paymentMode"));

			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return order;
	}

	@Override
	public List<Orders> getAllOrders() {
		Orders order = null;
		List<Orders> list = new ArrayList<Orders>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_ALL_ORDERS);) {

			ResultSet res = statement.executeQuery();

			while (res.next()) {
				order = new Orders(res.getInt("orderId"), res.getInt("userId"), res.getInt("restaurantId"),
						res.getTimestamp("orderDate"), res.getFloat("totalAmount"), res.getString("status"),
						res.getString("paymentMode"));
				list.add(order);
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public int setOrder(Orders o) {

		int orderId=0;
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(SET_ORDER,Statement.RETURN_GENERATED_KEYS)) {

			
			statement.setInt(1, o.getUserId());
			statement.setInt(2, o.getRestaurantId());
			statement.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
			statement.setFloat(4, o.getTotalAmount());
			statement.setString(5, o.getStatus());
			statement.setString(6, o.getPaymentMode());

			int attempt = statement.executeUpdate();
			
			if(attempt==0)
			{
				throw new SQLException("Creating order is failed no row is added");
			}
			
			ResultSet res = statement.getGeneratedKeys();
			while(res.next())
			{
				orderId = res.getInt(1);
			}
			

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return orderId;

	}

	@Override
	public void updateOrder(Orders o) {
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(UPDATE_ORDER);) {

			statement.setInt(1, o.getUserId());
			statement.setInt(2, o.getRestaurantId());
			statement.setFloat(3, o.getTotalAmount());
			statement.setString(4, o.getStatus());
			statement.setString(5, o.getPaymentMode());
			statement.setInt(6, o.getOrderId());

			statement.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public void deleteOrder(int id) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(DELETE_ORDER);) {

			statement.setInt(1, id);
			int rowAffefted = statement.executeUpdate();

			if (rowAffefted > 0) {
				System.out.println("successfully deleted" + id + "orders and row Affcted are" + rowAffefted);
			} else {
				System.out.println("order is not available");
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}
	
	
	
	@Override
	public List<Orders> getAllOrdersByEachUser(int userId) {
		Orders order = null;
		List<Orders> list = new ArrayList<Orders>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_EACH_ORDER_BY_EACH_USER);) {
             statement.setInt(1, userId);
			
			ResultSet res = statement.executeQuery();

			while (res.next()) {
				order = new Orders(res.getInt("orderId"), res.getInt("userId"), res.getInt("restaurantId"),
						res.getTimestamp("orderDate"), res.getFloat("totalAmount"), res.getString("status"),
						res.getString("paymentMode"));
				list.add(order);
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}
	
	@Override
	public List<Orders> getEachRestaruantOrders(int restaurantId) {
		Orders order = null;
		List<Orders> list = new ArrayList<Orders>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_EACH_RESTAURANT_ORDERS);) {
			statement.setInt(1, restaurantId);
			
			ResultSet res = statement.executeQuery();
			
			while (res.next()) {
				order = new Orders(res.getInt("orderId"), res.getInt("userId"), res.getInt("restaurantId"),
						res.getTimestamp("orderDate"), res.getFloat("totalAmount"), res.getString("status"),
						res.getString("paymentMode"));
				list.add(order);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
	}

}
