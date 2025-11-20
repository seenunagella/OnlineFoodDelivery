<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.Model.*,java.util.*,com.tap.DAOImp.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>My Orders | Foodie Express</title>

  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

  <!-- REQUIRED ICON FONT -->
  <link rel="stylesheet" href="https://cdn-uicons.flaticon.com/uicons-bold-straight/css/uicons-bold-straight.css">

  <style>

    body {
      font-family: 'Poppins', sans-serif;
      background: #f5f5f5;
      margin: 0;
      padding: 0;
    }

    /* ================= Navbar ================= */
    .navbar {
      background: #ff5722;
      color: white;
      padding: 15px 25px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 0 2px 10px rgba(0,0,0,0.2);
      position: sticky;
      top: 0;
      z-index: 999;
    }

    .navbar h2 {
      margin: 0;
      font-size: 24px;
      font-weight: 600;
    }

    .home-btn {
      padding: 7px 20px;
      background: #9ea2ff;
      color: white;
      font-weight: 600;
      font-size: 15px;
      text-decoration: none;
      border-radius: 6px;
      transition: 0.3s ease;
    }

    .home-btn:hover {
      background: #7c81ff;
    }

    /* ================= Orders ================= */
    .orders-container {
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 25px 15px;
      background-color: #fafafa;
      gap: 20px;
    }

    .orders-header {
      text-align: center;
      width: 100%;
      max-width: 1000px;
    }

    .orders-header h2 {
      color: #ff5722;
      font-size: 28px;
      font-weight: 600;
    }

    .orders-header p {
      color: #666;
      font-size: 15px;
      margin-top: 5px;
    }

    /* Delivery Icon Styling */
    .delivery-icon {
      font-size: 55px;
      color: #000000;
    }

    /* Order Card */
    .order-card {
      width: 100%;
      max-width: 1000px;
      border-left: 6px solid #ff5722;
      padding: 20px;
      background: white;
      border-radius: 12px;
      transition: 0.3s ease;
    }

    .order-card:hover {
      transform: scale(1.01);
      box-shadow: 0 4px 15px rgba(0,0,0,0.12);
    }

    .order-top {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 12px;
    }

    .order-top h3 {
      color: #222;
      font-size: 19px;
      font-weight: 600;
      margin: 0;
    }

    .order-top span {
      color: #ff5722;
    }

    .status {
      font-weight: 500;
      display: inline-block;
      padding: 6px 12px;
      border-radius: 6px;
      font-size: 14px;
    }

    .status.delivered {
      background-color: #4caf50;
      color: white;
    }

    .status.onway {
      background-color: #2196f3;
      color: white;
    }

    .status.preparing {
      background-color: #ffc107;
      color: #222;
    }

    .order-info {
      background: #fafafa;
      border: 1px solid #e2e2e2;
      padding: 15px;
      border-radius: 10px;
      font-size: 15px;
    }

    .order-items {
      margin-top: 10px;
    }

    .order-item {
      display: flex;
      align-items: center;
      gap: 15px;
      padding: 12px 0;
      border-bottom: 1px solid #eaeaea;
    }

    .order-item:last-child {
      border-bottom: none;
    }

    .order-item .item-img {
      width: 75px;
      height: 75px;
      border-radius: 10px;
      object-fit: cover;
      border: 1px solid #ddd;
    }

    .order-item p {
      margin: 3px 0;
    }

  </style>
</head>

<body>

<nav class="navbar">
  <h2>Foodie Express</h2>
  <a href="../index.jsp" class="home-btn">HOME</a>
</nav>

<div class="orders-container">

  <div class="orders-header">
    <h2>My Orders</h2>
    <p>Your previous and current orders are listed below.</p>
  </div>
  
  <% OrdersDAOImpl orders= new OrdersDAOImpl();
    List<Orders> ordersList=orders.getAllOrders();
    for(Orders list:ordersList)
    {
      int orderId=list.getOrderId();
      OrderItemDAOImpl orderItem= new OrderItemDAOImpl();
 
  %>

  <div class="order-card">
    <div class="order-top">
      <div>
        <h3>Order ID: <span>#ORD<%= list.getOrderId() %></span></h3>
        <p class="status onway"><%= list.getStatus() %></p>
      </div>

      <i class="fi fi-bs-shipping-fast delivery-icon"></i>
    </div>

    <div class="order-info">
    
     <%List<OrderItem> items= orderItem.getOrderItemsByEachOrder(orderId);
     float total=0;
     for(OrderItem item:items)
     {
    	 total+=item.getTotalPrice();%>

      <div class="order-items">

        <div class="order-item">
        <% MenuDAOImpl menu=new MenuDAOImpl();
           Menu menuitem=menu.getItem(item.getMenuId());
        %>
          <img src="${pageContext.request.contextPath }/<%= menuitem.getImage() %>" class="item-img">
          <div>
            <p><strong><%= menuitem.getItemName() %></strong></p>
            <p>Qty: <%= item.getQuantity() %></p>
            <p>Price: ₹ <%= item.getTotalPrice() %></p>
          </div>
        </div>
      </div>
    <%} %>
      <hr>
     
      <p><strong>Total:</strong> ₹ <%= total %></p>
      <p><strong>Payment:</strong> <%= list.getPaymentMode() %></p>
      <% User user=(User)session.getAttribute("user"); 
      %>
      <p><strong>Delivery Address:</strong> <%= user.getAddress() %></p>
      <p><strong>Date:</strong> <%= list.getOrderDate() %></p>
    </div>
  </div>
 
  
  <%} %>

</div>

</body>
</html>
