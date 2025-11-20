<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.Model.*,com.tap.Model.User,com.tap.DAOImp.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Order Confirmation | Foodie Express</title>
  <link rel="stylesheet" href="../css/cart.css">
</head>
<body>

<div class="container">

  <!-- Left Sidebar -->
  <aside class="sidebar">
    <h3>Checkout Steps</h3>
    <ul>
      <li>🛒 Select Products</li>
      <li>🏠 Add Address</li>
      <li>💳 Payment</li>
      <li class="active-step">✅ Order Confirmed</li>
    </ul>
  </aside>

  <!-- Main Content -->
  <main class="content">

    <!-- Success Card -->
    <div class="card success-card">
      <h2>🎉 Order Confirmed!</h2>
      <p>Thank you for ordering with <strong>Foodie Express</strong>.</p>
      <p>Your delicious food is on the way 🚴‍♂️</p>

      <!-- Delivery Animation Video -->
    
        <img src="../img/deliveryBoy.gif" alt="" width="500px" height="400px" style="margin-left: 4rem;">

       <% Orders order=(Orders)session.getAttribute("order");
           User user=(User)session.getAttribute("user");%>
      <!-- Order Details -->
      <div class="order-details">
        <h3>Order Details</h3>
        <div class="bill-row"><span>Order ID:</span><span>#ORD<%= order.getOrderId() %></span></div>
        <div class="bill-row"><span>Payment Method:</span><span><%= order.getPaymentMode() %></span></div>
        <% OrderItemDAOImpl o= new OrderItemDAOImpl();
        List<OrderItem> orderItem= o.getOrderItemsByEachOrder(order.getOrderId());
        float total=0;
        for(OrderItem item:orderItem)
        {
        	total+=item.getTotalPrice();
        }
        %>
        <div class="bill-row"><span>Total Amount:</span><span>₹ <%= total %></span></div>
        <% RestaurantDAOImpl restro=new RestaurantDAOImpl();
          Restaurant restaurant=restro.getRestaurant(order.getRestaurantId());
          %>
        <div class="bill-row"><span>Estimated Delivery:</span><span><%= restaurant.getOpenTime() %> mins</span></div>
        <div class="bill-row"><span>Delivery Address:</span><span><%= user.getAddress() %></span></div>
      </div>

      <!-- Buttons -->
      <div class="btn-group">
        <button class="proceed-btn" onclick="window.location.href='../index.jsp'">Go to Home</button>
        <button class="proceed-btn track-btn" onclick="window.location.href='orders.jsp'">Track Order</button>
      </div>
    </div>

  </main>
</div>

</body>
</html>
