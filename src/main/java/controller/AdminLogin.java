package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Admin;
import model.AdminDao;

import java.io.IOException;


@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		Admin a=new Admin();
		a.setAdmin_email(request.getParameter("admin_email"));
		a.setAdmin_password(request.getParameter("admin_password"));
		
		Admin adminlogin=AdminDao.checkLogin(a);
		if(adminlogin !=null) {
			HttpSession session=request.getSession();
			session.setAttribute("admin_id", adminlogin.getAdmin_id());
			session.setAttribute("admin_name", adminlogin.getAdmin_name());
			response.sendRedirect("AdminDashboard");
		}
		else {
			request.setAttribute("error", "Invalid Email or Password");
			RequestDispatcher rd=request.getRequestDispatcher("adminlogin.jsp");
			rd.forward(request, response);
		}
		
	}

}
