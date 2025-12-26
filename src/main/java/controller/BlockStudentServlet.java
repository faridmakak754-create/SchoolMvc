package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.StudentDao;

import java.io.IOException;

/**
 * Servlet implementation class BlockStudentServlet
 */
@WebServlet("/BlockStudentServlet")
public class BlockStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String action = request.getParameter("action");

        if (id == null || id.isEmpty() || action == null || action.isEmpty()) {
            response.sendRedirect("ViewStudent");
            return;
        }

        int studentId = Integer.parseInt(id);

        boolean result = false;

        if ("block".equals(action)) {
            result = StudentDao.updateStatus(studentId, "BLOCKED");
        } else if ("unblock".equals(action)) {
            result = StudentDao.updateStatus(studentId, "ACTIVE");
        }

        response.sendRedirect("ViewStudent");
    }
}
