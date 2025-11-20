<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.Model.*,java.util.*,com.tap.DAOImp.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Payment | Foodie Express</title>

  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

  <style>
    body {
      margin: 0;
      padding: 0;
      background: #f5f5f5;
      font-family: 'Poppins', sans-serif;
    }

    /* MAIN LAYOUT */
    .container {
      display: flex;
      gap: 20px;
      padding: 20px 30px;
    }

    /* SIDEBAR */
    .sidebar {
      width: 240px;
      background: #ffffff;
      padding: 18px;
      border-radius: 12px;
      box-shadow: 0 3px 10px rgba(0,0,0,0.08);
    }

    .sidebar h3 {
      color: #ff5722;
      font-size: 20px;
      margin-bottom: 12px;
      text-align: center;
    }

    .sidebar ul {
      list-style: none;
      padding: 0;
      margin: 0;
    }

    .sidebar li {
      padding: 10px 12px;
      margin-bottom: 8px;
      border-radius: 8px;
      background: #f4f4f4;
      font-size: 14.5px;
    }

    .active-step {
      background: #ffe1ce !important;
      font-weight: 600;
      color: #ff5722;
    }

    /* MAIN CONTENT CARDS */
    .content {
      width: 100%;
    }

    .card {
      background: #ffffff;
      padding: 18px 20px;
      border-radius: 12px;
      box-shadow: 0 3px 10px rgba(0,0,0,0.08);
      margin-bottom: 18px;
    }

    .card h3 {
      margin-bottom: 12px;
      font-size: 18px;
      color: #333;
    }

    .address-box {
      width: 100%;
      height: 80px;
      border-radius: 8px;
      padding: 10px;
      resize: none;
      border: 1px solid #ddd;
      font-size: 14px;
    }

    .address-actions {
      margin-top: 10px;
    }

    /* BILL ROW */
    .bill-row {
      display: flex;
      justify-content: space-between;
      font-size: 14.5px;
      padding: 4px 0;
    }

    hr {
      border: none;
      border-top: 1px solid #e5e5e5;
      margin: 15px 0;
    }

    /* PAYMENT OPTIONS */
    .payment-options label {
      display: flex;
      align-items: center;
      gap: 6px;
      margin-bottom: 8px;
      font-size: 15px;
      cursor: pointer;
    }

    input[type="radio"] {
      transform: scale(1.1);
      cursor: pointer;
    }

    /* BUTTONS */
    .proceed-btn {
      padding: 8px 18px;
      background: #ff5722;
      border: none;
      border-radius: 6px;
      font-size: 14px;
      color: white;
      cursor: pointer;
    }

    .cancel {
      background: #e60000;
      margin-left: 8px;
    }

    .proceed-btn:hover {
      opacity: 0.85;
    }
  </style>
</head>

<body>

<div class="container">

  <!-- SIDEBAR -->
  <aside class="sidebar">
    <h3>Checkout Steps</h3>
    <ul>
      <li>🛒 Select Products</li>
      <li class="active-step">🏠 Add Address</li>
      <li>💳 Payment</li>
      <li>✅ Place Order</li>
    </ul>
  </aside>

  <!-- MAIN CONTENT -->
  <main class="content">

    <!-- ADDRESS -->
    <div class="card">
      <h3>Delivery Address</h3>

      <% User user = (User)session.getAttribute("user"); %>

      <form action="${pageContext.request.contextPath}/addressChangeServlet">
        <textarea class="address-box" name="address"><%= user.getAddress() %></textarea>

        <div class="address-actions">
          <button class="proceed-btn">Update Address</button>
        </div>
      </form>
    </div>

    <!-- ORDER SUMMARY -->
    <div class="card">
      <h3>Order Summary</h3>

      <% 
        Cart cart = (Cart)session.getAttribute("cart");  
        for(CartItem item : cart.getItems().values()) {
      %>

      <div class="bill-row">
        <span><%= item.getItemName() %> (x<%= item.getQuantity() %>)</span>
        <span>₹ <%= item.getQuantity() * item.getPrice() %></span>
      </div>

      <% } %>

      <hr>

      <div class="bill-row" style="font-size: 16px; font-weight: 600; color: purple;">
        <span>Total Amount:</span>
        <span>₹ <%= cart.totalPrice() %></span>
      </div>

      <hr>

      <h3>Select Payment Method</h3>

      <form action="${pageContext.request.contextPath}/paymentServlet">
        
        <div class="payment-options">
          <label><input type="radio" name="pay" value="Cash on Delivery" checked> Cash on Delivery</label>
          <label><input type="radio" name="pay" value="UPI Payment"> UPI</label>
          <label><input type="radio" name="pay" value="Credit/Debit Card"> Credit / Debit Card</label>
        </div>

        <button class="proceed-btn" name="orderAction" value="placeOrder">Place Order</button>
        <button class="proceed-btn cancel" name="cancelOrder">Cancel Order</button>
      </form>

    </div>

  </main>

</div>

</body>
</html>
