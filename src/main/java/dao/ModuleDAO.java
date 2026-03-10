package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class ModuleDAO {

    public ResultSet getAllModules(){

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