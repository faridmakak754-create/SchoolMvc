package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Teacher;
import model.TeacherDao;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/ViewTeacher")
public class ViewTeacher extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("search"); // may be null
        if (keyword != null) keyword = keyword.trim();

        ArrayList<Teacher> list = null;

        if (keyword == null || keyword.trim().isEmpty()) {
            // No search, fetch all students
            list = TeacherDao.getAllTeacher();
        } else {
            // Search by name, email, or phone
            list = TeacherDao.searchTeacher(keyword);
        }
       

        request.setAttribute("TeacherList", list);
        request.getRequestDispatcher("admin_teacher.jsp").forward(request, response);
    }
}
