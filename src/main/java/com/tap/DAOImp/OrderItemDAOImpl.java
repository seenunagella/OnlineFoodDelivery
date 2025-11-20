package com.tap.DAOImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.Dao.OrderItemDAO;
import com.tap.Model.OrderItem;
import com.tap.connection.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

	private static final String GET_EACH_ORDER_ITEM = "select * from `OrderItem` where `orderItemId`=?";
	private static final String GET_ALL_ORDERITEM = "select * from `OrderItem`";
	private static final String ADD_ORDERITEM = "insert into `orderitem` (`orderId`,`menuId`,`quantity`,`totalprice`) values"
			+ "(?,?,?,?)";
	private static final String MODIFY_ORDERITEM = "update `orderitem` set `orderId`=?,`menuId`=?,`quantity`=?,`totalprice`=? where `orderitemid`=?";
	private static final String DELETE_ORDERITEM = "delete from `orderitem` where `orderitemId`=?";
	private static final String GET_ORDERITEMS_BY_EACH_ORDER = "select * from `orderitem` where `orderId`=?";
	

	@Override
	public OrderItem getOrderItem(int id) {
		OrderItem order = null;
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_EACH_ORDER_ITEM);) {

			statement.setInt(1, id);

			ResultSet res = statement.executeQuery();

			while (res.next()) {
				order = new OrderItem(res.getInt("orderItemId"), res.getInt("orderId"), res.getInt("menuId"),
						res.getInt("quantity"), res.getFloat("totalPrice"));

			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return order;
	}

	@Override
	public List<OrderItem> getAllOrderItem() {
		OrderItem order = null;
		List<OrderItem> list = new ArrayList<OrderItem>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_ALL_ORDERITEM);) {

			ResultSet res = statement.executeQuery();

			while (res.next()) {
				order = new OrderItem(res.getInt("orderItemId"), res.getInt("orderId"), res.getInt("menuId"),
						res.getInt("quantity"), res.getFloat("totalPrice"));

				list.add(order);

			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public void setOrderItem(OrderItem oi) {
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(ADD_ORDERITEM);) {

			
			statement.setInt(1, oi.getOrderId());
			statement.setInt(2, oi.getMenuId());
			statement.setInt(3, oi.getQuantity());
			statement.setFloat(4, oi.getTotalPrice());

			statement.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	@Override
	public void updateOrderItem(OrderItem oi) {
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(MODIFY_ORDERITEM);) {

			statement.setInt(1, oi.getOrderId());
			statement.setInt(2, oi.getMenuId());
			statement.setInt(3, oi.getQuantity());
			statement.setFloat(4, oi.getTotalPrice());
			statement.setInt(5, oi.getOrderItemId());

			statement.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public void deleteOrderItem(int id) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(DELETE_ORDERITEM);) {

			statement.setInt(1, id);
			int rowAffefted = statement.executeUpdate();

			if (rowAffefted > 0) {
				System.out.println("successfully deleted" + id + "ordereditems and row Affcted are" + rowAffefted);
			} else {
				System.out.println("orderitem is not available");
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public List<OrderItem> getOrderItemsByEachOrder(int orderId) {
		OrderItem order = null;
		List<OrderItem> list = new ArrayList<>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_ORDERITEMS_BY_EACH_ORDER);) {

			statement.setInt(1, orderId);

			ResultSet res = statement.executeQuery();

			while (res.next()) {
				order = new OrderItem(res.getInt("orderItemId"), res.getInt("orderId"), res.getInt("menuId"),
						res.getInt("quantity"), res.getFloat("totalPrice"));

				list.add(order);

			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

}
