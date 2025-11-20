package com.tap.Servlets;

import java.io.IOException;


import java.io.PrintWriter;

import com.tap.DAOImp.UserDAOImpl;
import com.tap.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callingUserRegister")

public class RegisterServlet extends HttpServlet{
	
   @Override
protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	
	   String username = req.getParameter("username");
	   String password = req.getParameter("password");
	   String email = req.getParameter("email");
	   String phone = req.getParameter("phone");
	   String address = req.getParameter("address");
	   
	   res.setContentType("text/html");
	  
	   UserDAOImpl user = new UserDAOImpl();
	   User u = new User(username,password,email,phone,address,null,null);
	   
	   int rowAffected = user.insertUser(u);
	   PrintWriter out = res.getWriter();
	   
	   if(rowAffected==1)
	   {
		   HttpSession session = req.getSession();
		   session.setAttribute("user", u);
		   res.sendRedirect("index.jsp");

	   }
	   else
	   {
		  req.setAttribute("user", "user is not created something went wrong");
		  RequestDispatcher rd = req.getRequestDispatcher("auth/userRegister.jsp");
		  rd.forward(req, res);
	   }
	   
}

}
