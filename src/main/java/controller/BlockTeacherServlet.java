package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.StudentDao;
import model.TeacherDao;

import java.io.IOException;

/**
 * Servlet implementation class BlockStudentServlet
 */
@WebServlet("/BlockTeacherServlet")
public class BlockTeacherServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String action = request.getParameter("action");

        if (id == null || id.isEmpty() || action == null || action.isEmpty()) {
            response.sendRedirect("ViewTeacher");
            return;
        }

        int teacherId = Integer.parseInt(id);

        boolean result = false;

        if ("block".equals(action)) {
            result = TeacherDao.updateStatus(teacherId, "BLOCKED");
        } else if ("unblock".equals(action)) {
            result = TeacherDao.updateStatus(teacherId, "ACTIVE");
        }

        response.sendRedirect("ViewTeacher");
    }
}
