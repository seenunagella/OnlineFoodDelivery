<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.tap.Model.Menu,com.tap.Model.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Restaurant Menu | Foodie Express</title>
  <link rel="icon" href="https://cdn-icons-png.flaticon.com/512/857/857681.png">
  
  <style>
/* ================================
   Foodie Express - menu.jsp (Final Responsive Polished)
================================ */

/* ---------- Base ---------- */
* { margin: 0; padding: 0; box-sizing: border-box; }
html { scroll-behavior: smooth; }
body {
  font-family: "Product Sans", "Segoe UI", Roboto, Arial, sans-serif;
  background: #f6f7f9;
  color: #2c3e50;
  line-height: 1.6;
  min-height: 100vh;
}

/* ---------- Variables ---------- */
:root {
  --primary: #ff5722;
  --accent: #ff7043;
  --secondary: #ffc107;
  --dark: #2c3e50;
  --muted: #7f8c8d;
  --white: #fff;
  --success: #27ae60;
  --border: #e2e2e2;
  --radius: 12px;
  --shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
}

/* ---------- Navbar ---------- */
.header {
  background: var(--white);
  box-shadow: var(--shadow);
  position: sticky;
  top: 0;
  z-index: 100;
}
.header-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0.7rem 1rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
  flex-wrap: wrap;
}
.logo {
  font-size: 1.5rem;
  color: var(--primary);
  font-weight: 700;
}
.location {
  color: var(--muted);
  font-size: 0.9rem;
  display: flex;
  gap: 0.4rem;
  align-items: center;
}
.search-container {
  flex: 1;
  max-width: 420px;
  margin: 0 1rem;
}
.search-input {
  width: 100%;
  padding: 0.5rem 1rem;
  border-radius: 999px;
  border: 2px solid #e6e6e6;
  font-size: 1rem;
}
.search-input:focus {
  outline: none;
  border-color: var(--primary);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
}
.user-actions {
  display: flex;
  gap: 0.5rem;
  align-items: center;
  flex-wrap: wrap;
}
.user-actions a {
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  padding: 0.4rem 0.8rem;
  border-radius: 8px;
  font-weight: 600;
  font-size: 0.9rem;
  transition: 0.2s;
}
.login-btn { background: var(--primary); color: var(--white); }
.signup-btn { background: var(--secondary); color: var(--dark); }
.orders-btn { background: var(--success); color: var(--white); }
.profile-btn { background: #95a5a6; color: #fff; }
.logout-btn { background: #e74c3c; color: #fff; }
.cart-icon {
  background: var(--primary);
  color: #fff;
  padding: 0.45rem;
  border-radius: 8px;
  position: relative;
}
.cart-count {
  position: absolute;
  top: -6px;
  right: -6px;
  background: var(--secondary);
  color: var(--dark);
  width: 18px;
  height: 18px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  font-size: 0.7rem;
  font-weight: 700;
}

/* ---------- Restaurant Section ---------- */
.restaurant-section {
  background: var(--white);
  margin-top: 1rem;
  box-shadow: var(--shadow);
}
.restaurant-container {
  max-width: 1150px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  gap: 1.5rem;
  padding: 1.5rem;
}
.restaurant-image {
  flex: 0 0 40%;
  height: 300px;
  overflow: hidden;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
}
.restaurant-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.restaurant-details {
  flex: 0 0 60%;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}
.res-name {
  font-size: 1.8rem;
  font-weight: 700;
  color: var(--dark);
}
.res-cuisine { color: var(--muted); font-size: 1rem; }
.res-address, .res-phone { color: #555; font-size: 0.95rem; }
.res-info-boxes {
  display: flex;
  gap: 1rem;
  margin-top: 0.8rem;
}
.rating-box, .time-box {
  background: var(--white);
  border: 1px solid var(--border);
  border-radius: 10px;
  box-shadow: var(--shadow);
  padding: 0.8rem 1.2rem;
  text-align: center;
  font-weight: 600;
  font-size: 0.9rem;
}
.rating-box small, .time-box small {
  display: block;
  color: var(--muted);
  font-size: 0.8rem;
}

/* ---------- Menu Section ---------- */
.menu-section {
  width: 75%;
  margin: 2rem auto;
  display: flex;
  flex-direction: column;
  gap: 1.2rem;
}
.menu-card {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: var(--white);
  border: 1px solid var(--border);
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  padding: 1rem 1.2rem;
  transition: transform 0.25s, box-shadow 0.25s;
}
.menu-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 22px rgba(0, 0, 0, 0.08);
}
.menu-info {
  flex: 0 0 85%;
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}
.menu-name { font-size: 1.1rem; font-weight: 600; color: var(--dark); }
.menu-desc { color: var(--muted); font-size: 0.9rem; }
.menu-price { color: var(--primary); font-weight: 700; font-size: 1rem; }
.add-btn {
  margin-top: 0.4rem;
  background: var(--primary);
  color: var(--white);
  border: none;
  border-radius: 8px;
  padding: 0.4rem 0.6rem;
  width: 90px;
  font-weight: 600;
  cursor: pointer;
  transition: background 0.3s;
}
.add-btn:hover { background: var(--accent); }

/* ---------- Menu Image ---------- */
.menu-img-box {
  flex: 0 0 15%;
  height: 110px;
  width: 110px;
  border: 1px solid var(--border);
  border-radius: var(--radius);
  overflow: hidden;
  background: #f9f9f9;
  display: flex;
  align-items: center;
  justify-content: center;
}
.menu-img-box img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* ---------- Responsive ---------- */
@media (max-width: 992px) {
  .restaurant-container { flex-direction: column; text-align: center; }
  .restaurant-image { width: 100%; height: 250px; order: 1; }
  .restaurant-details { order: 2; padding-top: 1rem; }
  .menu-section { width: 90%; }
}
@media (max-width: 768px) {
  .header-container {
    flex-direction: column;
    align-items: stretch;
    gap: 0.6rem;
  }
  .logo { text-align: center; }
  .location { justify-content: center; }
  .search-container {
    order: 3;
    width: 100%;
  }
  .user-actions {
    justify-content: center;
    flex-wrap: wrap;
  }
  .menu-card {
    flex-direction: column;
    align-items: center;
    text-align: center;
    padding: 1rem;
  }
  .menu-img-box {
    width: 200px;   /* 👈 Smaller image width on mobile */
    height: 200px;  /* 👈 Consistent height */
    margin-top: 0.8rem;
  }
  .menu-info { align-items: center; }
  .add-btn {
    margin-top: 0.8rem;
    width: 85px;
  }
}
  </style>
</head>

<body>

  <!-- ✅ NAVBAR -->
  <header class="header">
    <div class="header-container">
      <div class="logo">🍽️ Foodie Express</div>
      <div class="location">
        <span>Deliver to: <strong>Bengaluru, 560076</strong></span>
      </div>
      <div class="search-container">
        <input type="text" class="search-input" placeholder="Search for restaurants, cuisines, or dishes...">
      </div>

      <div class="user-actions">
        <%
          User currUser = (User) session.getAttribute("user");
          if (currUser == null) {
        %>
          <a href="auth/userLogin.jsp" class="login-btn">Login</a>
          <a href="auth/userRegister.jsp" class="signup-btn">Sign Up</a>
        <%
          } else {
        %>
          <a href="#cart" class="cart-icon" style="background-color: cyan; font-weight: bold; font-size: 17px;">🛒 </a>
          <a href="orders.jsp" class="orders-btn">My Orders</a>
          <a href="profile.jsp" class="profile-btn">Profile</a>
          <a href="${pageContext.request.contextPath}/logout" class="logout-btn">Logout</a>
        <%
          }
        %>
      </div>
    </div>
  </header>

  <!-- ✅ RESTAURANT DETAILS -->
  <section class="restaurant-section">
   <% Restaurant restro=(Restaurant) request.getAttribute("restro"); %>
    <div class="restaurant-container">
      <div class="restaurant-image">
        <img src="<%= restro.getImage() %>" alt="Restaurant Image">
      </div>
      <div class="restaurant-details">
     
        <h1 class="res-name"><%= restro.getName() %></h1>
        <p class="res-cuisine"><%= restro.getCusineType() %></p>
        <p class="res-address">📍 <%= restro.getAddress() %></p>
        <p class="res-phone">📞 +91 <%= restro.getPhone() %></p>
        <div class="res-info-boxes">
          <div class="rating-box">⭐ <%= restro.getRating() %><br><small>Ratings</small></div>
          <div class="time-box">⏱️ <%= restro.getOpenTime() %><br><small>Delivery Time</small></div>
        </div>
      </div>
    </div>
  </section>

  <!-- ✅ MENU ITEMS -->
  <main class="menu-section">
    <%
      List<Menu> menus = (List<Menu>) request.getAttribute("menusByRestro");
      if (menus != null && !menus.isEmpty()) {
        for (Menu item : menus) {
    %>       
      <div class="menu-card">
        <div class="menu-info">
          <h3 class="menu-name"><%= item.getItemName() %></h3>
          <p class="menu-desc"><%= item.getDescription() %></p>
          <p class="menu-price">₹<%= item.getPrice() %></p>
          <form action="${pageContext.request.contextPath}/cartServlet">
            <input type="hidden" name="menuId" value= "<%= item.getMenuId() %>" >
            <input type="hidden" name="quantity" value="1">
            <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId()%>">
            <input type="hidden" name="image" value="<%=item.getImage()%>">
            <input type="hidden" name="action" value="add">
            <input type="submit" value="add to cart" style="background-color: orange; border:none;border-radius:5px;color:white; font-size:15px;font-weight:bold;padding:5px 20px;outline:none;">
          </form>
        </div>
        <div class="menu-img-box">
          <img src="<%= item.getImage() %>" alt="Food Image" onerror="this.style.display='none';">
        </div>
      </div>
    <% } } else { %>
      <p class="no-items">No menu items found for this restaurant.</p>
    <% } %>
  </main>

</body>
</html>
