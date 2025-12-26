package model;


import java.sql.*;
import java.util.ArrayList;
import java.util.List;


public class NoticeDao {

    // ADD NOTICE
    public boolean addNotice(Notice n) {
        boolean status = false;

        try {
        	Connection conn=DBConnection.con();

            String sql = "INSERT INTO notice " +
                         "(notice_title, notice_content, notice_date, notice_for, status) " +
                         "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, n.getNotice_title());
            ps.setString(2, n.getNotice_content());
            ps.setDate(3, n.getNotice_date());
            ps.setString(4, n.getNotice_for());
            ps.setString(5, n.getStatus());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // FETCH  NOTICES (Latest first)
    public List<Notice> getActiveNotices() {

        List<Notice> list = new ArrayList<>();

        try {
          
        	Connection conn=DBConnection.con();
            String sql = "SELECT * FROM notice " +                     
                         "ORDER BY notice_date DESC";

            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Notice n = new Notice();

                n.setNotice_id(rs.getInt("notice_id"));
                n.setNotice_title(rs.getString("notice_title"));
                n.setNotice_content(rs.getString("notice_content"));
                n.setNotice_date(rs.getDate("notice_date"));
                n.setNotice_for(rs.getString("notice_for"));
                n.setStatus(rs.getString("status"));

                list.add(n);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // DELETE NOTICE
    public boolean deleteNotice(int id) {
        boolean status = false;

        try {
        	Connection conn=DBConnection.con();
            PreparedStatement ps =
                conn.prepareStatement("DELETE FROM notice WHERE notice_id=?");

            ps.setInt(1, id);
            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // UPDATE NOTICE
    public boolean updateNotice(Notice n) {
        boolean status = false;

        try {
        	Connection conn=DBConnection.con();

            String sql = "UPDATE notice SET " +
                         "notice_title=?, notice_content=?, notice_date=?, " +
                         "notice_for=?, status=? WHERE notice_id=?";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, n.getNotice_title());
            ps.setString(2, n.getNotice_content());
            ps.setDate(3, n.getNotice_date());
            ps.setString(4, n.getNotice_for());
            ps.setString(5, n.getStatus());
            ps.setInt(6, n.getNotice_id());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
    
    //notice fetch in index
  

        public List<Notice> getAllActiveNoticesDesc() {
            List<Notice> list = new ArrayList<>();

            try {
                Connection conn = DBConnection.con();  // Your DB connection
                String sql = "SELECT * FROM notice WHERE status='ACTIVE' ORDER BY notice_date DESC";
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    Notice n = new Notice();
                    n.setNotice_id(rs.getInt("notice_id"));
                    n.setNotice_title(rs.getString("notice_title"));
                    n.setNotice_content(rs.getString("notice_content"));
                    n.setNotice_date(rs.getDate("notice_date"));
                    n.setNotice_for(rs.getString("notice_for"));
                    n.setStatus(rs.getString("status"));

                    list.add(n);
                }

            } catch (Exception e) {
                e.printStackTrace();
            }

            return list;
        }
    }



