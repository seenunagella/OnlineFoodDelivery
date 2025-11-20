package com.tap.Dao;

import java.util.List;

import com.tap.Model.Orders;

public interface OrdersDAO {

	
	Orders getOrder(int id);
	List<Orders> getAllOrders();
    int setOrder(Orders o);
    void updateOrder(Orders o);
    void deleteOrder(int id);
    List<Orders> getAllOrdersByEachUser(int userid);
    List<Orders> getEachRestaruantOrders(int restaurantId);
}
