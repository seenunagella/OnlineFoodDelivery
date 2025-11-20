<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.List,com.tap.Model.Restaurant,com.tap.Model.Menu,com.tap.Model.User,com.tap.DAOImp.RestaurantDAOImpl,
com.tap.DAOImp.MenuDAOImpl"%>
<!DOCTYPE html>
<html lang="en" style="scroll-behavior: smooth;">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodie Express</title>
<link rel="stylesheet" href="css/home.css">

<link rel="icon"
	href="https://www.simplerecipebox.com/wp-content/uploads/2024/03/simplerecipebox_Ben_Harper.webp">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css"
	integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw=="
	crossorigin="anonymous" referrerpolicy="no-referrer" />

<style type="text/css">
.categoryList {
	text-decoration: none;
	color: black;
	h3
	{
	color
	:
	green;
}
}
</style>


</head>
<body>
	<main>
		<header class="header">
			<div class="header-container">
				<div class="logo">🍽️ Foodie Express</div>
				<div class="location">
					<span>Deliver to: <strong>Bengaluru, 560076</strong></span>
				</div>

				<div class="search-container">
					<input type="text" class="search-input"
						placeholder="search for restaurants, cusinies, or dishes...">
				</div>

				<div class="user-actions">

					<%
					User currUser = (User) session.getAttribute("user");
					if (currUser == null) {
					%>
					<a href="auth/userLogin.jsp" class="login-btn">Login</a> <a
						href="auth/userRegister.jsp" class="signup-btn">Sign Up</a>
					<%
					} else {
					%>

					<a href="launch/cart.jsp" class="cart-icon"
						style="background-color: cyan; font-weight: bold; font-size: 17px;">🛒
					</a> <a href="launch/orders.jsp" class="orders-btn">My Orders</a> <a
						href="launch/profile.jsp" class="profile-btn">Profile</a> <a
						href="${pageContext.request.contextPath}/logout"
						class="logout-btn">Logout</a>



					<%
					}
					%>

				</div>
			</div>
		</header>

		<!-- HERO -->
		<section class="hero" id="hero">
			<div class="hero-container">
				<h1>Delicious Food Delivered Fast</h1>
				<p>Order from your favorite restaurants and get fresh food
					delivered to your doorstep</p>
				<a href="#restaurants" class="cta-button">Order Now</a>
			</div>
		</section>

		<!-- CATEGORIES -->
		<section class="categories">
			<div class="container" id="categories">
				<h2 class="section-title">Popular Categories</h2>
				<div class="categories-grid">
					<a href="<%=request.getContextPath()%>/category?category=biryani"
						class="categoryList"><div class="categories-card">
							<img
								src="https://b.zmtcdn.com/data/o2_assets/bf2d0e73add1c206aeeb9fec762438111727708719.png"
								alt="">
							<h3>Biriyani</h3>
							<p>Flavorful Biriyanis from the best kitchens around you</p>
						</div> </a> <a href="<%=request.getContextPath()%>/category?category=roll"
						class="categoryList">
						<div class="categories-card">
							<img
								src="https://b.zmtcdn.com/data/dish_images/c2f22c42f7ba90d81440a88449f4e5891634806087.png"
								alt="">
							<h3>Rolls</h3>
							<p>Tasty and freshly rolled delights just for you</p>
						</div>
					</a> <a href="<%=request.getContextPath()%>/category?category=chicken"
						class="categoryList">
						<div class="categories-card">
							<img
								src="https://b.zmtcdn.com/data/dish_images/197987b7ebcd1ee08f8c25ea4e77e20f1634731334.png"
								alt="">
							<h3>Chicken</h3>
							<p>Juicy chicken dishes bursting with flavor</p>
						</div>
					</a> <a href="<%=request.getContextPath()%>/category?category=burger"
						class="categoryList">
						<div class="categories-card">
							<img
								src="https://b.zmtcdn.com/data/dish_images/ccb7dc2ba2b054419f805da7f05704471634886169.png"
								alt="">
							<h3>Burger</h3>
							<p>Mouthwatering burgers from popular food joints</p>
						</div>
					</a> <a
						href="<%=request.getContextPath()%>/category?category=north_india"
						class="categoryList">
						<div class="categories-card">
							<img
								src="https://b.zmtcdn.com/data/o2_assets/019409fe8f838312214d9211be010ef31678798444.jpeg"
								alt="">
							<h3>North Indian</h3>
							<p>Authentic North Indian meals cooked to perfection</p>
						</div>
					</a>
				</div>
			</div>
		</section>

		<!-- RESTAURANTS -->
		<section class="restaurants" id="restaurant">
			<div class="container">
				<h2 class="section-title">Top Restaurants Near You</h2>
				<div class="restaurant-grid">

					<%
					RestaurantDAOImpl restro = new RestaurantDAOImpl();
					List<Restaurant> list = restro.getAllRestaurant();
					for (Restaurant res : list) {
					%>

					<a
						href="<%=request.getContextPath()%>/menu?restaurantId=<%=res.getRestaurantId()%>"
						class="restaurant-link">


						<div class="restaurant-card">
							<img src="<%=res.getImage()%>" alt="restauarnt_image">
							<div class="restaurant-info">
								<div class="infoname">
									<div class="restaurant-name"><%=res.getName()%></div>
									<div class="restaurant-cuisine"><%=res.getCusineType()%></div>
								</div>
								<div class="restaurant-details">
									<div class="rating">
										⭐
										<%=res.getRating()%></div>
									<div class="delivery-time">
										<%=res.getOpenTime()%>
									</div>
								</div>
							</div>
						</div>

					</a>
					<%
					}
					%>

				</div>
			</div>
		</section>

		<!-- MENU -->
		<section class="menu" id="menu">
			<div class="container">
				<h2 class="section-title">Popular Dishes</h2>
				<div class="menu-grid">
					<%
					MenuDAOImpl menus = new MenuDAOImpl();
					List<Menu> menuList = menus.getHighRatingMenu();
					for (Menu item : menuList) {
					%>
					<div class="menu-item">
						<img src="<%=item.getImage()%>" alt="" class="menu-image"
							style="width: 240px; height: 150px;">
						<div class="menu-info">
							<div class="menu-name"><%=item.getItemName()%></div>
							<div class="menu-description"><%=item.getDescription()%></div>
							<div class="menu-footer">
								<div class="menu-price">
									&#8377;<%=item.getPrice()%></div>
								<form action="${pageContext.request.contextPath}/cartServlet">
									<input type="hidden" name="menuId"
										value="<%=item.getMenuId()%>"> <input type="hidden"
										name="quantity" value="1"> <input type="hidden"
										name="restaurantId" value="<%=item.getRestaurantId()%>">
									<input type="hidden" name="image" value="<%=item.getImage()%>">
									<input type="hidden" name="action" value="add"> <input
										type="submit" value="add to cart"
										style="background-color: orange; border: none; border-radius: 5px; color: white; font-size: 15px; font-weight: bold; padding: 5px 20px; outline: none;">
								</form>
							</div>
						</div>
					</div>
					<%
					}
					%>
				</div>
			</div>
		</section>

		<!-- OFFERS -->
		<section class="offers" id="offers">
			<div class="container">
				<h2 class="section-title">Special Offers</h2>
				<div class="offer-grid">
					<div class="offer-card">
						<div class="offer-title">10% OFF</div>
						<div class="offer-description">On Your First Orders</div>
						<div class="offer-code">USE: WELCOME50</div>
					</div>
					<div class="offer-card">
						<div class="offer-title">Free Delivery</div>
						<div class="offer-description">On Orders Above ₹299</div>
						<div class="offer-code">USE: FREESHIP</div>
					</div>
					<div class="offer-card">
						<div class="offer-title">10% OFF</div>
						<div class="offer-description">On Your First Orders</div>
						<div class="offer-code">USE: WELCOME50</div>
					</div>
				</div>
			</div>
		</section>

		<!-- FOOTER -->
		<footer class="footer" id="contact">
			<div class="container">
				<div class="footer-content">
					<div class="footer-section">
						<h3>FoodieExpress</h3>
						<p>Your favorite food delivery app bringing delicious meals
							right to your doorstep.</p>
					</div>
					<div class="footer-section">
						<h3>Quick Links</h3>
						<ul>
							<li><a href="#restaurant">Restaurants</a></li>
							<li><a href="#menu">Menu</a></li>
							<li><a href="#offers">Offers</a></li>
							<li><a href="#contact">Contact</a></li>
						</ul>
					</div>
					<div class="footer-section">
						<h3>Support</h3>
						<ul>
							<li><a href="#">Help Center</a></li>
							<li><a href="#">Track Order</a></li>
							<li><a href="#">Refund Policy</a></li>
							<li><a href="#">Terms & Conditions</a></li>
						</ul>
					</div>
					<div class="footer-section" id="extrafooter">
						<h3>Contact Info</h3>
						<p>📞 +91 8074897919</p>
						<p>📧 srinuharshi12@gmail.com</p>
						<p>📍 Srikalahasthi, Tirupati (Dist)</p>
					</div>
				</div>
				<hr>
				<div class="footer-section1">
					<p>&copy; 2025 FoodieExpress. All rights reserved.</p>
				</div>
			</div>
		</footer>
	</main>
</body>
</html>
