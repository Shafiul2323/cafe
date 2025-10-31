<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - Cafe Di Shafiul</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #333;
            color: white;
            padding: 20px;
            text-align: center;
        }
        .container {
            padding: 20px;
            max-width: 400px;
            margin: 0 auto;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
        }
        .error {
            color: red;
            font-size: 14px;
        }
        input[type="text"], input[type="password"], input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }
        input[type="submit"] {
            background-color: #ff9800;
            color: white;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #e68900;
        }
        .change-password-link {
            text-align: center;
            margin-top: 10px;
        }
        .change-password-link a {
            color: #ff9800;
            text-decoration: none;
        }
        .change-password-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<%
    // Handle login request
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String message = "";

    if (username != null && password != null) {
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");

            String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                String role = rs.getString("role");
                if ("admin".equals(role)) {
                    session.setAttribute("admin", username);
                    response.sendRedirect("admin_dashboard.jsp");
                    return;
                } else {
                    message = "Only admin users can log in.";
                }
            } else {
                message = "Invalid username or password.";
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

<!-- Header -->
<header>
    <h1>Admin Login</h1>
</header>

<div class="container">
    <h2>Login</h2>
    <form method="post">
        <label for="username">Username:</label>
        <input type="text" id="username" name="username" required>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required>

        <input type="submit" value="Login">
    </form>

    <% if (!message.isEmpty()) { %>
        <p class="error"><%= message %></p>
    <% } %>

    <!-- Change Password Link -->
    <div class="change-password-link">
        <a href="change_password.jsp">Forgot Password? Change Password</a>
    </div>
    <section class="hero">
        <a href="front.html" class="btn">Back to home</a>
    </section>
    
    <style>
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
    
</div>

</body>
</html>
