package model;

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
			String sql="SELECT * FROM STUDENT WHERE student_email=? AND student_password=? AND status='ACTIVE'";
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
	
	
	//update 
	
	public static boolean updateStudent(Student s) {
		
		boolean update=false;
		
		try {
			Connection conn=DBConnection.con();
			String sql="UPDATE STUDENT SET student_name=?,student_email=?,student_phone=?,student_address=? WHERE student_id=?";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setString(1, s.getStudent_name());
			ps.setString(2, s.getStudent_email());
			ps.setString(3, s.getStudent_phone());
			ps.setString(4, s.getStudent_address());
			ps.setInt(5, s.getStudent_id());
			
			if(ps.executeUpdate() > 0)
			{
				update=true;
				
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		
		return update;
		
	}
	
	//block
	  public static boolean updateStatus(int studentId, String status) {
	        boolean updated = false;
	        try {
	            Connection conn = DBConnection.con();
	            String sql = "UPDATE student SET status=? WHERE student_id=?";
	            PreparedStatement ps = conn.prepareStatement(sql);
	            ps.setString(1, status);
	            ps.setInt(2, studentId);
	            int i = ps.executeUpdate();
	            updated = i > 0;
	            ps.close();
	            conn.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return updated;
	    }
	  
	//delete student
		
		public static boolean deleteStudent(String student_id) {
			boolean f=false;
			try {
				Connection conn=DBConnection.con();
				String sql="DELETE FROM STUDENT WHERE student_id= ?";
				PreparedStatement ps=conn.prepareStatement(sql);
				ps.setString(1, student_id);
				
				int rows=ps.executeUpdate();
				if(rows > 0) f=true;
				
			}
			catch(Exception e)
			{
				e.printStackTrace();
				
			}
			return f;
			
			
		}
		
		//datafetch 
		
		public static ArrayList<Student> getAllStudent()
		{
			ArrayList<Student> list=new ArrayList();
			try {
				Connection conn=DBConnection.con();
				String sql="SELECT * FROM student";
				PreparedStatement ps=conn.prepareStatement(sql);
				ResultSet rs=ps.executeQuery();
				
				while(rs.next())
				{
					Student s=new Student();
					s.setStudent_id(rs.getInt("student_id"));
					s.setStudent_name(rs.getString("student_name"));
					s.setStudent_email(rs.getString("student_email"));
					s.setStudent_phone(rs.getString("student_phone"));
					s.setStudent_address(rs.getString("student_address"));
					s.setStudent_standard(rs.getString("student_standard"));
					s.setStatus(rs.getString("status"));
					list.add(s);
					
					
				}
			}
			catch(Exception e)
			{
				e.printStackTrace();
			}
			
			return list;
			
		}
		
		//Search
		public static ArrayList<Student> searchStudent(String keyword) {
		    ArrayList<Student> list = new ArrayList<>();
		    try {
		        Connection conn = DBConnection.con();
		        String sql = "SELECT * FROM student WHERE LOWER(student_name) LIKE LOWER(?) " +
		                     "OR LOWER(student_email) LIKE LOWER(?) OR student_phone LIKE ?";
		        PreparedStatement ps = conn.prepareStatement(sql);
		        String pattern = "%" + keyword.trim() + "%";
		        ps.setString(1, pattern);
		        ps.setString(2, pattern);
		        ps.setString(3, pattern);
		        ResultSet rs = ps.executeQuery();
		        while (rs.next()) {
		            Student s = new Student();
		            s.setStudent_id(rs.getInt("student_id"));
		            s.setStudent_name(rs.getString("student_name"));
		            s.setStudent_email(rs.getString("student_email"));
		            s.setStudent_phone(rs.getString("student_phone"));
		            s.setStudent_address(rs.getString("student_address"));
		            s.setStudent_standard(rs.getString("student_standard"));
		            s.setStatus(rs.getString("status"));
		            list.add(s);
		        }
		        rs.close();
		        ps.close();
		        conn.close();
		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		    return list;
		}

}
