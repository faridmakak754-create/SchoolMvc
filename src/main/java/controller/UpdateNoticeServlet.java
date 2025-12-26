package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Notice;
import model.NoticeDao;

import java.io.IOException;
import java.sql.Date;

@WebServlet("/UpdateNoticeServlet")
public class UpdateNoticeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. Get form data
        int notice_id = Integer.parseInt(request.getParameter("notice_id"));
        String title = request.getParameter("notice_title");
        String content = request.getParameter("notice_content");
        String dateStr = request.getParameter("notice_date"); // from input type=date
        String notice_for = request.getParameter("notice_for");
        String status = request.getParameter("status");

        // Convert date string to java.sql.Date
        Date notice_date = null;
        try {
            notice_date = Date.valueOf(dateStr); // format must be yyyy-MM-dd
        } catch (Exception e) {
            e.printStackTrace();
        }

        // 2. Create Notice object and set values
        Notice n = new Notice();
        n.setNotice_id(notice_id);
        n.setNotice_title(title);
        n.setNotice_content(content);
        n.setNotice_date(notice_date);
        n.setNotice_for(notice_for);
        n.setStatus(status);

        // 3. Call DAO to update
        NoticeDao dao = new NoticeDao();
        boolean updated = dao.updateNotice(n);

        // 4. Redirect or show message
        if (updated) {
            response.sendRedirect("ViewNoticeServlet"); // replace with your JSP page
        } else {
            response.getWriter().println("Failed to update notice!");
        }
    }
}
