package com.tap.Servlets;

import java.io.IOException;

import com.tap.DAOImp.Cart;
import com.tap.DAOImp.MenuDAOImpl;
import com.tap.Model.CartItem;
import com.tap.Model.Menu;
import com.tap.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cartServlet")

public class CartServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		Cart cart = (Cart)session.getAttribute("cart");
		Integer restaurantId = (Integer) session.getAttribute("restaurantId");
		int newrestaurantId =Integer.parseInt(req.getParameter("restaurantId"));
		User user = (User) session.getAttribute("user");
		
		if(user==null)
		{
			
			resp.sendRedirect(req.getContextPath()+ "/auth/userLogin.jsp");
			return; 

		}
		
		if(cart == null ||restaurantId == null|| restaurantId != newrestaurantId)
		{
			cart=new Cart();
			session.setAttribute("cart", cart);
			session.setAttribute("restaurantId", newrestaurantId);
		}
		
		String action = req.getParameter("action");
		
		try {
	        if ("add".equals(action)) {
	            addCartItem(req, cart);
	        } else if ("update".equals(action)) {
	            updateCartItem(req, cart);
	        } else if ("remove".equals(action)) {
	            removeCartItem(req, cart);
	        }
	        else if("clear".equals(action))
	        {
	        	clearCart(req,cart);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	
	    resp.sendRedirect("launch/cart.jsp");
				
		
	}
	
	

	public void clearCart(HttpServletRequest req, Cart cart) {
		
		cart.clearAll();
		
	}



	private void removeCartItem(HttpServletRequest req, Cart cart) {
		int menuId = Integer.parseInt( req.getParameter("menuId"));
		cart.deleteItem(menuId);
		
	}

	private void updateCartItem(HttpServletRequest req, Cart cart) {
		
		int menuId = Integer.parseInt( req.getParameter("menuId"));
		int quantity= Integer.parseInt(req.getParameter("quantity"));
		cart.updateItem(menuId, quantity);
		
	}
	
	

	private void addCartItem(HttpServletRequest req, Cart cart) {
		
		int menuId = Integer.parseInt( req.getParameter("menuId"));
		int quantity= Integer.parseInt(req.getParameter("quantity"));
		
		MenuDAOImpl menu = new MenuDAOImpl();
		Menu item = menu.getItem(menuId);
		
		if(item != null)
		{
			CartItem cartItem = new CartItem(item.getMenuId(),item.getItemName(),item.getImage(),item.getPrice(),quantity);
			cart.addItem(cartItem);
			System.out.println(cartItem);
		}
		
	}
	
}
