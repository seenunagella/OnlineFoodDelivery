package com.tap.DAOImp;

import java.util.HashMap;

import com.tap.Model.CartItem;

public class Cart {
	
	private HashMap<Integer,CartItem> items=new HashMap<>();
	
	public void addItem(CartItem item)
	{
		int menuId=item.getMenuId();
		
		if(items.containsKey(menuId))
		{
			CartItem existItem = items.get(menuId);
			existItem.setQuantity(existItem.getQuantity()+item.getQuantity());
		}
		else
		{
			items.put(menuId, item);
		}
	}
	
	public HashMap<Integer,CartItem> getItems()
	{
		return items;
	}
	public void updateItem(int menuId,int quantity)
	{
		
	 
	   if(items.containsKey(menuId))
	   {
		  if(quantity<=0)
		  {
			  items.remove(menuId);
		  }
		  else
		  {
			  CartItem item = items.get(menuId);
			  item.setQuantity(quantity);
		  }
	   }
	  
	
 
	}
	
	public void deleteItem(int menuId)
	{
		items.remove(menuId);
	}
	public void clearAll()
	{
		items.clear();
	}
	public int totalPrice()
	{
		int total=0;
		for(CartItem item:items.values())
		{
			total+=item.getPrice() * item.getQuantity();
		}
		
		return total;
	}

}
