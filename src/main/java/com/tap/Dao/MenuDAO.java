package com.tap.Dao;

import java.util.List;

import com.tap.Model.Menu;

public interface MenuDAO {
	
	Menu getItem(int id);
	List<Menu> getAllMenuItems();
	void addItem(Menu m);
	void modifyItem(Menu m);
	void deleteItem(int id);

}
