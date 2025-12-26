package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class TeacherDao {

	// insert data into database
	public static boolean save(Teacher t) {
		boolean f=false;
		try {
			Connection conn=DBConnection.con();
			String sql="INSERT INTO TEACHER (teacher_name,teacher_gender,teacher_email,teacher_phone,teacher_subject) VALUES (?,?,?,?,?)";
			
			PreparedStatement ps= conn.prepareStatement(sql);
			ps.setString(1,t.getTeacher_name());
			ps.setString(2,t.getTeacher_gender());
			ps.setString(3, t.getTeacher_email());
			ps.setString(4, t.getTeacher_phone());
			ps.setString(5, t.getTeacher_subject());
		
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
	
	//datafetch 
	
			public static ArrayList<Teacher> getAllTeacher()
			{
				ArrayList<Teacher> list=new ArrayList<>();
				try {
					Connection conn=DBConnection.con();
					String sql="SELECT * FROM teacher";
					PreparedStatement ps=conn.prepareStatement(sql);
					ResultSet rs=ps.executeQuery();
					
					while(rs.next())
					{
						Teacher t=new Teacher();
						t.setTeacher_id(rs.getInt("teacher_id"));
						t.setTeacher_name(rs.getString("teacher_name"));
						t.setTeacher_gender(rs.getString("teacher_gender"));
						t.setTeacher_email(rs.getString("teacher_email"));
						t.setTeacher_phone(rs.getString("teacher_phone"));
						t.setTeacher_subject(rs.getString("teacher_subject"));
						t.setCreatedAt(rs.getString("created_at"));
						t.setTeacher_status(rs.getString("teacher_status"));
						list.add(t);
						
						
					}
				}
				catch(Exception e)
				{
					e.printStackTrace();
				}
				
				return list;
				
			}
			
			//Search
			public static ArrayList<Teacher> searchTeacher(String keyword) {
			    ArrayList<Teacher> list = new ArrayList<>();
			    try {
			        Connection conn = DBConnection.con();
			        String sql = "SELECT * FROM teacher WHERE LOWER(teacher_name) LIKE LOWER(?) " +
			                     "OR LOWER(teacher_email) LIKE LOWER(?) OR teacher_phone LIKE ?";
			        PreparedStatement ps = conn.prepareStatement(sql);
			        String pattern = "%" + keyword.trim() + "%";
			        ps.setString(1, pattern);
			        ps.setString(2, pattern);
			        ps.setString(3, pattern);
			        ResultSet rs = ps.executeQuery();
			        while(rs.next())
					{
						Teacher t=new Teacher();
						t.setTeacher_id(rs.getInt("teacher_id"));
						t.setTeacher_name(rs.getString("teacher_name"));
						t.setTeacher_gender(rs.getString("teacher_gender"));
						t.setTeacher_email(rs.getString("teacher_email"));
						t.setTeacher_phone(rs.getString("teacher_phone"));
						t.setTeacher_subject(rs.getString("teacher_subject"));
						t.setCreatedAt(rs.getString("created_at"));
						t.setTeacher_status(rs.getString("teacher_status"));
						

						list.add(t);
						
						
					}
				
			        rs.close();
			        ps.close();
			        conn.close();
			    } catch (Exception e) {
			        e.printStackTrace();
			    }
			    return list;
			}
			
			
			//delete teacher
			
			public static boolean deleteTeacher(String teacher_id) {
				boolean f=false;
				try {
					Connection conn=DBConnection.con();
					String sql="DELETE FROM TEACHER WHERE teacher_id= ?";
					PreparedStatement ps=conn.prepareStatement(sql);
					ps.setString(1, teacher_id);
					
					int rows=ps.executeUpdate();
					if(rows > 0) f=true;
					
				}
				catch(Exception e)
				{
					e.printStackTrace();
					
				}
				return f;
				
				
			}
			
			//block
			  public static boolean updateStatus(int teacherId, String teacher_status) {
			        boolean updated = false;
			        try {
			            Connection conn = DBConnection.con();
			            String sql = "UPDATE teacher SET teacher_status=? WHERE teacher_id=?";
			            PreparedStatement ps = conn.prepareStatement(sql);
			            ps.setString(1, teacher_status);
			            ps.setInt(2, teacherId);
			            int i = ps.executeUpdate();
			            updated = i > 0;
			            ps.close();
			            conn.close();
			        } catch (Exception e) {
			            e.printStackTrace();
			        }
			        return updated;
			    }
			  
			  public static boolean updateTeacher(Teacher t) {
					
					boolean update=false;
					
					try {
						Connection conn=DBConnection.con();
						String sql="UPDATE TEACHER SET teacher_name=?,teacher_email=?,teacher_phone=?,teacher_subject=? WHERE teacher_id=?";
						PreparedStatement ps=conn.prepareStatement(sql);
						ps.setString(1, t.getTeacher_name());
						ps.setString(2, t.getTeacher_email());
						ps.setString(3, t.getTeacher_phone());
						ps.setString(4, t.getTeacher_subject());
						ps.setInt(5, t.getTeacher_id());
						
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
			  
			//student profile
				
				public static Teacher teacherProfile(Teacher t) {
					
					Teacher profile =null;
					
					try {
						Connection conn=DBConnection.con();
						String sql="SELECT * FROM teacher WHERE teacher_id=?";
						PreparedStatement ps=conn.prepareStatement(sql);
						ps.setInt(1, t.getTeacher_id());
						ResultSet rs=ps.executeQuery();
						
						while(rs.next()) {
							profile=new Teacher();
							profile.setTeacher_id(rs.getInt("teacher_id"));
							profile.setTeacher_name(rs.getString("teacher_name"));
							profile.setTeacher_gender(rs.getString("teacher_gender"));
							profile.setTeacher_email(rs.getString("teacher_email"));
							profile.setTeacher_phone(rs.getString("teacher_phone"));
							profile.setTeacher_subject(rs.getString("teacher_subject"));
							
						}
						
						
					}
					catch(Exception e)
					{
						e.printStackTrace();
						
					}
					return profile;
						
				}
				
	
	
}
