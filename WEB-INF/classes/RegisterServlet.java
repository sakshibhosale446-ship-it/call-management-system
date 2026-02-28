import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = "USER";   // default role

        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // DB connection
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3308/contact_management",
                "root",
                "mysql@123"
            );

            // Insert user
            String sql = "INSERT INTO users (username, password, role) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role);

            ps.executeUpdate();

            con.close();

            // Redirect to login
            response.sendRedirect("login.html");

        } catch (SQLIntegrityConstraintViolationException e) {
            // Username already exists
            response.getWriter().println("Username already exists!");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Registration failed!");
        }
    }
}
