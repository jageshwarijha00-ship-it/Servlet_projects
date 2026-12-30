package Servlet_projects;

import java.io.IOException;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

import  javax.servlet.annotation.WebServlet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import  javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Delete")
public class DeleteServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		String username=req.getParameter("username");
		
		
		try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con=DriverManager.
		getConnection("jdbc:mysql://localhost:3306/servlet_project","root","jiyajha@0912");
		
		Statement  st=con.createStatement();
		st.execute("DELETE FROM employee WHERE username='"+username+"' ");
		out.println("<h1>Employee deleted successfully...</h1>");
		}
		
		catch (Exception e) {
			e.printStackTrace();
		}
	}


}
