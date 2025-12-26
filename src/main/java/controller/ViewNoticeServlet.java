package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Notice;
import model.NoticeDao;

import java.io.IOException;
import java.util.List;

/**
 * Servlet implementation class ViewNoticeServlet
 */
@WebServlet("/ViewNoticeServlet")
public class ViewNoticeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        NoticeDao dao = new NoticeDao();
        List<Notice> list = dao.getActiveNotices();

        request.setAttribute("noticeList", list);
        request.getRequestDispatcher("notice.jsp").forward(request, response);
    }
}
