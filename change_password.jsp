<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Change Password - Cafe Di Shafiul</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }
        .change-password-container {
            max-width: 400px;
            margin: 100px auto;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        label {
            font-size: 16px;
            margin-bottom: 5px;
            display: block;
        }
        input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }
        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background-color: #ff9800;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        input[type="submit"]:hover {
            background-color: #e68900;
        }
    </style>
</head>
<body>

<%
    // Check if admin is logged in
    String admin = (String) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }

    String currentPassword = request.getParameter("current_password");
    String newPassword = request.getParameter("new_password");
    String confirmPassword = request.getParameter("confirm_password");
    String message = "";
    
    if (currentPassword != null && newPassword != null && confirmPassword != null) {
        if (!newPassword.equals(confirmPassword)) {
            message = "New password and confirm password do not match!";
        } else {
            Connection con = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "Shafi2323");

                String sql = "SELECT password FROM users WHERE username = ?";
                pstmt = con.prepareStatement(sql);
                pstmt.setString(1, admin);
                rs = pstmt.executeQuery();

                if (rs.next() && rs.getString("password").equals(currentPassword)) {
                    String updateSQL = "UPDATE users SET password = ? WHERE username = ?";
                    pstmt = con.prepareStatement(updateSQL);
                    pstmt.setString(1, newPassword);
                    pstmt.setString(2, admin);
                    pstmt.executeUpdate();
                    message = "Password updated successfully!";
                } else {
                    message = "Current password is incorrect!";
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            }
        }
    }
%>

    <div class="change-password-container">
        <h2>Change Password</h2>
        
        <form method="post">
            <label for="current_password">Current Password:</label>
            <input type="password" id="current_password" name="current_password" required>

            <label for="new_password">New Password:</label>
            <input type="password" id="new_password" name="new_password" required>

            <label for="confirm_password">Confirm Password:</label>
            <input type="password" id="confirm_password" name="confirm_password" required>

            <input type="submit" value="Change Password">
        </form>

        <% if (!message.isEmpty()) { %>
            <p><%= message %></p>
        <% } %>
    </div>

</body>
</html>
