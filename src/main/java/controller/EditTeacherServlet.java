package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.AdminDao;
import model.Student;
import model.StudentDao;
import model.Teacher;
import model.TeacherDao;

import java.io.IOException;

@WebServlet("/EditTeacherServlet")
public class EditTeacherServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	String id = request.getParameter("teacher_id");

    	if (id == null || id.trim().isEmpty()) {
    	    response.sendRedirect("ViewTeacher");
    	    return;
    	}

        int teacherId = Integer.parseInt(id);

        Teacher t = new Teacher();
        t.setTeacher_id(teacherId);

        Teacher teacher = TeacherDao.teacherProfile(t);
 

        request.setAttribute("teacher", teacher);
        request.getRequestDispatcher("admin_teacher.jsp").forward(request, response);
       

    }
}
