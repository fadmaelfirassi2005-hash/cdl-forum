package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class TopicDAO {

public ResultSet getTopicsByModule(int moduleId){

ResultSet rs = null;

try{

Connection con = DBConnection.getConnection();

String sql =
"SELECT t.id, t.title, u.name, COUNT(r.id) AS replies " +
"FROM topics t " +
"JOIN users u ON t.user_id = u.id " +
"LEFT JOIN replies r ON r.topic_id = t.id " +
"WHERE t.module_id=? " +
"GROUP BY t.id, t.title, u.name " +
"ORDER BY t.id DESC";

PreparedStatement ps = con.prepareStatement(sql);

ps.setInt(1,moduleId);

rs = ps.executeQuery();

}catch(Exception e){
e.printStackTrace();
}

return rs;

}

public void createTopic(String title,String content,int userId,int moduleId){

try{

Connection con = DBConnection.getConnection();

String sql =
"INSERT INTO topics(title,content,user_id,module_id) VALUES(?,?,?,?)";

PreparedStatement ps = con.prepareStatement(sql);

ps.setString(1,title);
ps.setString(2,content);
ps.setInt(3,userId);
ps.setInt(4,moduleId);

ps.executeUpdate();

}catch(Exception e){
e.printStackTrace();
}

}

}