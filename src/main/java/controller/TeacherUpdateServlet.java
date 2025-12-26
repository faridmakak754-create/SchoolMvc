package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Teacher;
import model.TeacherDao;

import java.io.IOException;


@WebServlet("/TeacherUpdateServlet")
public class TeacherUpdateServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		Teacher t = new Teacher();

	    String id = request.getParameter("teacher_id");

	    if (id == null || id.isEmpty()) {
	        response.getWriter().println("Teacher ID missing");
	        return;
	    }

	    int teacherId = Integer.parseInt(id);
	    t.setTeacher_id(teacherId);

		
		
		t.setTeacher_name(request.getParameter("teacher_name"));
		t.setTeacher_email(request.getParameter("teacher_email"));
		t.setTeacher_phone(request.getParameter("teacher_phone"));
		t.setTeacher_subject(request.getParameter("teacher_subject"));
		
		
		boolean updated=TeacherDao.updateTeacher(t);
		if(updated) {
			response.sendRedirect("ViewTeacher");
		}
		else {
		 response.getWriter().println("<script>alert('Updated failed'); window.location='index.html';</script>");
		}
	}

	

}
