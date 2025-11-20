package com.tap.Servlets;

import java.io.IOException;

import com.tap.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addressChangeServlet")
public class AddressChangeServlet extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String address = req.getParameter("address");
		
		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");
		
		if(user==null)
		{
			resp.sendRedirect("auth/userLogin.jsp");
			return;
		}
		
		user.setAddress(address);
        session.setAttribute("user", user);
		
		resp.sendRedirect("launch/payment.jsp");
		
	}

}
