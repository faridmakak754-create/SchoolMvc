package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Notice;
import model.NoticeDao;

import java.io.IOException;

@WebServlet("/AddNoticeServlet")
public class AddNoticeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Redirect GET requests safely
        response.sendRedirect("ViewNoticeServlet");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Notice n = new Notice();

        n.setNotice_title(request.getParameter("notice_title"));
        n.setNotice_content(request.getParameter("notice_content"));
        n.setNotice_for(request.getParameter("notice_for"));
        n.setStatus(request.getParameter("status"));

        String dateStr = request.getParameter("notice_date");
        if (dateStr != null && !dateStr.isEmpty()) {
            n.setNotice_date(java.sql.Date.valueOf(dateStr));
        }

        new NoticeDao().addNotice(n);
        response.sendRedirect("ViewNoticeServlet");
    }
}
