<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register | Food Delivery</title>
<link rel="stylesheet" href="../css/auth.css">
</head>
<body>

<div class="main-container">

    <!-- Left -->
    <div class="left-panel">
        <h1>Create Account 👤<br>Start Ordering Today</h1>
        <p>New offers · Exciting deals · Fresh food every day</p>

        <div class="features">
            <div class="feature-box">
                🎁 Special Offers<br>Exclusive promo discounts
            </div>
            <div class="feature-box">
                🛵 Live Tracking<br>Track delivery live on map
            </div>
        </div>   
    </div>

    <!-- Right -->
    <div class="right-panel">
        <div class="auth-box">
            <img src="https://cdn-icons-png.flaticon.com/512/3595/3595455.png" class="logo">

            <h2>Register</h2>
            <p class="subtitle">Create account to enjoy tasty food</p>
            
            <%
				if (request.getAttribute("user") != null) {
				%>
				<div class="error-msg">
					<%=request.getAttribute("user")%>
				</div>
				<%
				}
				%>

            <form action="../callingUserRegister" method="post">
                <input type="text" name="username" placeholder="Full Name" class="input">
                <input type="email" name="email" placeholder="Email Address" class="input">
                <input type="text" name="phone" placeholder="Phone Number" class="input">
                <input type="password" name="password" placeholder="Create Password" class="input">
                <input type="text" name="address" placeholder="Delivery Address" class="input">

                <button class="btn">Create Account</button>
            </form>

            <div class="small-links">
                <a href="userLogin.jsp">Already have an account?</a>
            </div>
        </div>
    </div>

</div>

</body>
</html>
