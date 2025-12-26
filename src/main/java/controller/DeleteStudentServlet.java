package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.AdminDao;
import model.Student;
import model.StudentDao;

import java.io.IOException;

@WebServlet("/DeleteStudentServlet")
public class DeleteStudentServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		

	    String id = request.getParameter("student_id");
	    
		boolean deleted=StudentDao.deleteStudent(id);
		if(deleted) {
			response.sendRedirect("ViewStudent");
		}
		else {
		 response.getWriter().println("<script>alert('Delete failed'); </script>");
		}

	}

}
