package com.argument.retention;

import com.argument.retention.util.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

public class SubmittedArgumentServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String username = (String) session.getAttribute("username");
        List<Map<String, String>> arguments = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT title, content, created_at FROM arguments WHERE username = ?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, username);
                ResultSet rs = stmt.executeQuery();

                while (rs.next()) {
                    Map<String, String> argument = new HashMap<>();
                    argument.put("title", rs.getString("title"));
                    argument.put("content", rs.getString("content"));
                    argument.put("created_at", rs.getString("created_at"));
                    arguments.add(argument);
                }
            }
        } catch (SQLException e) {
            System.err.println("❌ Error fetching arguments for user: " + username);
            e.printStackTrace();
        }

        request.setAttribute("arguments", arguments);
        request.getRequestDispatcher("submitted_arguments.jsp").forward(request, response);
    }
}
