package mycrud;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

/** Women hourglass fashion rows (same database as everything else). */
public class fashionDAO1 {

    public ArrayList<womenhourglassfashion> getAllwomenhourglassfashion() throws SQLException {
        ArrayList<womenhourglassfashion> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenhourglassfashion order by fid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(map(rs));
        }
        return list;
    }

    public womenhourglassfashion getwomenhourglassfashion(int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenhourglassfashion where fid=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : new womenhourglassfashion();
            }
        }
    }

    private static womenhourglassfashion map(ResultSet rs) throws SQLException {
        womenhourglassfashion b = new womenhourglassfashion();
        b.setId(rs.getInt("fid"));
        b.setF1name(rs.getString("f1name")); b.setF1img(rs.getString("f1img"));
        b.setF2name(rs.getString("f2name")); b.setF2img(rs.getString("f2img"));
        b.setF3name(rs.getString("f3name")); b.setF3img(rs.getString("f3img"));
        b.setF4name(rs.getString("f4name")); b.setF4img(rs.getString("f4img"));
        b.setF5name(rs.getString("f5name")); b.setF5img(rs.getString("f5img"));
        b.setF6name(rs.getString("f6name")); b.setF6img(rs.getString("f6img"));
        b.setF7name(rs.getString("f7name")); b.setF7img(rs.getString("f7img"));
        b.setF8name(rs.getString("f8name")); b.setF8img(rs.getString("f8img"));
        b.setF9name(rs.getString("f9name")); b.setF9img(rs.getString("f9img"));
        return b;
    }
}
