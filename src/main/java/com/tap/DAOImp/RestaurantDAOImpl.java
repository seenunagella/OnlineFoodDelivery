package com.tap.DAOImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.Dao.RestaurantDAO;
import com.tap.Model.Restaurant;
import com.tap.connection.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

	private static final String GET_RESTAURANT = "select * from `Restaurant` where `RestaurantId`=?";
	private static final String GET_ALL_RESTAURANT = "select * from `RESTAURANT`";
	private static final String ADD_RESTAURANT = 
			"insert into `RESTAURANT` (`name`,`address`,`phone`,`rating`,`cuisineType`,`isActive`,`eta`,`adminUserId`,`image`,`openTime`) values"
			+ "(?,?,?,?,?,?,?,?,?,?)";

	private static final String UPDATE_RESTAURANT = 
			"update `Restaurant` set `name`=?,`address`=?,`phone`=?,`rating`=?,`cuisineType`=?,`adminUserId`=?,`image`=?,`openTime`=? where `RestaurantId`=?";

	public Restaurant getRestaurant(int id) {

		Restaurant r = null;

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(GET_RESTAURANT);) {
			ps.setInt(1, id);
			ResultSet res = ps.executeQuery();

			while (res.next()) {
				r = new Restaurant(res.getInt("restaurantId"), res.getString("name"), res.getString("address"),
						res.getString("phone"), res.getFloat("rating"), res.getString("cuisineType"),
						res.getInt("isActive"), res.getInt("eta"), res.getInt("adminUserId"), res.getString("image"),
						res.getString("openTime"));
			}

		} catch (SQLException e) {

			e.printStackTrace();
		}

		return r;
	}

	public List<Restaurant> getAllRestaurant() {

		List<Restaurant> list = new ArrayList<>();
		Restaurant r = null;

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(GET_ALL_RESTAURANT);) {
			ResultSet res = ps.executeQuery();

			while (res.next()) {
				r = new Restaurant(res.getInt("restaurantId"), res.getString("name"), res.getString("address"),
						res.getString("phone"), res.getFloat("rating"), res.getString("cuisineType"),
						res.getInt("isActive"), res.getInt("eta"), res.getInt("adminUserId"), res.getString("image"),
						res.getString("openTime"));

				list.add(r);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public void addRestaurant(Restaurant r) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(ADD_RESTAURANT);) {

			ps.setString(1, r.getName());
			ps.setString(2, r.getAddress());
			ps.setString(3, r.getPhone());
			ps.setFloat(4, r.getRating());
			ps.setString(5, r.getCusineType());
			ps.setInt(6, r.getIsActive());
			ps.setInt(7, r.getEta());
			ps.setInt(8, r.getAdminUserId());
			ps.setString(9, r.getImage());
			ps.setString(10, r.getOpenTime());

			ps.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void modifyRestaurant(Restaurant r) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(UPDATE_RESTAURANT);) {

			ps.setString(1, r.getName());
			ps.setString(2, r.getAddress());
			ps.setString(3, r.getPhone());
			ps.setFloat(4, r.getRating());
			ps.setString(5, r.getCusineType());
			ps.setInt(6, r.getAdminUserId());
			ps.setString(7, r.getImage());
			ps.setString(8, r.getOpenTime());
			ps.setInt(9, r.getRestaurantId());

			ps.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void removeRestaurant(int id) {
		String deleteRestaurant = "DELETE FROM Restaurant WHERE RestaurantId = ?";

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(deleteRestaurant)) {

			ps.setInt(1, id);

			int rowsDeleted = ps.executeUpdate();
			if (rowsDeleted > 0) {
				System.out.println("Restaurant deleted successfully: " + id);
			} else {
				System.out.println("Restaurant not found: " + id);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

}
