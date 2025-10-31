<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Cafe Di Shafiul</title>
    <style>
        /* Same styles as about.jsp */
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
        .contact-section {
            max-width: 800px;
            margin: 50px auto;
            padding: 40px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            text-align: center;
        }
        h1 {
            color: brown;
            margin-bottom: 20px;
            font-size: 2.5rem;
        }
        .contact-info p {
            font-size: 1.2rem;
            margin: 10px 0;
        }
        form {
            margin-top: 20px;
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        button {
            background-color: #f4a261;
            color: white;
            border: none;
            padding: 10px 20px;
            margin-top: 10px;
            border-radius: 5px;
            cursor: pointer;
        }
        footer {
            background-color: #2c3e50;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 50px;
        }
    </style>
</head>
<body>
    <header>
        <div class="logo">Cafe Di Shafiul</div>
        <nav>
            <ul>
                <li><a href="front.html">Home</a></li>
                <li><a href="about.jsp">About</a></li>
                <li><a href="menu.jsp">Menu</a></li>
                <li><a href="admin_dashboard.jsp" class="btn">Admin Login</a></li>
                <li><a href="contact.jsp" class="active">Contact</a></li>
            </ul>
        </nav>
    </header>
    
    <div class="contact-section">
        <h1>Contact Us</h1>
        <p>Have questions or need assistance? Reach out to us using the details below.</p>
        <div class="contact-info">
            <p><strong>Email:</strong> jannatmollah7@gmail.com</p>
            <p><strong>Phone:</strong> 01732854793</p>
            <p><strong>Address:</strong> Banani, Dhaka-1203, Bangladesh</p>
        </div>
        
        <h2>Send Us a Message</h2>
        <form action="https://formspree.io/f/moveklel" method="post">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>

            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" required></textarea>

            <button type="submit">Send Message</button>
        </form>
    </div>
    
    <footer>
        <p>&copy; 2025 Cafe Delight. All Rights Reserved.</p>
    </footer>
</body>
</html>
