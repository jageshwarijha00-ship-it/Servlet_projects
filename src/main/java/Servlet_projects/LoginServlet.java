package Servlet_projects;

import java.io.IOException;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.sql.ResultSet;

import  javax.servlet.annotation.WebServlet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import  javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		
	
	    String username=req.getParameter("username");
		
		String pass=req.getParameter("password");
		
		try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con=DriverManager.
		getConnection("jdbc:mysql://localhost:3306/servlet_project","root","jiyajha@0912");
		
		Statement st = con.createStatement();

		ResultSet set = st.executeQuery(
		    "select * from employee where username='" + username +
		    "' AND password='" + pass + "'"
		);
		
		if(set.next())
		resp.sendRedirect("Welcome.jsp");	
		//out.println("<h1>employee logged in successfully...</h1>");
		else {
			out.println("<h1>invalid username and password</h1>");
		}
		}
		
		catch (Exception e) {
			e.printStackTrace();
		}
	}


}

