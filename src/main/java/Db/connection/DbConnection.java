package Db.connection;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3306/userdata";
    private static final String USER = "root";
    private static final String PASS = "dsappyky9ff1nini";

    public static Connection getConnection() {
        Connection con = null;
        try {
            // ✅ Correct MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(URL, USER, PASS);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
