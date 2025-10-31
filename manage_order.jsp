<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page language="java" %>

<%
    // Delete Order Logic
    String deleteId = request.getParameter("deleteId");
    if (deleteId != null && !deleteId.trim().equals("")) {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
            PreparedStatement ps = con.prepareStatement("DELETE FROM orders WHERE order_id = ?");
            ps.setInt(1, Integer.parseInt(deleteId));
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Delete Error: " + e.getMessage() + "</p>");
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Orders - Cafe Di Shafiul</title>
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
            left: 0;
            background-color: rgba(0, 0, 0, 0.8);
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

        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background-color: white;
            margin-top: 30px;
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

        .hero {
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 30px 0;
        }

        .btn {
            padding: 12px 25px;
            background-color: #ff9800;
            color: white;
            text-decoration: none;
            font-size: 18px;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .btn:hover {
            background-color: #e68900;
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

<h2>Manage Orders</h2>

<table border="1" cellpadding="10" cellspacing="0">
    <tr style="background-color: #f2f2f2;">
        <th>Order ID</th>
        <th>Customer Name</th>
        <th>Customer Email</th>
        <th>Table No.</th>
        <th>Status</th>
        <th>Total Amount</th>
        <th>Order Date</th>
        <th>Items Ordered</th>
    </tr>

<%
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery(
            "SELECT order_id, customer_name, customer_email, table_number, status, total_amount, order_date FROM orders ORDER BY order_date DESC"
        );

        while (rs.next()) {
            int orderId = rs.getInt("order_id");
%>
    <tr>
        <td><%= orderId %></td>
        <td><%= rs.getString("customer_name") %></td>
        <td><%= rs.getString("customer_email") %></td>
        <td><%= rs.getString("table_number") != null ? rs.getString("table_number") : "N/A" %></td>
        <td><%= rs.getString("status") %></td>
        <td>$<%= String.format("%.2f", rs.getDouble("total_amount")) %></td>
        <td><%= rs.getTimestamp("order_date") %></td>
        <td>
            <ul>
<%
            // Fetch ordered items for this order
            PreparedStatement itemStmt = con.prepareStatement(
                "SELECT mi.item_name, od.quantity FROM order_details od JOIN menu_items mi ON od.item_id = mi.item_id WHERE od.order_id = ?"
            );
            itemStmt.setInt(1, orderId);
            ResultSet itemRs = itemStmt.executeQuery();

            while (itemRs.next()) {
%>
                <li><%= itemRs.getString("item_name") %> (Qty: <%= itemRs.getInt("quantity") %>)</li>
<%
            }

            itemRs.close();
            itemStmt.close();
%>
            </ul>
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



<!-- Back Button Section -->
<section class="hero">
    <a href="front.html" class="btn">Back to home</a>
</section>

</body>
</html>
