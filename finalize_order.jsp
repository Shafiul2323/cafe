<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Finalized - Cafe Di Shafiul</title>
    <style>
        /* Reuse the same CSS from checkout.jsp */
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Arial', sans-serif;
            background: url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            padding-top: 80px;
            color: #fff;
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

        .container {
            max-width: 900px;
            margin: auto;
            padding: 20px;
            background: rgba(0, 0, 0, 0.6);
            border-radius: 10px;
        }

        .checkout-header {
            text-align: center;
            margin-bottom: 20px;
        }

        .order-summary, .customer-info {
            background-color: rgba(255,255,255,0.1);
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }

        .btn {
            background-color: violet;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            display: inline-block;
            border-radius: 5px;
            margin: 10px 5px 0;
            font-weight: bold;
        }

        .btn:hover {
            background-color: green;
        }

        .cart-header {
            text-align: center;
            margin-bottom: 20px;
        }

        .cart-item {
            display: flex;
            align-items: center;
            background: rgba(255, 255, 255, 0.1);
            margin-bottom: 15px;
            padding: 10px;
            border-radius: 8px;
        }

        .cart-item-img {
            width: 100px;
            height: 80px;
            object-fit: cover;
            border-radius: 5px;
            margin-right: 15px;
        }

        .cart-item-info {
            flex: 1;
        }

        .cart-item-name {
            font-size: 18px;
            font-weight: bold;
        }

        .cart-item-price {
            margin-top: 5px;
        }

        .quantity-btn {
            padding: 5px 10px;
            font-size: 16px;
            margin: 0 5px;
            cursor: pointer;
            background-color: #f4a261;
            color: white;
            border: none;
            border-radius: 4px;
        }

        .quantity-input {
            width: 40px;
            text-align: center;
            font-weight: bold;
            color: #333;
        }

        .cart-item-remove {
            background-color: #e76f51;
            color: white;
            padding: 6px 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .cart-summary {
            margin-top: 30px;
            background-color: rgba(255,255,255,0.1);
            padding: 15px;
            border-radius: 8px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }

        .empty-cart {
            text-align: center;
            padding: 30px;
            font-size: 18px;
        }

        /* Standardize form inputs */
        input[type="text"], input[type="email"], input[type="number"], textarea, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 5px;
            border: 1px solid #ddd;
            background-color: #f9f9f9;
            font-size: 16px;
            color: #333;
            box-sizing: border-box;
        }

        input[type="text"]:focus, input[type="email"]:focus, input[type="number"]:focus, textarea:focus, select:focus {
            border-color: #4caf50;
            outline: none;
            background-color: #fff;
        }

        /* Textarea styling */
        textarea {
            height: 120px;
            resize: vertical;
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
            <li><a href="admin_login.jsp" class="btn">Admin Login</a></li>
            <li><a href="contact.jsp">Contact</a></li>
        </ul>
    </nav>
</header>

<main class="container">
    <div class="checkout-header">
        <h2>Order Finalized</h2>
        <p>Your order has been successfully placed. Please review the details below.</p>
    </div>

    <div class="order-summary">
        <h3>Order Summary</h3>
        <%
            Connection con = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;

            double totalPrice = 0;
            int totalItems = 0;
            String orderId = "";
            Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");

            if (cart != null && !cart.isEmpty()) {
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");

                    // Step 1: Calculate total price
                    for (Map.Entry<String, Integer> entry : cart.entrySet()) {
                        String itemId = entry.getKey();
                        int quantity = entry.getValue();

                        pstmt = con.prepareStatement("SELECT price FROM menu_items WHERE item_id = ?");
                        pstmt.setString(1, itemId);
                        rs = pstmt.executeQuery();
                        if (rs.next()) {
                            totalPrice += rs.getDouble("price") * quantity;
                            totalItems += quantity;
                        }
                        rs.close();
                        pstmt.close();
                    }

                    // Step 2: Insert into orders table
                    pstmt = con.prepareStatement(
                        "INSERT INTO orders (customer_name, customer_email, total_amount, order_date) VALUES (?, ?, ?, CURRENT_TIMESTAMP)",
                        new String[] {"order_id"}
                    );
                    pstmt.setString(1, request.getParameter("name"));
                    pstmt.setString(2, request.getParameter("email"));
                    pstmt.setDouble(3, totalPrice);
                    pstmt.executeUpdate();

                    rs = pstmt.getGeneratedKeys();
                    if (rs.next()) {
                        orderId = rs.getString(1);
                    }
                    rs.close();
                    pstmt.close();

                    // Step 3: Insert order details
                    for (Map.Entry<String, Integer> entry : cart.entrySet()) {
                        String itemId = entry.getKey();
                        int quantity = entry.getValue();

                        pstmt = con.prepareStatement("SELECT price FROM menu_items WHERE item_id = ?");
                        pstmt.setString(1, itemId);
                        rs = pstmt.executeQuery();
                        double price = 0;
                        if (rs.next()) {
                            price = rs.getDouble("price");
                        }
                        rs.close();

                        pstmt = con.prepareStatement("INSERT INTO order_details (order_id, item_id, quantity, price) VALUES (?, ?, ?, ?)");
                        pstmt.setString(1, orderId);
                        pstmt.setString(2, itemId);
                        pstmt.setInt(3, quantity);
                        pstmt.setDouble(4, price);
                        pstmt.executeUpdate();
                        pstmt.close();
                    }

                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (pstmt != null) pstmt.close();
                        if (con != null) con.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        %>
        <div class="summary-row">
            <span><strong>Order ID:</strong> <%= orderId %></span>
        </div>
        <div class="summary-row">
            <strong>Total:</strong>
            <strong>$<%= String.format("%.2f", totalPrice) %></strong>
        </div>
    </div>

    <div class="customer-info">
        <h3>Customer Information</h3>
        <p><strong>Name:</strong> <%= request.getParameter("name") %></p>
        <p><strong>Email:</strong> <%= request.getParameter("email") %></p>
        <p><strong>Phone:</strong> <%= request.getParameter("phone") %></p>
        <p><strong>Address:</strong> <%= request.getParameter("address") %></p>
        <p><strong>Payment Method:</strong> <%= request.getParameter("payment_method") %></p>
        <%
            if ("mobile_banking".equals(request.getParameter("payment_method"))) {
        %>
        <p><strong>Mobile Banking Details:</strong></p>
        <p>bKash: <%= request.getParameter("bkash") %></p>
        <p>Nagad: <%= request.getParameter("nagad") %></p>
        <p>Rocket: <%= request.getParameter("rocket") %></p>
        <%
            }
        %>
    </div>

    <div class="empty-cart">
        <p>Your order has been successfully processed!</p>
        <a href="front.html" class="btn">Back to Home</a>
    </div>
</main>

<footer>
    <p>&copy; 2025 Cafe Di Shafiul | All Rights Reserved</p>
</footer>

</body>
</html>
