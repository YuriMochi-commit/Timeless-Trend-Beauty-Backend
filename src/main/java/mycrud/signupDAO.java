package mycrud;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

/** User accounts. */
public class signupDAO {

    public int savesignup(signup s) throws SQLException {
        String sql = "insert into user (name,email,password) values(?,?,?)";
        try (Connection con = DbUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, PasswordUtil.hash(s.getPassword()));
            return ps.executeUpdate();
        }
    }

    public boolean emailExists(String email) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select 1 from user where email=?")) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public ArrayList<signup> getAllsignup() throws SQLException {
        ArrayList<signup> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select id,name,email from user order by id");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                signup s = new signup();
                s.setId(rs.getInt("id"));
                s.setName(rs.getString("name"));
                s.setEmail(rs.getString("email"));
                list.add(s);
            }
        }
        return list;
    }

    /** Returns the user when email and password match, otherwise null. Upgrades old plain-text passwords. */
    public signup login(String email, String password) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select id,name,email,password from user where email=?")) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                String stored = rs.getString("password");
                if (!PasswordUtil.verify(password, stored)) return null;
                signup s = new signup();
                s.setId(rs.getInt("id"));
                s.setName(rs.getString("name"));
                s.setEmail(rs.getString("email"));
                if (!PasswordUtil.isHashed(stored)) {
                    try (PreparedStatement up = con.prepareStatement("update user set password=? where id=?")) {
                        up.setString(1, PasswordUtil.hash(password));
                        up.setInt(2, s.getId());
                        up.executeUpdate();
                    }
                }
                return s;
            }
        }
    }
}
