<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add to Cart - Cafe Di Shafiul</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Arial', sans-serif;
            /* background-color: burlywood; */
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
        .logo { font-size: 24px; font-weight: bold; color: greenyellow; }
        nav ul { display: flex; list-style: none; gap: 20px; }
        nav ul li a { color: white; text-decoration: none; font-size: 16px; padding: 8px 12px; border-radius: 4px; transition: all 0.3s ease; }
        nav ul li a:hover { background-color: rgba(255,255,255,0.1); }
        footer { background-color: #2c3e50; color: white; text-align: center; padding: 20px; margin-top: 50px; }
        
        /* New styles for cart functionality */
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: rgba(44, 62, 80, 0.9);
            border-radius: 8px;
            box-shadow: 0 0 20px rgba(0,0,0,0.5);
        }
        .cart-header {
            text-align: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        .alert {
            background-color: #27ae60;
            padding: 15px;
            border-radius: 4px;
            margin-bottom: 20px;
            text-align: center;
        }
        .cart-items {
            margin: 20px 0;
        }
        .cart-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px;
            border-bottom: 1px solid #34495e;
        }
        .item-info {
            flex: 2;
        }
        .item-controls {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .quantity-btn {
            background-color: #3498db;
            color: white;
            border: none;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            cursor: pointer;
            font-size: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .quantity-btn:hover {
            background-color: #2980b9;
        }
        .quantity {
            font-size: 18px;
            min-width: 30px;
            text-align: center;
        }
        .remove-btn {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 4px;
            cursor: pointer;
        }
        .remove-btn:hover {
            background-color: #c0392b;
        }
        .price {
            flex: 1;
            text-align: right;
            font-weight: bold;
        }
        .total {
            text-align: right;
            font-size: 20px;
            margin-top: 20px;
            padding-top: 10px;
            border-top: 1px solid #eee;
        }
        .btn {
            display: inline-block;
            background-color: #3498db;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 4px;
            margin: 10px 5px;
            transition: background-color 0.3s;
        }
        .btn:hover {
            background-color: #2980b9;
        }
        .text-center {
            text-align: center;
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
    <div class="cart-header">
        <h2>Item Added to Cart</h2>
    </div>

    <%
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String itemId = request.getParameter("item_id");

        try {
            // Establish database connection
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");

            // Get the item details from the database
            pstmt = con.prepareStatement("SELECT item_id, item_name, price FROM menu_items WHERE item_id = ?");
            pstmt.setString(1, itemId);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                String itemName = rs.getString("item_name");
                double price = rs.getDouble("price");

                // Check if cart already exists in session
                Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");

                // If cart is null, initialize a new cart
                if (cart == null) {
                    cart = new HashMap<>();
                }

                // Update the quantity of the item or add a new item
                cart.put(itemId, cart.getOrDefault(itemId, 0) + 1);

                // Save the updated cart back to the session
                session.setAttribute("cart", cart);
    %>
                <div class="alert">
                    <p><%= itemName %> has been added to your cart. Price: ৳<%= price %></p>
                </div>
    <%
            } else {
    %>
                <div class="alert">
                    <p>Item not found!</p>
                </div>
    <%
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    %>

    <div class="cart-items">
        <%
            Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
            double total = 0;
            
            if (cart != null && !cart.isEmpty()) {
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                    
                    for (Map.Entry<String, Integer> entry : cart.entrySet()) {
                        String cartItemId = entry.getKey();
                        int quantity = entry.getValue();
                        
                        pstmt = con.prepareStatement("SELECT item_name, price FROM menu_items WHERE item_id = ?");
                        pstmt.setString(1, cartItemId);
                        rs = pstmt.executeQuery();
                        
                        if (rs.next()) {
                            String cartItemName = rs.getString("item_name");
                            double cartItemPrice = rs.getDouble("price");
                            double itemTotal = cartItemPrice * quantity;
                            total += itemTotal;
        %>
                            <div class="cart-item">
                                <div class="item-info">
                                    <h3><%= cartItemName %></h3>
                                    <p>৳<%= cartItemPrice %> each</p>
                                </div>
                                <div class="item-controls">
                                    <form action="update_cart.jsp" method="post" style="display:inline;">
                                        <input type="hidden" name="item_id" value="<%= cartItemId %>">
                                        <input type="hidden" name="action" value="decrease">
                                        <button type="submit" class="quantity-btn">-</button>
                                    </form>
                                    <span class="quantity"><%= quantity %></span>
                                    <form action="update_cart.jsp" method="post" style="display:inline;">
                                        <input type="hidden" name="item_id" value="<%= cartItemId %>">
                                        <input type="hidden" name="action" value="increase">
                                        <button type="submit" class="quantity-btn">+</button>
                                    </form>
                                    <form action="update_cart.jsp" method="post" style="display:inline;">
                                        <input type="hidden" name="item_id" value="<%= cartItemId %>">
                                        <input type="hidden" name="action" value="remove">
                                        <button type="submit" class="remove-btn">Remove</button>
                                    </form>
                                </div>
                                <div class="price">৳<%= String.format("%.2f", itemTotal) %></div>
                            </div>
        <%
                        }
                        if (rs != null) rs.close();
                        if (pstmt != null) pstmt.close();
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    try {
                        if (con != null) con.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            } else {
        %>
                <p>Your cart is empty</p>
        <%
            }
        %>
    </div>

    <div class="total">
        <strong>Total: ৳<%= String.format("%.2f", total) %></strong>
    </div>

    <div class="text-center">
        <a href="menu.jsp" class="btn">Continue Shopping</a>
        <a href="checkout.jsp" class="btn">Go to Cart</a>
    </div>
</main>

<footer>
    <p>&copy; 2025 Cafe Di Shafiul | All Rights Reserved</p>
</footer>

</body>
</html>