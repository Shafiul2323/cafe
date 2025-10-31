<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Payments - Cafe Di Shafiul</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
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
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: white;
        }
        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }
        th {
            background-color: #333;
            color: white;
        }
        .status-pending {
            color: orange;
        }
        .status-completed {
            color: green;
        }
        .status-failed {
            color: red;
        }
    </style>
</head>
<body>

<header>
    <h1>Manage Payments</h1>
</header>

<nav>
    <ul>
        <li><a href="front.html">Dashboard</a></li>
        <li><a href="admin_dashboard.jsp">Back to Admin Panel</a></li>
        <li><a href="logout.jsp">Logout</a></li>
    </ul>
</nav>

<div class="container">
    <h2>Payments Records</h2>
    <table>
        <tr>
            <th>Payment ID</th>
            <th>Order ID</th>
            <th>Amount</th>
            <th>Method</th>
            <th>Date</th>
            <th>Transaction ID</th>
            <th>Status</th>
        </tr>
        <%
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM payments ORDER BY payment_date DESC");

                while (rs.next()) {
                    String status = rs.getString("status");
                    String statusClass = "status-pending"; // Default status class
                    if ("completed".equalsIgnoreCase(status)) {
                        statusClass = "status-completed";
                    } else if ("failed".equalsIgnoreCase(status)) {
                        statusClass = "status-failed";
                    }
        %>
        <tr>
            <td><%= rs.getInt("payment_id") %></td>
            <td><%= rs.getInt("order_id") %></td>
            <td><%= rs.getDouble("amount") %></td>
            <td><%= rs.getString("payment_method") %></td>
            <td><%= rs.getTimestamp("payment_date") %></td>
            <td><%= rs.getString("transaction_id") != null ? rs.getString("transaction_id") : "N/A" %></td>
            <td class="<%= statusClass %>"><%= rs.getString("status") %></td>
        </tr>
        <%
                }
                rs.close();
                stmt.close();
                con.close();
            } catch (Exception e) {
                out.println("<p style='color:red;'>Error fetching payments: " + e.getMessage() + "</p>");
            }
        %>
    </table>
</div>

</body>
</html>
