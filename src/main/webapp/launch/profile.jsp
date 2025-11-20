<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>My Profile | Foodie Express</title>
  <link rel="stylesheet" href="../css/profile.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
  <h2>Foodie Express</h2>
</nav>

<!-- Mobile Navigation (always visible for smaller screens) -->
<div class="mobile-nav">
  <a href="index.html">🏠 Home</a>
  <a href="cart.html">🛒 Cart</a>
  <a href="my-orders.html">📦 Orders</a>
</div>

<!-- Main Layout -->
<div class="profile-page">

  <!-- Left Navigation Card -->
  <aside class="sidebar card">
    <h3>Menu</h3>
    <ul>
      <li><a href="index.html" class="active">🏠 Home</a></li>
      <li><a href="cart.html">🛒 My Cart</a></li>
      <li><a href="orders.html">📦 My Orders</a></li>
    </ul>
  </aside>

  <!-- Right Profile Content -->
  <main class="profile-content card">
    <div class="profile-header">
      <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="User Icon" class="profile-avatar">
      <div>
        <h2>My Profile</h2>
        <p>Manage your personal details and preferences</p>
      </div>
    </div>

    <hr class="divider">

    <form class="profile-form">
      <div class="form-row">
        <div class="form-group">
          <label>Full Name</label>
          <input type="text" value="John Doe">
        </div>
        <div class="form-group">
          <label>Email Address</label>
          <input type="email" value="johndoe@gmail.com">
        </div>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label>Phone Number</label>
          <input type="text" value="+91 9876543210">
        </div>
        <div class="form-group">
          <label>Date of Birth</label>
          <input type="date" value="1999-08-12">
        </div>
      </div>

      <div class="form-group full-width">
        <label>Address</label>
        <textarea>123, Street 12, Andhra Pradesh, India</textarea>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label>City</label>
          <input type="text" value="Vijayawada">
        </div>
        <div class="form-group">
          <label>Postal Code</label>
          <input type="text" value="520001">
        </div>
      </div>

      <div class="profile-actions">
        <button class="proceed-btn">Save Changes</button>
        <button class="proceed-btn logout-btn">Logout</button>
      </div>
    </form>
  </main>

</div>

</body>
</html>
