package com.argument.retention;

import com.argument.retention.util.DBUtil;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Basic validation
        if (username == null || username.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Username and password are required.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, username);
                stmt.setString(2, password); // Note: Use hashing for production apps

                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        // Store session attributes
                        HttpSession session = request.getSession();
                        session.setAttribute("username", rs.getString("username")); // ✅ This is critical
                        session.setAttribute("userId", rs.getInt("id"));
                        session.setAttribute("userEmail", rs.getString("email"));

                        // Debugging print (optional)
                        System.out.println("Login successful: " + username);

                        // Redirect to argument submission page
                        response.sendRedirect("submit_argument.jsp");
                    } else {
                        request.setAttribute("error", "Invalid username or password.");
                        request.getRequestDispatcher("login.jsp").forward(request, response);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error. Please try again later.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
