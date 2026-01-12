package session18;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionDB {
    private static final String URL = "jdbc:postgresql://localhost:5432/ProductManagement";
    private static final String USER = "postgres";
    private static final String PASSWORD = "123456";

    public static Connection getConnection(){
        try{
            return DriverManager.getConnection(URL, USER, PASSWORD);
        }catch (SQLException e){
            System.out.println("Kết nối thất bại");
            e.printStackTrace();
            return null;
        }
    }
}
