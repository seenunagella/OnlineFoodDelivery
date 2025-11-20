package com.tap.Dao;

import java.util.List;

import com.tap.Model.OrderItem;

public interface OrderItemDAO {
	
	OrderItem getOrderItem(int id);
	List<OrderItem> getAllOrderItem();
    void setOrderItem(OrderItem oi);
    void updateOrderItem(OrderItem oi);
    void deleteOrderItem(int id);
    List<OrderItem> getOrderItemsByEachOrder(int orderId);

}
