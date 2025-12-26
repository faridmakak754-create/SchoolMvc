package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.TeacherDao;

import java.io.IOException;

@WebServlet("/DeleteTeacherServlet")
public class DeleteTeacherServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		

	    String id = request.getParameter("teacher_id");
	    
		boolean deleted=TeacherDao.deleteTeacher(id);
		if(deleted) {
			response.sendRedirect("ViewTeacher");
		}
		else {
		 response.getWriter().println("<script>alert('Delete failed'); </script>");
		}

	}

}
