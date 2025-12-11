package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import moodel.Student;
import moodel.StudentDao;

import java.io.IOException;

@WebServlet("/StudentProfileServlet")
public class StudentProfileServlet extends HttpServlet {
	
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	      HttpSession session = request.getSession(false);

	        if (session == null || session.getAttribute("student_id") == null) {
	            response.sendRedirect("student_login.jsp");
	            return;
	        }

	        int studentId = (int) session.getAttribute("student_id");

	        Student s = new Student();
	        s.setStudent_id(studentId);

	        Student profile = StudentDao.studentProfile(s);

	        request.setAttribute("student", profile);   
	        request.getRequestDispatcher("student_profile.jsp")
	               .forward(request, response);
	    }
	}