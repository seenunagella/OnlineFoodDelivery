package com.tap.DAOImp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;

import com.tap.Dao.MenuDAO;
import com.tap.Model.Menu;
import com.tap.connection.DBConnection;

public class MenuDAOImpl implements MenuDAO {

	private static final String GET_EACH_ITEM = "select * from `Menu` where `menuId`=?";
	private static final String GET_ALL_ITEM = "select * from `Menu`";
	private static final String ADD_ITEM = "insert into `menu` (`menuId`,`restaurantId`,`itemName`,`description`,`price`,`ratings`,`isAvailable`,`image`) values"
			+ "(?,?,?,?,?,?,?,?)";
	private static final String MODIFY_ITEM = "update `Menu` set `restaurantId`=?,`itemName`=?,`description`=?,`price`=?,`ratings`=?,`isAvailable`=? ,`image`=? where `menuId`=?";
	private static final String DELETE_ITEM = "delete from `menu` where `menuId`=?";
	private static final String HIGH_RATE_MENU ="select * from `menu` where `ratings`> 4.3";
	private static final String MENU_ITEMS_BY_RESTAURANT="select * from `menu` where `restaurantId`=?";
	private static final String CATEGORY_QUERY="select m.menuId,m.restaurantId,m.itemName,m.description,m.price,"
			+ "m.ratings,m.isAvailable,m.image,m.category,r.name "
			+ "from menu m inner join restaurant r "
			+ "on m.restaurantId=r.restaurantId "
			+ "where category=?";
	
	public List<Menu> getCategoriesMenu(String category)
	{
		Menu menu=null;
		List<Menu> list=new ArrayList<Menu>();
		try(Connection conn = DBConnection.getConnection();
				PreparedStatement statement=conn.prepareStatement(CATEGORY_QUERY);)
		{
		         
			statement.setString(1, category);
			
			ResultSet res = statement.executeQuery();
			
			while(res.next())
			{
				menu=new Menu(
						
						res.getInt("menuId"),
						res.getInt("restaurantId"),
						res.getString("itemName"),
						res.getString("description"),
						res.getInt("price"),
						res.getFloat("ratings"),
						res.getInt("isAvailable"),
						res.getString("image"),
						res.getString("name")
						
						);
				list.add(menu);
			}
			
		}
		catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}
	
	public List<Menu> getMenuByRestaurants(int restaurantId)
	{
		Menu menu=null;
		List<Menu> list=new ArrayList<Menu>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement=conn.prepareStatement(MENU_ITEMS_BY_RESTAURANT);){
			
			statement.setInt(1, restaurantId);
			ResultSet res = statement.executeQuery();
			
			while(res.next())
			{
				menu= new Menu(res.getInt("menuId"), res.getInt("restaurantId"), res.getString("itemName"),
						res.getString("description"), res.getInt("price"), res.getFloat("ratings"),
						res.getInt("isAvailable"), res.getString("image"));
				list.add(menu);
			}
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	
				
				
	}
	
	public List<Menu> getHighRatingMenu()
	{
		Menu menu = null;
		List<Menu> list = new ArrayList<Menu>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(HIGH_RATE_MENU);) {

			ResultSet res = statement.executeQuery();

			while (res.next()) {
				menu = new Menu(res.getInt("menuId"), res.getInt("restaurantId"), res.getString("itemName"),
						res.getString("description"), res.getInt("price"), res.getFloat("ratings"),
						res.getInt("isAvailable"), res.getString("image"));
				list.add(menu);

			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public Menu getItem(int id) {

		Menu menu = null;
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_EACH_ITEM);) {

			statement.setInt(1, id);

			ResultSet res = statement.executeQuery();

			while (res.next()) {
				menu = new Menu(res.getInt("menuId"), res.getInt("restaurantId"), res.getString("itemName"),
						res.getString("description"), res.getInt("price"), res.getFloat("ratings"),
						res.getInt("isAvailable"), res.getString("image"));

			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return menu;
	}

	@Override
	public List<Menu> getAllMenuItems() {

		Menu menu = null;
		List<Menu> list = new ArrayList<Menu>();
		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(GET_ALL_ITEM);) {

			ResultSet res = statement.executeQuery();

			while (res.next()) {
				menu = new Menu(res.getInt("menuId"), res.getInt("restaurantId"), res.getString("itemName"),
						res.getString("description"), res.getInt("price"), res.getFloat("ratings"),
						res.getInt("isAvailable"), res.getString("image"));
				list.add(menu);

			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;

	}

	@Override
	public void addItem(Menu m) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(ADD_ITEM);) {

			statement.setInt(1, m.getMenuId());
			statement.setInt(2, m.getRestaurantId());
			statement.setString(3, m.getItemName());
			statement.setString(4, m.getDescription());
			statement.setInt(5, m.getPrice());
			statement.setFloat(6, m.getRatings());
			statement.setInt(7, m.getIsAvailable());
			statement.setString(8, m.getImage());

			statement.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public void modifyItem(Menu m) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(MODIFY_ITEM);) {

			statement.setInt(1, m.getRestaurantId());
			statement.setString(2, m.getItemName());
			statement.setString(3, m.getDescription());
			statement.setInt(4, m.getPrice());
			statement.setFloat(5, m.getRatings());
			statement.setInt(6, m.getIsAvailable());
			statement.setString(7, m.getImage());
			statement.setInt(8, m.getMenuId());

			statement.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public void deleteItem(int id) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement statement = conn.prepareStatement(DELETE_ITEM);) {

			statement.setInt(1, id);
			int rowAffefted = statement.executeUpdate();

			if (rowAffefted > 0) {
				System.out.println("successfully deleted" + id + "Menu and row Affcted are" + rowAffefted);
			} else {
				System.out.println("menu is not available");
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

}
