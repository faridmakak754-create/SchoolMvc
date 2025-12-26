package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Admin;
import model.AdminDao;

import java.io.IOException;


@WebServlet("/AdminRegister")
public class AdminRegister extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		Admin a=new Admin();
		a.setAdmin_name(request.getParameter("admin_name"));
		a.setAdmin_email(request.getParameter("admin_email"));
		a.setAdmin_phone(request.getParameter("admin_phone"));
		a.setAdmin_address(request.getParameter("admin_address"));
		a.setAdmin_password(request.getParameter("admin_password"));
		
		boolean registered=AdminDao.save(a);
		if(registered) {
			response.sendRedirect("adminlogin.jsp");
		}
		else {
			response.sendRedirect("adminregister.jsp");
		}
	}

}
