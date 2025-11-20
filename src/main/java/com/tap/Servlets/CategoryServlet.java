package com.tap.Servlets;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.tap.DAOImp.MenuDAOImpl;
import com.tap.Model.Menu;

@WebServlet("/category")
public class CategoryServlet extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		MenuDAOImpl menu = new MenuDAOImpl();
		String category = req.getParameter("category");
		
		List<Menu> items = menu.getCategoriesMenu(category);
		
		req.setAttribute("category", items);
		
		RequestDispatcher rq = req.getRequestDispatcher("launch/category.jsp");
		
		rq.forward(req, resp);
		
		
	}
	
   
}
