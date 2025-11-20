package com.tap.Dao;

import java.util.List;

import com.tap.Model.Restaurant;

public interface RestaurantDAO {
	
	Restaurant getRestaurant(int id);
	List<Restaurant> getAllRestaurant();
    void addRestaurant(Restaurant u);
    void modifyRestaurant(Restaurant u);
    void removeRestaurant(int id);

}
