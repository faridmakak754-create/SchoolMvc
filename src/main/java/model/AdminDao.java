package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class AdminDao {
			//register
	public static boolean save (Admin a) {
		boolean isRegister=false;
		
		try {
			Connection conn=DBConnection.con();
			String sql="INSERT INTO ADMIN (admin_name,admin_email,admin_phone,admin_address,admin_password)VALUES(?,?,?,?,?)";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setString(1, a.getAdmin_name());
			ps.setString(2, a.getAdmin_email());
			ps.setString(3, a.getAdmin_phone());
			ps.setString(4, a.getAdmin_address());
			ps.setString(5, a.getAdmin_password());
			if(ps.executeUpdate()==1) {
				isRegister=true;
				
			}
			
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
			
		}
		
		
		return isRegister;	
	}
	
	
	
	//login
	
	public static Admin checkLogin(Admin a) {
		
		Admin adminlogin=null;
		try {
			Connection conn=DBConnection.con();
			String sql="SELECT * FROM ADMIN WHERE admin_email=?AND admin_password=?";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setString(1, a.getAdmin_email());
			ps.setString(2, a.getAdmin_password());
			
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				adminlogin=new Admin();
				adminlogin.setAdmin_id(rs.getInt("admin_id"));
				adminlogin.setAdmin_name(rs.getString("admin_name"));
			}
			
		}
		catch(Exception e) {
			
			e.printStackTrace();
			
		}
		
		
		return adminlogin;
		
	}
	
	//count
	public static int getStudentCount() {
	    int count = 0;

	    try {
	        Connection conn = DBConnection.con();
	        String sql = "SELECT COUNT(*) FROM student";
	        PreparedStatement ps = conn.prepareStatement(sql);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            count = rs.getInt(1);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return count;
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
	
	//teacher count

		public static int getTeacherCount() {
		    int count = 0;

		    try {
		        Connection conn = DBConnection.con();
		        String sql = "SELECT COUNT(*) FROM teacher";
		        PreparedStatement ps = conn.prepareStatement(sql);
		        ResultSet rs = ps.executeQuery();

		        if (rs.next()) {
		            count = rs.getInt(1);
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return count;
		}
		
	
	

}
