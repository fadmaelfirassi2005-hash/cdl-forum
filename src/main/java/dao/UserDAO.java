package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.User;

public class UserDAO {

    Connection con;

    public UserDAO(){
        con = DBConnection.getConnection();
    }

    /* ===============================
            REGISTER USER
    =============================== */

    public boolean register(User user){

        boolean status = false;

        try{

            PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users(name,email,password,image) VALUES(?,?,?,?)"
            );

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getImage());

            status = ps.executeUpdate() > 0;

        }catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }


    /* ===============================
            LOGIN USER
    =============================== */

    public User login(String email, String password){

        User user = null;

        try{

            PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM users WHERE email=? AND password=?"
            );

            ps.setString(1,email);
            ps.setString(2,password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){

                user = new User();

                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setImage(rs.getString("image"));

            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return user;
    }


    /* ===============================
            UPDATE PROFILE
    =============================== */

    public boolean updateUser(User user){

        boolean status = false;

        try{

            PreparedStatement ps = con.prepareStatement(
            "UPDATE users SET name=?, email=?, image=? WHERE id=?"
            );

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getImage());
            ps.setInt(4, user.getId());

            status = ps.executeUpdate() > 0;

        }catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }

}