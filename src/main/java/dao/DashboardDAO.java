package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DashboardDAO {

    public int countUsers() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM users";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    public int countModules() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM modules";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    public int countTopics() {

        int count = 0;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(id) AS total FROM topics";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt("total");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    public int countReplies() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM replies";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }
    
    public int countTopicsByModule(int moduleId) {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM topics WHERE module_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, moduleId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }
    
    
    public ResultSet latestTopics() {

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT t.id, t.title, u.name, m.name AS module " +
                         "FROM topics t " +
                         "JOIN users u ON t.user_id = u.id " +
                         "JOIN modules m ON t.module_id = m.id " +
                         "ORDER BY t.id DESC LIMIT 5";

            PreparedStatement ps = con.prepareStatement(sql);

            return ps.executeQuery();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
    
    
    public ResultSet getModules(){

    	ResultSet rs = null;

    	try{

    	Connection con = DBConnection.getConnection();

    	String sql = "SELECT * FROM modules";

    	PreparedStatement ps = con.prepareStatement(sql);

    	rs = ps.executeQuery();

    	}catch(Exception e){
    	e.printStackTrace();
    	}

    	return rs;

    	}
}
