<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css">

<title>User Login</title>
</head>

<body>

<div class="main-container">

    <!-- Left Section -->
    <div class="left-panel">
        <h1>
            Order Delicious Food 🍕<br>Fast & Fresh Delivery
        </h1>
        <p>Track orders live · Superfast Delivery · Safe Packaging</p>

        <div class="features">
            <div class="feature-box">
                ⚡ Instant Delivery<br>Superfast delivery at your doorstep
            </div>
            <div class="feature-box">
                😋 Top Restaurants<br>Order from best verified kitchens
            </div>
        </div>
    </div>

    <!-- Right Section -->
    <div class="right-panel">
        <div class="auth-box">

            <img src="https://cdn-icons-png.flaticon.com/512/3595/3595455.png"
                 class="logo">

            <h2>User Login</h2>
            <p class="subtitle">Welcome back! Continue ordering delicious food</p>

            <!-- Display Error Messages -->
            <% if (request.getAttribute("userFound") != null) { %>
                <div class="error-msg"><%= request.getAttribute("userFound") %></div>
            <% } %>

            <% if (request.getAttribute("passwordError") != null) { %>
                <div class="error-msg"><%= request.getAttribute("passwordError") %></div>
            <% } %>

            <% if (request.getAttribute("error") != null) { %>
                <div class="error-msg"><%= request.getAttribute("error") %></div>
            <% } %>

            <!-- Login Form -->
           <form action="${pageContext.request.contextPath}/callingUserLogin" method="post">

                <input type="email" name="email" placeholder="Email" required class="input">
                <input type="password" name="password" placeholder="Password" required class="input">

                <button class="btn">Login</button>
            </form>

            <div class="small-links">
                <a href="forgotPassword.jsp">Forgot Password?</a><br>
                <a href="userRegister.jsp">Create User Account</a><br>
                If you are admin 
                <a href="admin/adminlogin.html" style="color:blue;">Go to Admin Login</a>
            </div>
        </div>
    </div>

</div>

</body>
</html>
