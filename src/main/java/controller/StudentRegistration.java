package controller;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import moodel.Student;
import moodel.StudentDao;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Properties;

import org.apache.jasper.tagplugins.jstl.core.Out;


@WebServlet("/StudentRegistration")
public class StudentRegistration extends HttpServlet {
		
protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	Student s=new Student();
	s.setStudent_name(request.getParameter("student_name"));
	s.setStudent_email(request.getParameter("student_email"));
	s.setStudent_phone(request.getParameter("student_phone"));
	s.setStudent_standard(request.getParameter("student_standard"));
	s.setStudent_address(request.getParameter("student_address"));
	s.setStudent_password(request.getParameter("student_password"));
	
	
		try {
			  int otp = (int) (Math.random() * 900000) + 100000;

	            // Gmail SMTP settings
	            String host = "smtp.gmail.com";
	            int port = 587;
	            String from = "faridmakak754@gmail.com";     // Your Gmail
	            String appPassword = "ehyc piya nnyc vjli"; // Your Gmail App Password

	            Properties props = new Properties();
	            props.put("mail.smtp.host", host);
	            props.put("mail.smtp.port", String.valueOf(port));
	            props.put("mail.smtp.auth", "true");
	            props.put("mail.smtp.starttls.enable", "true");

	            Session mailSession = Session.getInstance(props, new Authenticator() {
	                @Override
	                protected PasswordAuthentication getPasswordAuthentication() {
	                    return new PasswordAuthentication(from, appPassword);
	                }
	            });
	            mailSession.setDebug(true);

	            // Create OTP message
	            Message msg = new MimeMessage(mailSession);
	            msg.setFrom(new InternetAddress(from));
	            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(s.getStudent_email()));
	            msg.setSubject("Your OTP Code");
	            msg.setText("Hello " + s.getStudent_name() + ",\n\nYour OTP is: " + otp + "\n\nDo not share this OTP with anyone.");

	            // Send email
	            Transport.send(msg);

	            // Store OTP and email in session
	            HttpSession hs = request.getSession();

	         // ✅ Store FULL student object in session
	         hs.setAttribute("studentData", s);

	         // ✅ Store OTP
	         hs.setAttribute("otp", otp);

	         // Redirect to OTP page
	         response.sendRedirect("otp.jsp");

	            

	        } catch (Exception e) {
	            e.printStackTrace();
	            response.getWriter().println("Error: " + e.getMessage());
	        } 
					
		}
		
		
	}


