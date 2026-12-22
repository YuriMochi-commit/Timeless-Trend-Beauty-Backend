package mycrud;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/** Single place that opens database connections. Override with environment variables. */
public final class DbUtil {
    private static final String URL = env("TTB_DB_URL",
            "jdbc:mysql://localhost:3306/project?useSSL=false&allowPublicKeyRetrieval=true&characterEncoding=UTF-8");
    private static final String USER = env("TTB_DB_USER", "root");
    private static final String PASSWORD = env("TTB_DB_PASSWORD", "");

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    private DbUtil() { }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    static String env(String key, String fallback) {
        String v = System.getenv(key);
        return v == null || v.isEmpty() ? fallback : v;
    }
}
