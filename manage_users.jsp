<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page language="java" %>
<%
    // Delete User Logic
    String deleteId = request.getParameter("deleteId");
    if (deleteId != null && !deleteId.trim().equals("")) {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
            PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE user_id = ?");
            ps.setInt(1, Integer.parseInt(deleteId));
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            out.println("Delete Error: " + e.getMessage());
        }
    }

    // Add User Logic
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String full_name = request.getParameter("full_name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");

        // Validate input to prevent NULL insertion errors
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            full_name == null || full_name.trim().isEmpty() ||
            role == null || role.trim().isEmpty()) {
            out.println("<p style='color:red;'>Error: Username, Password, Full Name, and Role are required!</p>");
        } else {
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                PreparedStatement ps = con.prepareStatement("INSERT INTO users (username, password, full_name, email, phone, role) VALUES (?, ?, ?, ?, ?, ?)");
                ps.setString(1, username);
                ps.setString(2, password);
                ps.setString(3, full_name);
                ps.setString(4, (email == null || email.trim().isEmpty()) ? null : email);
                ps.setString(5, (phone == null || phone.trim().isEmpty()) ? null : phone);
                ps.setString(6, role);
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
    <title>Manage Users</title>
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

        form input, form select {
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

    <h2>Manage Users</h2>

    <!-- Add User Form -->
    <form method="post">
        <input type="text" name="username" placeholder="Username" required />
        <input type="password" name="password" placeholder="Password" required />
        <input type="text" name="full_name" placeholder="Full Name" required />
        <input type="email" name="email" placeholder="Email" />
        <input type="text" name="phone" placeholder="Phone" />
        <select name="role" required>
            <option value="">Select Role</option>
            <option value="admin">Admin</option>
            <option value="staff">Staff</option>
        </select>
        <button type="submit" style="width: calc(100% - 30px); padding: 10px 20px; background-color: #28a745; color: white; border: none; border-radius: 5px; cursor: pointer;">Add User</button>
    </form>

    <!-- User Table -->
    <table>
        <tr>
            <th>User ID</th><th>Username</th><th>Full Name</th><th>Email</th><th>Phone</th><th>Role</th><th>Created At</th><th>Action</th>
        </tr>
        <%
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");
                stmt = con.createStatement();
                rs = stmt.executeQuery("SELECT * FROM users");

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("user_id") %></td>
            <td><%= rs.getString("username") %></td>
            <td><%= rs.getString("full_name") %></td>
            <td><%= rs.getString("email") == null ? "N/A" : rs.getString("email") %></td>
            <td><%= rs.getString("phone") == null ? "N/A" : rs.getString("phone") %></td>
            <td><%= rs.getString("role") %></td>
            <td><%= rs.getTimestamp("created_at") %></td>
            <td>
                <form method="post" style="display:inline;">
                    <input type="hidden" name="deleteId" value="<%= rs.getInt("user_id") %>"/>
                    <button type="submit" class="delete-btn" onclick="return confirm('Are you sure you want to delete this user?');">Delete</button>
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
