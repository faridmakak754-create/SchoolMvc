package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Student;
import model.StudentDao;

import java.io.IOException;

@WebServlet("/StudentLogin")
public class StudentLogin extends HttpServlet {
	
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		Student s= new Student();
		s.setStudent_email(request.getParameter("student_email"));
		s.setStudent_password(request.getParameter("student_password"));
		
		
		Student studentlogin=StudentDao.checkLogin(s);
		
		if(studentlogin !=null)
		{
			HttpSession session =request.getSession();
			session.setAttribute("student_id",studentlogin.getStudent_id());
			session.setAttribute("student_name", studentlogin.getStudent_name());
			response.sendRedirect("student_dashboard.jsp");
		}
		else {
			request.setAttribute("error","Invalid Email or Password / (Blocked by Admin)");
			  RequestDispatcher rd = request.getRequestDispatcher("student_login.jsp");
		        rd.forward(request, response);
				
		}
				
		}
		
	}


