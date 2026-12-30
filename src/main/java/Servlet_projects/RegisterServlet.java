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

@WebServlet("/Register")
public class RegisterServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		
	
		String fullname=req.getParameter("fullname");//to fetch data from frontend
		String username=req.getParameter("username");
		String email=req.getParameter("Email");
		String pass=req.getParameter("password");
		
		try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con=DriverManager.
		getConnection("jdbc:mysql://localhost:3306/servlet_project","root","jiyajha@0912");
		
		Statement  st=con.createStatement();
		st.execute("insert into employee(Fullname,Username,Email,Password) "
				+ "values('"+fullname+"','"+username+"','"+email+"','"+pass+"')");
		
		out.println("<h1>Employee registered successfully...</h1>");
		}
		
		catch (Exception e) {
			e.printStackTrace();
		}
	}


}
