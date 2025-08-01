package com.argument.retention;

import com.argument.retention.util.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class SubmitArgumentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String username = (String) session.getAttribute("username");
        String title = request.getParameter("title");
        String content = request.getParameter("content");

        System.out.println("SubmitArgumentServlet: username=" + username);
        System.out.println("Title: " + title);
        System.out.println("Content: " + content);

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "INSERT INTO arguments (username, title, content, created_at) VALUES (?, ?, ?, NOW())";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, username);
                stmt.setString(2, title);
                stmt.setString(3, content);
                int rows = stmt.executeUpdate();

                if (rows > 0) {
                    System.out.println("✅ Argument inserted into database.");
                } else {
                    System.out.println("⚠️ Failed to insert argument.");
                }
            }
        } catch (SQLException e) {
            System.err.println("❌ Database insertion failed:");
            e.printStackTrace();
        }

        // Redirect to show arguments
        response.sendRedirect("submittedArguments");
    }
}
