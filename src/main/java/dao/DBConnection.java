package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection conn;

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Railway env variables — fallback to localhost for local dev
            String url  = System.getenv("MYSQL_URL")      != null
                        ? System.getenv("MYSQL_URL")
                        : "jdbc:mysql://localhost:3306/cdl_forum?useSSL=false&allowPublicKeyRetrieval=true";
            String user = System.getenv("MYSQL_USER")     != null
                        ? System.getenv("MYSQL_USER")     : "root";
            String pass = System.getenv("MYSQL_PASSWORD") != null
                        ? System.getenv("MYSQL_PASSWORD") : "";

            conn = DriverManager.getConnection(url, user, pass);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}
