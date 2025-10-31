<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu - Cafe Di Shafiul</title>
    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Arial', sans-serif;
        }
        
        body {
            background-color: #f5f5f5;
            color: #333;
            line-height: 1.6;
        }
        
        /* Header Styles */
        header {
            background: #333;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .logo {
            font-size: 24px;
            font-weight: bold;
            color: #ff9800;
        }
        
        nav ul {
            list-style: none;
            display: flex;
        }
        
        nav ul li {
            margin: 0 15px;
        }
        
        nav ul li a {
            text-decoration: none;
            color: white;
            font-size: 16px;
            transition: 0.3s;
            padding: 5px 10px;
            border-radius: 4px;
        }
        
        nav ul li a:hover {
            color: #ff9800;
            background: rgba(255,255,255,0.1);
        }
        
        nav ul li a.active {
            color: #ff9800;
            font-weight: bold;
        }
        
        /* Banner Styles */
        .banner {
            text-align: center;
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), 
                        url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 80px 20px;
            margin-bottom: 30px;
        }
        
        .banner h1 {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }
        
        .banner p {
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto 20px;
        }
        
        .shop-btn {
            background: #ff9800;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
            font-weight: bold;
        }
        
        .shop-btn:hover {
            background: #e68900;
            transform: translateY(-2px);
        }
        
        /* Product Grid */
        .products {
            max-width: 1200px;
            margin: 0 auto 40px;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            padding: 0 20px;
        }
        
        .product {
            background: white;
            padding: 20px;
            text-align: center;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
        }
        
        .product:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
        }
        
        .product-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 6px;
            margin-bottom: 15px;
        }
        
        .product h3 {
            font-size: 1.3rem;
            margin: 10px 0;
            color: #333;
        }
        
        .product-desc {
            font-size: 0.95rem;
            color: #666;
            margin-bottom: 15px;
            flex-grow: 1;
        }
        
        .price {
            font-size: 1.3rem;
            font-weight: bold;
            color: #ff9800;
            margin: 10px 0;
        }
        
        .add-to-cart {
            background: #28a745;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1rem;
            transition: 0.3s;
            width: 100%;
        }
        
        .add-to-cart:hover {
            background: #218838;
        }
        
        /* Category Filter */
        .category-filter {
            max-width: 1200px;
            margin: 0 auto 20px;
            padding: 0 20px;
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: center;
        }
        
        .category-btn {
            padding: 8px 16px;
            background: #fff;
            border: 1px solid #ddd;
            border-radius: 20px;
            cursor: pointer;
            transition: 0.3s;
        }
        
        .category-btn:hover, .category-btn.active {
            background: #ff9800;
            color: white;
            border-color: #ff9800;
        }
        
        /* Footer */
        footer {
            background: #222;
            color: white;
            text-align: center;
            padding: 30px 20px;
            margin-top: 50px;
        }
        
        footer p {
            margin: 0;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            header {
                flex-direction: column;
                padding: 15px;
            }
            
            .logo {
                margin-bottom: 15px;
            }
            
            nav ul {
                flex-wrap: wrap;
                justify-content: center;
            }
            
            nav ul li {
                margin: 5px 10px;
            }
            
            .banner {
                padding: 60px 20px;
            }
            
            .banner h1 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>

    <!-- Header -->
    <header>
        <div class="logo">Cafe Di Shafiul</div>
        <nav>
            <ul>
                <li><a href="front.html">Home</a></li>
                <li><a href="about.jsp">About</a></li>
                <li><a href="menu.jsp" class="active">Menu</a></li>
                <li><a href="admin_login.jsp">Admin Login</a></li>
                <li><a href="contact.jsp">Contact</a></li>
            </ul>
        </nav>
    </header>

    <!-- Banner -->
    <section class="banner">
        <h1>Our Delicious Menu</h1>
        <p>Experience the finest coffee and food crafted with passion</p>
        <button class="shop-btn" onclick="window.location.href='#products'">Explore Menu</button>
    </section>

    <!-- Category Filter -->
    <div class="category-filter">
        <button class="category-btn active" onclick="filterProducts('all')">All Items</button>
        <button class="category-btn" onclick="filterProducts('coffee')">Coffee</button>
        <button class="category-btn" onclick="filterProducts('tea')">Tea</button>
        <button class="category-btn" onclick="filterProducts('snack')">Snacks</button>
        <button class="category-btn" onclick="filterProducts('dessert')">Desserts</button>
    </div>

    <!-- Product Section -->
    <div class="products" id="products">
        <% 
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                
                stmt = con.createStatement();
                rs = stmt.executeQuery("SELECT item_id, item_name, description, price, image_url, category FROM menu_items WHERE is_available = 1 ORDER BY category, item_name");
                
                while (rs.next()) {
                    String itemId = rs.getString("item_id");
                    String itemName = rs.getString("item_name");
                    String description = rs.getString("description");
                    double price = rs.getDouble("price");
                    String imageUrl = rs.getString("image_url");
                    String category = rs.getString("category");
        %>
            <div class="product" data-category="<%= category %>">
                <img src="<%= imageUrl %>" alt="<%= itemName %>" class="product-img">
                <h3><%= itemName %></h3>
                <p class="product-desc"><%= description %></p>
                <div class="price">৳<%= price %></div>
                <form action="add_to_cart.jsp" method="post">
                    <input type="hidden" name="item_id" value="<%= itemId %>">
                    <button type="submit" class="add-to-cart">Add to Cart</button>
                </form>
            </div>
        <% 
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (con != null) con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Cafe Di Shafiul. All Rights Reserved.</p>
    </footer>

    <!-- JavaScript to filter products -->
    <script>
        function filterProducts(category) {
            const products = document.querySelectorAll('.product');
            products.forEach(product => {
                if (category === 'all' || product.getAttribute('data-category') === category) {
                    product.style.display = 'block';
                } else {
                    product.style.display = 'none';
                }
            });

            const buttons = document.querySelectorAll('.category-btn');
            buttons.forEach(button => {
                button.classList.remove('active');
            });
            document.querySelector(`.category-btn[onclick="filterProducts('${category}')"]`).classList.add('active');
        }
    </script>
</body>
</html>