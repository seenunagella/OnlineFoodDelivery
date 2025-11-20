<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="com.tap.Model.*,com.tap.DAOImp.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Your Cart | Foodie Express</title>
  <link rel="stylesheet" href="../css/cart.css">
  <style>

    .navbar {
  background: #ff5722;
  color: white;
  padding: 14px 0;
  text-align: center;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 100;
}
    
  </style>
</head>
<body>

        <nav class="navbar">
     <h2>Foodie Express</h2>
</nav>

<div class="container">



  <!-- Left Sidebar -->
  <aside class="sidebar">
    <h3>Checkout Steps</h3>
    <ul>
      <li class="active-step">🛒 Select Products</li>
      <li>🏠 Add Address</li>
      <li>💳 Payment</li>
      <li>✅ Place Order</li>
    </ul>
  </aside>

  <!-- Main Content -->
  <main class="content">
     
    
    <div class="card login-card">
    <%User user= (User)session.getAttribute("user");
      if(user == null)
      {
    %>
      <a class="login_signup" style="font-weight: bold;text-decoration:none;font-size:17px;
       color : white ; background-color: orange; display:flex;justify-content:center; border-radius: 5px;cursor: pointer;padding:10px 50px;"> Login (or) SignUp </a>
      <% } else
    	  
    	  {%>
      <div class="nav-links">
        <a href="${pageContext.request.contextPath}/index.jsp" class="home-btn">🏠 Home</a>
        <a href="#" class="cart-btn">🛍️ View Cart</a>
      </div>
      <%} %>
    </div>

    <!-- Cart Items -->
    <div class="card cart-items">
      <h3>Your Items</h3>
      <% Cart cart=(Cart)session.getAttribute("cart"); 
       if(cart==null)
       {
    	  out.println("<h1> your cart is empty </h1>");
    	  return;
       }
      int restaurantId=(int)session.getAttribute("restaurantId");
      
      for(CartItem item:cart.getItems().values())
      {
      
      %>
      <div class="item-row">
        <img src="${pageContext.request.contextPath}/<%=item.getImage()%>" alt="item_image">
        <div class="item-details">
          <div class="item-info">
            <h4><%= item.getItemName() %></h4>
            <p>₹ <%= item.getPrice() %></p>
          </div>
          <div class="quantity-box">
          
          <form action="${pageContext.request.contextPath}/cartServlet" method="post">
            <input type="hidden" name="menuId" value="<%= item.getMenuId()%>">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
          
            <input type="hidden" name="quantity" value="<%= item.getQuantity() -1%>">
              <% if(item.getQuantity()>0)
            	{
            	%>
                     <button class="qty-btn">−</button>
               <% }%>
          </form>
            
            <span class="qty"><%= item.getQuantity() %></span>
           <form action="${pageContext.request.contextPath}/cartServlet" method="post">
            <input type="hidden" name="menuId" value="<%= item.getMenuId()%>">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
            <input type="hidden" name="quantity" value="<%= item.getQuantity() +1%>">
            <button class="qty-btn">+</button> 
            
          </form>
            
            <form action="${pageContext.request.contextPath}/cartServlet">
             <input type="hidden" name="menuId" value="<%= item.getMenuId()%>">
            <input type="hidden" name="action" value="remove">
            <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
            <button class="qty-btn" style="background-color: red;">Remove</button>
            </form>
          </div>
          
        </div>
      </div>
      
      <%} %>

  
      <a href="/FoodDelivereyApplication/menu?restaurantId=<%= session.getAttribute("restaurantId") %>" class="edit-btn">+ Add More Items</a> <br> <br>
      <form action="${pageContext.request.contextPath}/cartServlet" method="post">
      <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
      <input type="hidden" name="action" value="clear">
      <button class="proceed-btn" style="background-color: red;"> 🗑️ Clear Cart List</button>
      </form>
    </div>
  </main>

  <!-- Right Sidebar -->
  <aside class="bill-box">
  <h3>Bill Summary</h3>

   <%for(CartItem item:cart.getItems().values())
   { %>
      
  
  <div class="bill-row">
    <span><%= item.getItemName() %> (x<%= item.getQuantity() %>)</span>
    <span style="color:blue;">₹ <%= item.getQuantity() * item.getPrice() %></span>
  </div>

  <%} %>



 

  <hr>

  <!-- Grand total -->
  <div class="bill-row total">
    <span>Total:</span>
    <span>₹ <%= cart.totalPrice() %></span>
  </div>

  <button class="proceed-btn" onclick="window.location.href='payment.jsp'">Place Order</button>
</aside>


</div>

<!-- Bottom Bar for Mobile -->
<div class="bottom-bar">
  <span>Total: ₹ <%= cart.totalPrice() %></span>
  <button class="proceed-btn" onclick="window.location.href='payment.jsp'">Proceed →</button>
</div>

</body>
</html>
