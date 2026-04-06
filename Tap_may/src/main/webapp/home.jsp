<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.List,com.raju.model.Restaurant,com.raju.model.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>FoodZone | Bengaluru</title>
<link rel="stylesheet" href="home.css" />

</head>
<body>

	<%
	
	 // ✅ Load restaurants if not already set
    if (request.getAttribute("allRestaurants") == null) {
        com.raju.DAOImpl.RestaurantDAOImpl restaurantDAO = new com.raju.DAOImpl.RestaurantDAOImpl();
        java.util.List<com.raju.model.Restaurant> allRestaurants = restaurantDAO.getAllRestaurants();
        request.setAttribute("allRestaurants", allRestaurants);
    }

   
    // ✅ Get logged-in user
    User user = (User) session.getAttribute("user");
%>

	<!-- Header Section -->
	<header class="main-header">
		<div class="logo">🍴 FoodieZone</div>
		<div class="location">
			<span>Delivery To: Bengaluru, 560076</span>
		</div>
		

		<div class="menu-toggle" id="menu-toggle">☰</div>

		<nav class="navbar" id="navbar">
			<ul>
				<li><div class="search">
			<input type="text" class="search-input"
				placeholder="Search for restaurants or dishes" />
		</div></li>
				<li><a href="#home">Home</a></li>
				<li><a href="#restaurants">Restaurants</a></li>
				<li><a href="#offers">Offers</a></li>
				<li><a href="#contact">Contact</a></li>
				

				<%
                if (user == null) {
            %>
				<li><a href="Login.html?redirect=home">👤 Login</a></li>
				<%
                } else {
            %>
				<li class="welcome-text">Welcome, <%= user.getUserName() %> 👋
				</li>
				<li><a href="LogoutServlet" class="login-btn">👤 Logout</a></li>
				<%
				session.setAttribute("user", user);
                }
            %>
				<li><div class="user-action">
						<a href="#Cart.jsp" class="cart-icon"> 🛒 <span
							class="cart-count">0</span>
						</a>
					</div></li>
			</ul>

		</nav>
	</header>


	<!-- Hero Section -->
	<section class="hero-section" id="home">
		<div class="hero-container">
			<h1>Delicious Food Items & Fast Delivery 🍔</h1>
			<p>Order from your favorite restaurants and enjoy delicious food
				delivered to your door! 😋</p>
			<a href="#restaurants" class="order-button">Order Now</a>
		</div>
	</section>

	<!-- Restaurants Section -->
	<section class="restaurants-section" id="restaurants">
		<h2>Famous Restaurants, Bengaluru</h2>
		<div class="restaurants-grid">
			<%
            List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
            if (allRestaurants != null) {
                for (Restaurant restaurant : allRestaurants) {
        %>
			<div class="restaurant-card">
				<%
                if (user == null) {
            %>
				<a href="Index.html?redirect=home"> <%
                } else {
            %> <a
					href="menu?restaurantId=<%= restaurant.getRestaurantId() %>"> <%
                }
            %>
						<div class="restaurant-img">
							<img src="<%= restaurant.getImagePath() %>"
								alt="<%= restaurant.getName() %>" />
							<div class="rating-badge"><%= restaurant.getRating() %></div>
							<div class="time-tag"><%= restaurant.getEta() %></div>
						</div>
						<div class="restaurant-info">
							<h3><%= restaurant.getName() %></h3>
							<p><%= restaurant.getCuisineType() %></p>
							<button class="view-menu-btn">View Menu</button>
						</div>
				</a>
			</div>
			<%
			session.setAttribute("user", user);
                }
            }
        %>
		</div>
	</section>

	<!-- Offers Section -->
	<section class="offers-section" id="offers">
		<h2>Special Offers & Deals 🎁</h2>
		<div class="offers-grid">
			<div class="offer-card">
				<img
					src="https://i.pinimg.com/736x/a5/77/a1/a577a1d30853d67ff3810a00d5d83dfa.jpg"
					alt="Pizza Offer" />
				<h3>Buy 1 Get 1 Free Pizza</h3>
				<p>Enjoy two pizzas at the price of one. Offer valid till
					weekend!</p>
				<button>Grab Offer</button>
			</div>

			<div class="offer-card">
				<img
					src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRM-L0yaMwC2UA7dqhADYPYTQMaGzRq3gHfaA&s"
					alt="Burger Offer" />
				<h3>Flat 30% Off on Burgers</h3>
				<p>Get your favorite burgers at unbeatable prices.</p>
				<button>Grab Offer</button>
			</div>

			<div class="offer-card">
				<img
					src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIT1KHEPYQLBRhVybjDrWhimTHDQO2rW4RPA&s"
					alt="Chai Offer" />
				<h3>Free Chai with Snacks</h3>
				<p>Order any snack and get a hot cup of chai absolutely free!</p>
				<button>Grab Offer</button>
			</div>
		</div>
	</section>

	<!-- Contact Section -->
	<section class="contact-section" id="contact">
		<h2>Contact Us 📞</h2>
		<p>We’d love to hear from you! Send us your queries or feedback.</p>

		<form class="contact-form">
			<div class="form-group">
				<input type="text" placeholder="Your Name" required />
			</div>
			<div class="form-group">
				<input type="email" placeholder="Your Email" required />
			</div>
			<div class="form-group">
				<textarea placeholder="Your Message" rows="5" required></textarea>
			</div>
			<button type="submit">Send Message</button>
		</form>
	</section>

    <!-- Footer ---------------------------------- -->
    <footer class="footer-section">
      <div class="footer-container">
        <!-- Quick Links -->
        <div class="footer-column">
          <h3>Quick Links</h3>
          <ul>
            <li><a href="#fooditems">Menu</a></li>
            <li><a href="#desserts">Desserts</a></li>
            <li><a href="#restaurants">Restaurants</a></li>
            <li><a href="#offers">Offers</a></li>
            <li><a href="#">Contact</a></li>
          </ul>
        </div>

        <!-- Support -->
        <div class="footer-column">
          <h3>Support</h3>
          <ul>
            <li><a href="#">Help Center</a></li>
            <li><a href="#">Track Order</a></li>
            <li><a href="#">Refund Policy</a></li>
            <li><a href="#">Terms & Conditions</a></li>
          </ul>
        </div>

        <!-- Contact Info -->
        <div class="footer-column">
          <h3>Contact Info</h3>
          <ul>
            <li>📞 +91 76719 22642</li>
            <li>✉️ contact@foodiezone.com</li>
            <li>📍 BTM Layout, Bengaluru, Karnataka</li>
          </ul>
        </div>
      </div>
      <div class="footer-bottom">
      <p>© 2025 FoodZone. All Rights Reserved | Designed with ❤️ by Raju</p>
      </div>
    </footer>

    <!-- Overlay for mobile menu -->
    <div class="menu-overlay" id="menu-overlay"></div>

    <script>
        const menuToggle = document.getElementById('menu-toggle');
        const navbar = document.getElementById('navbar');
        const menuOverlay = document.getElementById('menu-overlay');

        if (menuToggle && navbar && menuOverlay) {
            menuToggle.addEventListener('click', () => {
                navbar.classList.toggle('active');
                menuOverlay.classList.toggle('active');
                // Change icon
                if (navbar.classList.contains('active')) {
                    menuToggle.textContent = '✕';
                } else {
                    menuToggle.textContent = '☰';
                }
            });

            menuOverlay.addEventListener('click', () => {
                navbar.classList.remove('active');
                menuOverlay.classList.remove('active');
                menuToggle.textContent = '☰';
            });
        }
    </script>
</body>
</html>
