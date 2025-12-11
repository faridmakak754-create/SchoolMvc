package controller;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import moodel.Student;
import moodel.StudentDao;

@WebServlet("/VerifyOTP")
public class VerifyOTP extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String otpInput = request.getParameter("otp");

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("otp") == null) {
            request.setAttribute("msg", "Session expired. Please register again.");
            request.getRequestDispatcher("otp.jsp").forward(request, response);
            return;
        }

        int sessionOtp = (int) session.getAttribute("otp");

        try {
            int userOtp = Integer.parseInt(otpInput);

            if (userOtp == sessionOtp) {

                // ✅ GET STUDENT DATA FROM SESSION
                Student s = (Student) session.getAttribute("studentData");

                // ✅ SAVE TO DATABASE USING DAO
                boolean saved = StudentDao.save(s);

                if (saved) {
                    session.removeAttribute("otp");
                    session.removeAttribute("studentData");

                   
                    request.getRequestDispatcher("student_login.jsp").forward(request, response);

                } else { 
                    request.setAttribute("msg", "❌Already have an account. Try Using another Email.");
                    request.getRequestDispatcher("otp.jsp").forward(request, response);
                }

            } else {
                request.setAttribute("msg", "❌ Invalid OTP. Please try again.");
                request.getRequestDispatcher("otp.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("msg", "❌ Invalid OTP format.");
            request.getRequestDispatcher("otp.jsp").forward(request, response);
        }
    }
}
