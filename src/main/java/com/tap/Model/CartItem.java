package com.tap.Model;

public class CartItem {
	
	private int menuId;
	private String itemName;
	private String image;
	private int price;
	private int quantity;
	
	public CartItem() {
		// TODO Auto-generated constructor stub
	}
	
	public CartItem(int menuId, String itemName,String image, int price, int quantity) {
		super();
		this.menuId = menuId;
		this.itemName = itemName;
		this.image=image;
		this.price = price;
		this.quantity = quantity;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}
	
	public String getImage() {
		return image;
	}

	public void setImage(String image) {
		this.image = image;
	}

	public int getPrice() {
		return price;
	}

	public void setPrice(int price) {
		this.price = price;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	@Override
	public String toString() {
		return "CartItem [menuId=" + menuId + ", itemName=" + itemName + ", image=" + image + ", price=" + price
				+ ", quantity=" + quantity + "]";
	}

	
	
	
	

}
