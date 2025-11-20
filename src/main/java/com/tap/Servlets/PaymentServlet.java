package com.tap.Servlets;

import java.io.IOException;

import java.sql.Timestamp;

import com.tap.DAOImp.Cart;
import com.tap.DAOImp.OrderItemDAOImpl;
import com.tap.DAOImp.OrdersDAOImpl;
import com.tap.Model.CartItem;
import com.tap.Model.OrderItem;
import com.tap.Model.Orders;
import com.tap.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/paymentServlet")


public class PaymentServlet extends HttpServlet{
	
	private OrdersDAOImpl orderDao;
	private OrderItemDAOImpl orderItemDao;

	
	
	@Override
	public void init() throws ServletException {
		orderDao=new OrdersDAOImpl();
		orderItemDao = new OrderItemDAOImpl();
		 
	}
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String action = req.getParameter("orderAction");
		if("placeOrder".equals(action))
		{
		HttpSession session = req.getSession();
		Cart cart = (Cart)session.getAttribute("cart");
		
		User user =(User) session.getAttribute("user");
		Integer restaurantId =(Integer) session.getAttribute("restaurantId");
		
		if(cart!=null && user!=null && cart.getItems().values()!=null)
		{
			Orders order=new Orders();
			order.setUserId(user.getUserId());
			order.setRestaurantId(restaurantId);
			order.setOrderDate(new Timestamp(System.currentTimeMillis()));
            float totalAmount=0;
			for(CartItem item:cart.getItems().values())
            {
            	totalAmount+=item.getQuantity()*item.getPrice();
            }
			order.setTotalAmount(totalAmount);
			order.setStatus("pending");
			String payment = req.getParameter("pay");
			System.out.println(payment);
			order.setPaymentMode(payment);
			int order_id = orderDao.setOrder(order);
			for(CartItem item:cart.getItems().values())
            {
            	int menuId = item.getMenuId();
            	int quantity = item.getQuantity();
            	float total=item.getPrice()*item.getQuantity();
            	
            	OrderItem orderItem = new OrderItem(order_id,menuId,quantity,total);
            	orderItemDao.setOrderItem(orderItem);
            	
            }
			
			Orders orders = orderDao.getOrder(order_id);
			
			session.removeAttribute("cart");
			session.setAttribute("order", orders);
			resp.sendRedirect("launch/trackOrder.jsp");
		}
		else if(user==null)
		{
			resp.sendRedirect("auth/userLogin.jsp");
			return;
		}
		else if(cart==null)
		{
			resp.sendRedirect("launch/cart.jsp");
			return;
		}
		
		}
		else
		{
			resp.sendRedirect("launch/cart.jsp");
			return;
		}
		
	}

}
