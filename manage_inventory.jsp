<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page language="java" %>
<%
    // Delete Inventory Item
    String deleteId = request.getParameter("deleteId");
    if (deleteId != null && !deleteId.trim().equals("")) {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
            PreparedStatement ps = con.prepareStatement("DELETE FROM inventory WHERE inventory_id = ?");
            ps.setInt(1, Integer.parseInt(deleteId));
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Delete Error: " + e.getMessage() + "</p>");
        }
    }

    // Add Inventory Item
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String itemName = request.getParameter("item_name");
        String quantity = request.getParameter("quantity");
        String unit = request.getParameter("unit");
        String reorderLevel = request.getParameter("reorder_level");

        if (itemName != null && !itemName.trim().isEmpty() &&
            quantity != null && !quantity.trim().isEmpty() &&
            unit != null && !unit.trim().isEmpty()) {

            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                PreparedStatement ps = con.prepareStatement("INSERT INTO inventory (item_name, quantity, unit, reorder_level) VALUES (?, ?, ?, ?)");
                ps.setString(1, itemName);
                ps.setDouble(2, Double.parseDouble(quantity));
                ps.setString(3, unit);
                if (reorderLevel == null || reorderLevel.trim().isEmpty()) {
                    ps.setNull(4, java.sql.Types.NUMERIC);
                } else {
                    ps.setDouble(4, Double.parseDouble(reorderLevel));
                }
                ps.executeUpdate();
                con.close();
            } catch (Exception e) {
                out.println("<p style='color:red;'>Insert Error: " + e.getMessage() + "</p>");
            }
        } else {
            out.println("<p style='color:red;'>All fields except reorder level are required.</p>");
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Inventory - Cafe Di Shafiul</title>
    <style>
         body {
            font-family: 'Arial', sans-serif;
            line-height: 1.6;
            color: #333;
            background: url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            padding-top: 80px;
        }

        header {
            position: fixed;
            width: 100%;
            top: 0;
            background-color: rgba(0,0,0,0.8);
            padding: 10px;
            color: white;
            z-index: 1000;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
            margin-left: 20px;
        }

        nav ul {
            list-style: none;
            padding: 0;
            margin: 0;
            text-align: right;
        }

        nav ul li {
            display: inline-block;
            margin-right: 20px;
        }

        nav ul li a {
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        nav ul li a:hover {
            background-color: #28a745;
        }

        h2 {
            text-align: center;
            color: white;
            margin-top: 100px;
        }

        form {
            margin: auto;
            margin-top: 20px;
            background-color: white;
            max-width: 600px;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        form input {
            padding: 10px;
            margin: 8px 0;
            width: 100%;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        form button {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 10px;
            width: 100%;
            border-radius: 5px;
            cursor: pointer;
        }

        table {
            width: 90%;
            margin: 30px auto;
            background-color: white;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background-color: #333;
            color: white;
        }

        .delete-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 7px 15px;
            border-radius: 5px;
            cursor: pointer;
        }

        .delete-btn:hover {
            background-color: #c82333;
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
            <li><a href="admin_login.jsp">Admin Login</a></li>
            <li><a href="contact.jsp">Contact</a></li>
        </ul>
    </nav>
</header>

<h2>Manage Inventory</h2>

<!-- Add Inventory Form -->
<form method="post">
    <input type="text" name="item_name" placeholder="Item Name" required />
    <input type="number" step="0.01" name="quantity" placeholder="Quantity" required />
    <input type="text" name="unit" placeholder="Unit (e.g. kg, L, pcs)" required />
    <input type="number" step="0.01" name="reorder_level" placeholder="Reorder Level (optional)" />
    <button type="submit">Add Inventory Item</button>
</form>

<!-- Inventory Table -->
<table>
    <tr>
        <th>ID</th>
        <th>Item Name</th>
        <th>Quantity</th>
        <th>Unit</th>
        <th>Reorder Level</th>
        <th>Last Updated</th>
        <th>Action</th>
    </tr>
<%
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM inventory ORDER BY inventory_id DESC");

        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("inventory_id") %></td>
        <td><%= rs.getString("item_name") %></td>
        <td><%= rs.getDouble("quantity") %></td>
        <td><%= rs.getString("unit") %></td>
        <td><%= rs.getObject("reorder_level") == null ? "N/A" : rs.getDouble("reorder_level") %></td>
        <td><%= rs.getTimestamp("last_updated") %></td>
        <td>
            <form method="post" style="display:inline;">
                <input type="hidden" name="deleteId" value="<%= rs.getInt("inventory_id") %>"/>
                <button type="submit" class="delete-btn" onclick="return confirm('Are you sure you want to delete this item?');">Delete</button>
            </form>
        </td>
    </tr>
<%
        }
        rs.close();
        stmt.close();
        con.close();
    } catch (Exception e) {
        out.println("<p style='color:red;'>Display Error: " + e.getMessage() + "</p>");
    }
%>
</table>
</body>
</html>
