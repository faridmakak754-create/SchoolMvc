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
import java.util.ArrayList;

@WebServlet("/ViewStudent")
public class ViewStudent extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("search"); // may be null
        if (keyword != null) keyword = keyword.trim();

        ArrayList<Student> list = null;

        if (keyword == null || keyword.trim().isEmpty()) {
            // No search, fetch all students
            list = StudentDao.getAllStudent();
        } else {
            // Search by name, email, or phone
            list = StudentDao.searchStudent(keyword);
        }
       

        request.setAttribute("StudentList", list);
        request.getRequestDispatcher("admin_student.jsp").forward(request, response);
    }
}
