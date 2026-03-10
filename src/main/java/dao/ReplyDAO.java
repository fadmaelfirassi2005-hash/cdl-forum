package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class ReplyDAO {

public ResultSet getRepliesByTopic(int topicId){

ResultSet rs = null;

try{

Connection con = DBConnection.getConnection();

String sql =
"SELECT r.content, r.date, u.name " +
"FROM replies r " +
"JOIN users u ON r.user_id = u.id " +
"WHERE r.topic_id=? ORDER BY r.id ASC";

PreparedStatement ps = con.prepareStatement(sql);

ps.setInt(1, topicId);

rs = ps.executeQuery();

}catch(Exception e){
e.printStackTrace();
}

return rs;

}

public void addReply(String content,int userId,int topicId){

try{

Connection con = DBConnection.getConnection();

String sql =
"INSERT INTO replies(content,user_id,topic_id) VALUES(?,?,?)";

PreparedStatement ps = con.prepareStatement(sql);

ps.setString(1,content);
ps.setInt(2,userId);
ps.setInt(3,topicId);

ps.executeUpdate();

}catch(Exception e){
e.printStackTrace();
}

}

public int countRepliesByTopic(int topicId){

int count=0;

try{

Connection con = DBConnection.getConnection();

String sql="SELECT COUNT(*) FROM replies WHERE topic_id=?";

PreparedStatement ps = con.prepareStatement(sql);

ps.setInt(1,topicId);

ResultSet rs = ps.executeQuery();

if(rs.next()){
count = rs.getInt(1);
}

}catch(Exception e){
e.printStackTrace();
}

return count;

}

}