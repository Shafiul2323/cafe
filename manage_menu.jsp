<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page language="java" %>
<%
    // Delete Menu Item Logic
    String deleteId = request.getParameter("deleteId");
    if (deleteId != null && !deleteId.trim().equals("")) {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
            PreparedStatement ps = con.prepareStatement("DELETE FROM menu_items WHERE item_id = ?");
            ps.setInt(1, Integer.parseInt(deleteId));
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            out.println("Delete Error: " + e.getMessage());
        }
    }

    // Add Menu Item Logic
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String itemName = request.getParameter("item_name");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String price = request.getParameter("price");
        String isAvailable = request.getParameter("is_available");
        String imageUrl = request.getParameter("image_url");

        if (itemName == null || itemName.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            price == null || price.trim().isEmpty()) {
            out.println("<p style='color:red;'>Error: Item Name, Category, and Price are required!</p>");
        } else {
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                PreparedStatement ps = con.prepareStatement("INSERT INTO menu_items (item_name, description, category, price, is_available, image_url) VALUES (?, ?, ?, ?, ?, ?)");
                ps.setString(1, itemName);
                ps.setString(2, description);
                ps.setString(3, category);
                ps.setDouble(4, Double.parseDouble(price));
                ps.setInt(5, isAvailable != null && !isAvailable.isEmpty() ? Integer.parseInt(isAvailable) : 1);
                ps.setString(6, (imageUrl == null || imageUrl.trim().isEmpty()) ? "images/default_food.jpg" : imageUrl.trim());
                ps.executeUpdate();
                con.close();
            } catch (Exception e) {
                out.println("<p style='color:red;'>Insert Error: " + e.getMessage() + "</p>");
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Menu Items</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            line-height: 1.6;
            color: #333;
            background: url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
            background-size: cover;
            padding-top: 80px;
            margin: 0;
        }
        header {
            position: fixed;
            width: 100%;
            top: 0;
            left: 0;
            background-color: rgba(0, 0, 0, 0.7);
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
            font-size: 16px;
            padding: 10px 20px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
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
            margin-bottom: 30px;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            max-width: 700px;
            margin: auto;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        form input, form select, form textarea {
            padding: 10px;
            margin: 8px 5px;
            width: calc(100% - 30px);
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        form button {
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            float: right;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            margin-top: 20px;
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
                <li><a href="admin_login.jsp" class="btn">Admin Login</a></li>
                <li><a href="contact.jsp">Contact</a></li>
            </ul>
        </nav>
    </header>

    <h2>Manage Menu Items</h2>

    <form method="post">
        <input type="text" name="item_name" placeholder="Item Name" required />
        <textarea name="description" placeholder="Description"></textarea>
        <input type="text" name="category" placeholder="Category" required />
        <input type="number" step="0.01" name="price" placeholder="Price" required />
        <select name="is_available">
            <option value="1">Available</option>
            <option value="0">Not Available</option>
        </select>
        <input type="text" name="image_url" placeholder="Image Path (e.g. images/latte.jpg)" />
        <button type="submit">Add Menu Item</button>
    </form>

    <table>
        <tr>
            <th>Item ID</th><th>Item Name</th><th>Description</th><th>Category</th><th>Price</th><th>Availability</th><th>Created At</th><th>Image</th><th>Action</th>
        </tr>
        <%
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                stmt = con.createStatement();
                rs = stmt.executeQuery("SELECT * FROM menu_items");
                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("item_id") %></td>
            <td><%= rs.getString("item_name") %></td>
            <td><%= rs.getString("description") == null ? "N/A" : rs.getString("description") %></td>
            <td><%= rs.getString("category") %></td>
            <td><%= rs.getDouble("price") %></td>
            <td><%= rs.getInt("is_available") == 1 ? "Available" : "Not Available" %></td>
            <td><%= rs.getTimestamp("created_at") %></td>
            <td>
                <img src="<%= (rs.getString("image_url") != null && !rs.getString("image_url").trim().isEmpty()) ? rs.getString("image_url") : "images/default_food.jpg" %>" alt="Food Image" style="width: 80px; height: 60px; object-fit: cover;" />
            </td>
            <td>
                <form method="post" style="display:inline;">
                    <input type="hidden" name="deleteId" value="<%= rs.getInt("item_id") %>"/>
                    <button type="submit" class="delete-btn" onclick="return confirm('Are you sure you want to delete this item?');">Delete</button>
                </form>
            </td>
        </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<p style='color:red;'>Display Error: " + e.getMessage() + "</p>");
            } finally {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (con != null) con.close();
            }
        %>
    </table>
</body>
</html>
