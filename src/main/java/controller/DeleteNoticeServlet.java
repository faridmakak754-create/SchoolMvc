package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.NoticeDao;

import java.io.IOException;

@WebServlet("/DeleteNoticeServlet")
public class DeleteNoticeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String noticeIdStr = request.getParameter("notice_id");
        if (noticeIdStr != null && !noticeIdStr.isEmpty()) {
            try {
                int noticeId = Integer.parseInt(noticeIdStr);
                NoticeDao dao = new NoticeDao();
                boolean deleted = dao.deleteNotice(noticeId);

                if (deleted) {
                    System.out.println("Notice deleted successfully: " + noticeId);
                } else {
                    System.out.println("Notice deletion failed: " + noticeId);
                }

            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // Redirect back to index.jsp or HomeServlet
        response.sendRedirect("ViewNoticeServlet");  // or "HomeServlet"
    }
}
