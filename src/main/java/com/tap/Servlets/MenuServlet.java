package com.tap.Servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImp.MenuDAOImpl;
import com.tap.DAOImp.RestaurantDAOImpl;
import com.tap.Model.Menu;
import com.tap.Model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		MenuDAOImpl menu = new MenuDAOImpl();
		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
		List<Menu> restaurants = menu.getMenuByRestaurants(restaurantId);
	    req.setAttribute("menusByRestro", restaurants);
	    RestaurantDAOImpl restro = new RestaurantDAOImpl();
	    Restaurant restaurant = restro.getRestaurant(restaurantId);
	    
	    req.setAttribute("restro", restaurant);
	    RequestDispatcher res = req.getRequestDispatcher("/launch/menu.jsp");
	    res.forward(req, resp);
	    
		
	}

}
