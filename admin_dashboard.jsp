<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Cafe Di Shafiul</title>
    <style>
        /* Add some styles here for the dashboard */
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80'); /* Replace with your image path */
            background-size: cover;
            background-position: center;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: rgba(51, 51, 51, 0.8);
            color: white;
            padding: 20px;
            text-align: center;
        }
        nav ul {
            list-style: none;
            display: flex;
            justify-content: center;
            margin: 20px 0;
        }
        nav ul li {
            margin: 0 20px;
        }
        nav ul li a {
            text-decoration: none;
            color: green;
            font-size: 25px;
            transition: 0.3s;
        }
        nav ul li a:hover {
            color: #ff9800;
        }
        .container {
            margin: 30px auto;
            max-width: 1200px;
            background: rgba(255, 255, 255, 0.9);
            padding: 20px;
            border-radius: 8px;
        }
        .overview {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .overview h3 {
            font-size: 20px;
            margin-bottom: 10px;
        }
        .btn {
            padding: 10px 20px;
            background-color: #ff9800;
            color: white;
            border: none;
            cursor: pointer;
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        .btn:hover {
            background-color: #e68900;
        }
    </style>
</head>
<body>

    <!-- Header -->
    <header>
        <h1>Admin Dashboard</h1>
    </header>

    <!-- Navigation -->
    <nav>
        <ul>
            <li><a href="front.html">Dashboard</a></li>
            <li><a href="manage_payments.jsp">Manage Payments</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <!-- Dashboard Container -->
    <div class="container">
        <h2>Dashboard Overview</h2>

        <!-- User Count -->
        <div class="overview">
            <div>
                <h3>Total Users</h3>
                <% 
                    int userCount = 0;
                    try (Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                         Statement stmt = con.createStatement();
                         ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM users")) {
                        if (rs.next()) {
                            userCount = rs.getInt(1);
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                <p>Total Users: <%= userCount %></p>
            </div>
            <a href="manage_users.jsp" class="btn">Manage Users</a>
        </div>

        <!-- Menu Items Count -->
        <div class="overview">
            <div>
                <h3>Total Menu Items</h3>
                <% 
                    int menuCount = 0;
                    try (Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                         Statement stmt = con.createStatement();
                         ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM menu_items")) {
                        if (rs.next()) {
                            menuCount = rs.getInt(1);
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                <p>Total Menu Items: <%= menuCount %></p>
            </div>
            <a href="manage_menu.jsp" class="btn">Manage Menu</a>
        </div>

        <!-- Order Count -->
        <div class="overview">
            <div>
                <h3>Total Orders</h3>
                <% 
                    int orderCount = 0;
                    try (Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                         Statement stmt = con.createStatement();
                         ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM orders")) {
                        if (rs.next()) {
                            orderCount = rs.getInt(1);
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                <p>Total Orders: <%= orderCount %></p>
            </div>
            <a href="manage_order.jsp" class="btn">Manage Orders</a>
        </div>

        <!-- Inventory Count -->
        <div class="overview">
            <div>
                <h3>Total Inventory Items</h3>
                <% 
                    int inventoryCount = 0;
                    try (Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                         Statement stmt = con.createStatement();
                         ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM inventory")) {
                        if (rs.next()) {
                            inventoryCount = rs.getInt(1);
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                <p>Total Inventory Items: <%= inventoryCount %></p>
            </div>
            <a href="manage_inventory.jsp" class="btn">Manage Inventory</a>
        </div>
    </div>

</body>
</html>
