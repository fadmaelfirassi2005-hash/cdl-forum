package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    private static Connection conn;

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String mysqlUrl = System.getenv("MYSQL_URL");
            String url;
            
            if (mysqlUrl != null) {
                // Railway gives mysql:// format, convert to jdbc:mysql://
                if (mysqlUrl.startsWith("mysql://")) {
                    url = "jdbc:mysql://" + mysqlUrl.substring(8) + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
                } else if (mysqlUrl.startsWith("jdbc:mysql://")) {
                    url = mysqlUrl + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
                } else {
                    url = mysqlUrl;
                }
                conn = DriverManager.getConnection(url);
            } else {
                url = "jdbc:mysql://localhost:3306/cdl_forum?useSSL=false&allowPublicKeyRetrieval=true";
                String user = System.getenv("MYSQL_USER") != null ? System.getenv("MYSQL_USER") : "root";
                String pass = System.getenv("MYSQL_PASSWORD") != null ? System.getenv("MYSQL_PASSWORD") : "";
                conn = DriverManager.getConnection(url, user, pass);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}