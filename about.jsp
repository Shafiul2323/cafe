<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Cafe Di Shafiul</title>
    <style>
        /* Reset & Base Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Arial', sans-serif;
            line-height: 1.6;
            color: #333;
            background-color: #f9f9f9;
            padding-top: 80px;
        }
        
        /* Header Styles */
        header {
            background-color: #2c3e50;
            color: white;
            padding: 15px 30px;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1000;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .logo {
            font-size: 24px;
            font-weight: bold;
            color: greenyellow;
        }
        
        nav ul {
            display: flex;
            list-style: none;
            gap: 20px;
        }
        
        nav ul li a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            padding: 8px 12px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }
        
        nav ul li a:hover {
            background-color: rgba(255,255,255,0.1);
        }
        
        /* Button Styles */
        .btn {
            background-color: #f4a261;
            color: white !important;
            padding: 10px 20px !important;
            border-radius: 5px;
            font-weight: bold;
            transition: all 0.3s ease;
            display: inline-block;
        }
        
        .btn:hover {
            background-color: #e76f51 !important;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            text-align: center;
            padding: 100px 20px;
            min-height: 80vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }
        
        .hero h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        }
        
        .hero p {
            font-size: 1.5rem;
            margin-bottom: 30px;
            max-width: 700px;
        }
        
        /* About Content Section */
        .about-content {
            max-width: 1200px;
            margin: 50px auto;
            padding: 40px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        h1, h2 {
            color: brown;
            margin-bottom: 20px;
            position: relative;
            padding-bottom: 10px;
        }
        
        h1 {
            font-size: 2.5rem;
        }
        
        h2 {
            font-size: 2rem;
            margin-top: 30px;
        }
        
        h1::after, h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 3px;
            background-color: #f4a261;
        }
        
        p {
            margin-bottom: 15px;
            font-size: 1.1rem;
        }
        
        /* Team Section */
        .team {
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            margin-top: 40px;
        }
        
        .team-member {
            flex: 1 1 300px;
            background: #f9f9f9;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
        }
        
        .team-member img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 15px;
            border: 5px solid #f4a261;
        }
        
        /* Footer */
        footer {
            background-color: #2c3e50;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 50px;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            header {
                flex-direction: column;
                padding: 15px;
            }
            
            nav ul {
                margin-top: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .hero h1 {
                font-size: 2.5rem;
            }
            
            .hero p {
                font-size: 1.2rem;
            }
            
            .about-content {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
    <header>
        <div class="logo">Cafe Di Shafiul</div>
        <nav>
            <ul>
                <li><a href="front.html">Home</a></li>
                <li><a href="about.jsp" class="active">About</a></li>
                <li><a href="menu.jsp">Menu</a></li>
                <li><a href="admin_dashboard.jsp" class="btn">Admin Login</a></li>
                <li><a href="contact.jsp">Contact</a></li>
            </ul>
        </nav>
    </header>
    
    <div class="hero">
        <h1>About Cafe Di Shafiul</h1>
        <p>Discover our story and passion for great coffee</p>
    </div>
    
    <div class="about-content">
        <h1>Our Story</h1>
        <p>Founded in 2010, Cafe Di Shafiul began as a small coffee shop with a big dream - to serve the finest coffee in Dhaka while creating a warm, welcoming space for our community.</p>
        
        <p>What started as a humble single-location cafe has grown into one of the city's most beloved coffee destinations, thanks to our loyal customers and dedicated team.</p>
        
        <h2>Our Philosophy</h2>
        <p>At Cafe Di Shafiul, we believe that great coffee starts with ethical sourcing and meticulous preparation. We work directly with coffee farmers to ensure fair trade and sustainable practices.</p>
        
        <p>Every cup we serve is crafted with care, from bean selection to the final pour. Our baristas are trained to bring out the unique flavors in each blend.</p>
        
        <h2>Our Team</h2>
        <p>Meet the passionate people behind Cafe Di Shafiul:</p>
        
        <div class="team">
            <div class="team-member">
                <img src="image/shafiul.jpg" alt="Chef">
                <h3>Md Shafiul Islam Shafi</h3>
                <p>Founder & Head of the Resturant</p>
                <p>Email:shafiul3718@gmail.com</p>
            </div>
            <div class="team-member">
                <img src="image/collection.jpg" alt="Founder">
                <h3>Md Sohan Bhuyan</h3>
                <p>Executive Chef</p>
                <p>Email:sohanbhuyan7@gmail.com</p>
            </div>
            <div class="team-member">
                <img src="image/mollah.jpg" alt="Manager">
                <h3>Jannatul Ferdous Mollah</h3>
                <p>Cafe Manager</p>
                <p>Email:jannatmollah7@gmail.com</p>
            </div>
        </div>
        
        <h2>Our Commitment</h2>
        <p>We're committed to:</p>
        <ul style="margin-left: 20px; margin-bottom: 20px;">
            <li>Using only the highest quality ingredients</li>
            <li>Providing exceptional customer service</li>
            <li>Creating a welcoming environment for all</li>
            <li>Supporting local farmers and producers</li>
            <li>Continuous innovation in our menu</li>
        </ul>
    </div>
    
    <footer>
        <p>&copy; 2025 Cafe Delight. All Rights Reserved.</p>
    </footer>
</body>
</html>