package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Student;
import model.StudentDao;

import java.io.IOException;


@WebServlet("/StudentUpdateServlet")
public class StudentUpdateServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		Student s = new Student();

	    String id = request.getParameter("student_id");

	    if (id == null || id.isEmpty()) {
	        response.getWriter().println("Student ID missing");
	        return;
	    }

	    int studentId = Integer.parseInt(id);
	    s.setStudent_id(studentId);

		
		s.setStudent_name(request.getParameter("student_name"));
		s.setStudent_email(request.getParameter("student_email"));
		s.setStudent_phone(request.getParameter("student_phone"));
		s.setStudent_standard(request.getParameter("student_standard"));
		s.setStudent_address(request.getParameter("student_address"));
		
		boolean updated=StudentDao.updateStudent(s);
		if(updated) {
			response.sendRedirect("ViewStudent");
		}
		else {
		 response.getWriter().println("<script>alert('Updated failed'); window.location='index.html';</script>");
		}
	}

	

}
