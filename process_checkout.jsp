<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout Process - Cafe Di Shafiul</title>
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

        .checkout-summary, .customer-info {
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

        /* Styling for payment options input fields */
        #payment-options input {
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

        #payment-options input:focus {
            border-color: #4caf50;
            outline: none;
            background-color: #fff;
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
        <h2>Order Confirmation</h2>
    </div>

    <div class="checkout-summary">
        <h3>Order Summary</h3>
        <%
            Connection con = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;

            double totalPrice = 0;
            int totalItems = 0;
            Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");

            if (cart != null && !cart.isEmpty()) {
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");

                    for (Map.Entry<String, Integer> entry : cart.entrySet()) {
                        String cartItemId = entry.getKey();
                        int quantity = entry.getValue();

                        pstmt = con.prepareStatement("SELECT item_id, item_name, price FROM menu_items WHERE item_id = ?");
                        pstmt.setString(1, cartItemId);
                        rs = pstmt.executeQuery();

                        if (rs.next()) {
                            double price = rs.getDouble("price");
                            totalPrice += price * quantity;
                            totalItems += quantity;
        %>
        <div class="summary-row">
            <span><%= rs.getString("item_name") %> x <%= quantity %></span>
            <span>$<%= String.format("%.2f", price * quantity) %></span>
        </div>
        <%
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (con != null) con.close();
                }
            }
        %>
        <div class="summary-row">
            <strong>Total:</strong>
            <strong>$<%= String.format("%.2f", totalPrice) %></strong>
        </div>
    </div>

    <div class="customer-info">
        <h3>Customer Information</h3>
        <form action="finalize_order.jsp" method="POST">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" required value="<%= request.getParameter("name") %>"><br><br>

            <label for="email">Email</label>
            <input type="email" id="email" name="email" required value="<%= request.getParameter("email") %>"><br><br>

            <label for="phone">Phone Number</label>
            <input type="text" id="phone" name="phone" value="<%= request.getParameter("phone") %>"><br><br>

            <label for="address">Shipping Address</label>
            <textarea id="address" name="address" required><%= request.getParameter("address") %></textarea><br><br>

            <label for="payment-method">Payment Method</label>
            <select id="payment-method" name="payment_method" required>
                <option value="cash" <%= request.getParameter("payment_method").equals("cash") ? "selected" : "" %>>Cash</option>
                <option value="card" <%= request.getParameter("payment_method").equals("card") ? "selected" : "" %>>Card</option>
                <option value="mobile_banking" <%= request.getParameter("payment_method").equals("mobile_banking") ? "selected" : "" %>>Mobile Banking</option>
            </select><br><br>

            <div id="payment-options" class="payment-options" style="display:<%= request.getParameter("payment_method").equals("mobile_banking") ? "block" : "none" %>">
                <label for="bkash">bKash Number</label>
                <input type="text" id="bkash" name="bkash" value="<%= request.getParameter("bkash") %>"><br><br>

                <label for="nagad">Nagad Number</label>
                <input type="text" id="nagad" name="nagad" value="<%= request.getParameter("nagad") %>"><br><br>

                <label for="rocket">Rocket Number</label>
                <input type="text" id="rocket" name="rocket" value="<%= request.getParameter("rocket") %>"><br><br>
            </div>

            <input type="submit" value="Complete Order" class="btn">
        </form>
    </div>
</main>

<footer>
    <p>&copy; 2025 Cafe Di Shafiul | All Rights Reserved</p>
</footer>

</body>
</html>
