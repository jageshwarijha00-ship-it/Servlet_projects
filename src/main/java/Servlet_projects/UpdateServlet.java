package Servlet_projects;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Update")
public class UpdateServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String updateType = request.getParameter("updateType");
        String newValue = request.getParameter("newValue");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/servlet_project", "root", "jiyajha@0912"
            );

            if (username == null || username.trim().isEmpty()
                    || newValue == null || newValue.trim().isEmpty()) {

                out.println("<h2>Please enter all required details.</h2>");
                con.close();
                return;
            }

            String query = "";

            // YAHAN LAGANE HAIN PLACEHOLDERS (?)
            if (updateType.equals("name")) {
                query = "UPDATE employee SET Fullname = ? WHERE Username = ?";
            } else if (updateType.equals("email")) {
                query = "UPDATE employee SET Email = ? WHERE Username = ?";
            } else if (updateType.equals("password")) {
                query = "UPDATE employee SET Password = ? WHERE Username = ?";
            } else {
                out.println("<h2>Invalid update option!</h2>");
                con.close();
                return;
            }

            PreparedStatement ps = con.prepareStatement(query);

            // Pehla '?' (newValue) aur dusra '?' (username) yahan set hoga
            ps.setString(1, newValue);
            ps.setString(2, username);

            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<h2>Record Updated Successfully!</h2>");
            } else {
                out.println("<h2>User Not Found!</h2>");
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            out.println("<h2>Error: " + e.getMessage() + "</h2>");
            e.printStackTrace();
        }
    }
}
