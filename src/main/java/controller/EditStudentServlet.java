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

import java.io.IOException;

@WebServlet("/EditStudentServlet")
public class EditStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	String id = request.getParameter("student_id");

    	if (id == null || id.trim().isEmpty()) {
    	    response.sendRedirect("ViewStudent");
    	    return;
    	}

        int studentId = Integer.parseInt(id);

        Student s = new Student();
        s.setStudent_id(studentId);

        Student student = AdminDao.studentProfile(s);
 

        request.setAttribute("student", student);
        request.getRequestDispatcher("admin_student.jsp").forward(request, response);
       

    }
}
