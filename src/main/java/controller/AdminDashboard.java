package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.AdminDao;

import java.io.IOException;

/**
 * Servlet implementation class AdminDashboard
 */
@WebServlet("/AdminDashboard")
public class AdminDashboard extends HttpServlet {

    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin_id") == null) {
            response.sendRedirect("adminlogin.jsp");
            return;
        }

        int studentCount = AdminDao.getStudentCount();
        int teacherCount = AdminDao.getTeacherCount();

        request.setAttribute("studentCount", studentCount);
        request.setAttribute("teacherCount", teacherCount);

        RequestDispatcher rd =
                request.getRequestDispatcher("admin_dashboard.jsp");
        rd.forward(request, response);
    }
}
