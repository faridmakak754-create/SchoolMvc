package moodel;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import jakarta.servlet.http.HttpSession;

public class StudentDao {
	// insert data into database
	public static boolean save(Student s) {
		boolean f=false;
		try {
			Connection conn=DBConnection.con();
			String sql="INSERT INTO STUDENT (student_name,student_email,student_phone,student_standard,student_address,student_password) VALUES (?,?,?,?,?,?)";
			
			PreparedStatement ps= conn.prepareStatement(sql);
			ps.setString(1, s.getStudent_name());
			ps.setString(2, s.getStudent_email());
			ps.setString(3, s.getStudent_phone());
			ps.setString(4, s.getStudent_standard());
			ps.setString(5, s.getStudent_address());
			ps.setString(6, s.getStudent_password());
			if(ps.executeUpdate()==1)
			{
				f=true;
				
			}	
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		
		return f;
		
		
	}
	
	//login  part 
	
	public static Student checkLogin(Student s) {
		
		Student studentlogin =null;
		
		try {
			Connection conn=DBConnection.con();
			String sql="SELECT * FROM STUDENT WHERE student_email=? AND student_password=?";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setString(1, s.getStudent_email());
			ps.setString(2, s.getStudent_password());
			
			ResultSet rs=ps.executeQuery();
			
			while(rs.next()) {
				
				studentlogin=new Student();
				studentlogin.setStudent_id(rs.getInt("student_id"));
				studentlogin.setStudent_name(rs.getString("student_name"));
				
				
			}
			
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
			
		}
		return studentlogin;
			
	}
	
		//student profile
	
	public static Student studentProfile(Student s) {
		
		Student profile =null;
		
		try {
			Connection conn=DBConnection.con();
			String sql="SELECT * FROM STUDENT WHERE student_id=?";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setInt(1, s.getStudent_id());
			ResultSet rs=ps.executeQuery();
			
			while(rs.next()) {
				profile=new Student();
				profile.setStudent_id(rs.getInt("student_id"));
				profile.setStudent_name(rs.getString("student_name"));
				profile.setStudent_email(rs.getString("student_email"));
				profile.setStudent_phone(rs.getString("student_phone"));
				profile.setStudent_standard(rs.getString("student_standard"));
				profile.setStudent_address(rs.getString("student_address"));	
			}
			
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
			
		}
		return profile;
			
	}
	
}
