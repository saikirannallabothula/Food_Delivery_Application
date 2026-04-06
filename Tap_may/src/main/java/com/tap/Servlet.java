package com.tap;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.UUID;

import com.raju.DAOImpl.UserDAOImpl;
import com.raju.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class Servlet extends HttpServlet {

	private PrintWriter pen;
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String name = req.getParameter("name");
		String userName = req.getParameter("username");
		String password = req.getParameter("password");
		String email = req.getParameter("email");
		long phone =Long.parseLong(req.getParameter("phone"));
		String address = req.getParameter("address");
		String role = req.getParameter("role");

		UserDAOImpl udi = new UserDAOImpl();
		resp.setContentType("text/html");

		User user = new User(name, userName, password, email, phone, address,  role, null, null);
		int res = udi.addUser(user);

		pen = resp.getWriter();

		if(res==1)
		{
			pen.println("Hey, "+name+" Registration Successful Now Login");
			RequestDispatcher rd = req.getRequestDispatcher("userLogin.html");
			rd.forward(req, resp);
		}
		else
		{
			pen.println("Something went Wrong");
		}








	}



}
