package mycrud;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

/** Read and delete helpers for the fashion, body type, face shape and hair style tables. */
public class fashionDAO {

    public ArrayList<menbodytype> getAllmenbodytype() throws SQLException {
        ArrayList<menbodytype> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from menbodytype order by bodytypeid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                menbodytype b = new menbodytype();
                b.setId(rs.getInt("bodytypeid"));
                b.setName(rs.getString("bodytypename"));
                b.setImage(rs.getString("bodytypeimage"));
                list.add(b);
            }
        }
        return list;
    }

    public menbodytype getmenbodytype(int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from menbodytype where bodytypeid=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                menbodytype b = new menbodytype();
                if (rs.next()) {
                    b.setId(rs.getInt("bodytypeid"));
                    b.setName(rs.getString("bodytypename"));
                    b.setImage(rs.getString("bodytypeimage"));
                }
                return b;
            }
        }
    }

    public ArrayList<womenbodytype> getAllwomenbodytype() throws SQLException {
        ArrayList<womenbodytype> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenbodytype order by bodytypeid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                womenbodytype b = new womenbodytype();
                b.setId(rs.getInt("bodytypeid"));
                b.setName(rs.getString("bodytypename"));
                b.setImage(rs.getString("bodytypeimage"));
                list.add(b);
            }
        }
        return list;
    }

    public womenbodytype getwomenbodytype(int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenbodytype where bodytypeid=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                womenbodytype b = new womenbodytype();
                if (rs.next()) {
                    b.setId(rs.getInt("bodytypeid"));
                    b.setName(rs.getString("bodytypename"));
                    b.setImage(rs.getString("bodytypeimage"));
                }
                return b;
            }
        }
    }

    public ArrayList<menfashion> getmenfashion() throws SQLException {
        ArrayList<menfashion> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from menfashion order by fid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapmenfashion(rs));
        }
        return list;
    }

    public menfashion getmenfashion(int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from menfashion where fid=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapmenfashion(rs) : new menfashion();
            }
        }
    }

    private static menfashion mapmenfashion(ResultSet rs) throws SQLException {
        menfashion b = new menfashion();
        b.setFid(rs.getInt("fid"));
        b.setF1name(rs.getString("f1name"));
        b.setF1img(rs.getString("f1img"));
        b.setF2name(rs.getString("f2name"));
        b.setF2img(rs.getString("f2img"));
        b.setF3name(rs.getString("f3name"));
        b.setF3img(rs.getString("f3img"));
        b.setF4name(rs.getString("f4name"));
        b.setF4img(rs.getString("f4img"));
        b.setF5name(rs.getString("f5name"));
        b.setF5img(rs.getString("f5img"));
        b.setF6name(rs.getString("f6name"));
        b.setF6img(rs.getString("f6img"));
        return b;
    }

    public ArrayList<womenfashion> getwomenfashion() throws SQLException {
        ArrayList<womenfashion> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenfashion order by fid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapwomenfashion(rs));
        }
        return list;
    }

    public womenfashion getwomenfashion(int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenfashion where fid=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapwomenfashion(rs) : new womenfashion();
            }
        }
    }

    private static womenfashion mapwomenfashion(ResultSet rs) throws SQLException {
        womenfashion b = new womenfashion();
        b.setFid(rs.getInt("fid"));
        b.setF1name(rs.getString("f1name"));
        b.setF1img(rs.getString("f1img"));
        b.setF2name(rs.getString("f2name"));
        b.setF2img(rs.getString("f2img"));
        b.setF3name(rs.getString("f3name"));
        b.setF3img(rs.getString("f3img"));
        b.setF4name(rs.getString("f4name"));
        b.setF4img(rs.getString("f4img"));
        b.setF5name(rs.getString("f5name"));
        b.setF5img(rs.getString("f5img"));
        b.setF6name(rs.getString("f6name"));
        b.setF6img(rs.getString("f6img"));
        return b;
    }

    public ArrayList<mentrianglefashion> getAllmentrianglefashion() throws SQLException {
        ArrayList<mentrianglefashion> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from mentrianglefashion order by fid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapmentrianglefashion(rs));
        }
        return list;
    }

    public mentrianglefashion getmentrianglefashion(int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from mentrianglefashion where fid=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapmentrianglefashion(rs) : new mentrianglefashion();
            }
        }
    }

    private static mentrianglefashion mapmentrianglefashion(ResultSet rs) throws SQLException {
        mentrianglefashion b = new mentrianglefashion();
        b.setId(rs.getInt("fid"));
        b.setF1name(rs.getString("f1name"));
        b.setF1img(rs.getString("f1img"));
        b.setF2name(rs.getString("f2name"));
        b.setF2img(rs.getString("f2img"));
        b.setF3name(rs.getString("f3name"));
        b.setF3img(rs.getString("f3img"));
        b.setF4name(rs.getString("f4name"));
        b.setF4img(rs.getString("f4img"));
        b.setF5name(rs.getString("f5name"));
        b.setF5img(rs.getString("f5img"));
        b.setF6name(rs.getString("f6name"));
        b.setF6img(rs.getString("f6img"));
        b.setF7name(rs.getString("f7name"));
        b.setF7img(rs.getString("f7img"));
        b.setF8name(rs.getString("f8name"));
        b.setF8img(rs.getString("f8img"));
        b.setF9name(rs.getString("f9name"));
        b.setF9img(rs.getString("f9img"));
        return b;
    }

    public ArrayList<menfacetype> getAllmenfacetype() throws SQLException {
        ArrayList<menfacetype> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from menfaceshape order by fid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                menfacetype b = new menfacetype();
                b.setId(rs.getInt("fid"));
                b.setName(rs.getString("fname"));
                b.setImage(rs.getString("fimg"));
                list.add(b);
            }
        }
        return list;
    }

    public ArrayList<womenfacetype> getAllwomenfacetype() throws SQLException {
        ArrayList<womenfacetype> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenfaceshape order by fid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                womenfacetype b = new womenfacetype();
                b.setId(rs.getInt("fid"));
                b.setName(rs.getString("fname"));
                b.setImage(rs.getString("fimg"));
                list.add(b);
            }
        }
        return list;
    }

    public ArrayList<menhairstyles> getmenhairstyles() throws SQLException {
        ArrayList<menhairstyles> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from menhairstyle order by hid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapmenhairstyles(rs));
        }
        return list;
    }

    public menhairstyles getmenhairstyles(int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from menhairstyle where hid=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapmenhairstyles(rs) : new menhairstyles();
            }
        }
    }

    private static menhairstyles mapmenhairstyles(ResultSet rs) throws SQLException {
        menhairstyles b = new menhairstyles();
        b.setId(rs.getInt("hid"));
        b.setH1name(rs.getString("h1name"));
        b.setH1image(rs.getString("h1image"));
        b.setH2name(rs.getString("h2name"));
        b.setH2image(rs.getString("h2image"));
        b.setH3name(rs.getString("h3name"));
        b.setH3image(rs.getString("h3image"));
        return b;
    }

    public ArrayList<womenhairstyles> getwomenhairstyles() throws SQLException {
        ArrayList<womenhairstyles> list = new ArrayList<>();
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenhairstyle order by hid");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapwomenhairstyles(rs));
        }
        return list;
    }

    public womenhairstyles getwomenhairstyles(int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from womenhairstyle where hid=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapwomenhairstyles(rs) : new womenhairstyles();
            }
        }
    }

    private static womenhairstyles mapwomenhairstyles(ResultSet rs) throws SQLException {
        womenhairstyles b = new womenhairstyles();
        b.setId(rs.getInt("hid"));
        b.setH1name(rs.getString("h1name"));
        b.setH1image(rs.getString("h1image"));
        b.setH2name(rs.getString("h2name"));
        b.setH2image(rs.getString("h2image"));
        b.setH3name(rs.getString("h3name"));
        b.setH3image(rs.getString("h3image"));
        return b;
    }

    /** Kept so older pages still compile: same as getmenfashion(id). */
    public menfashion getmenfashions(int id) throws SQLException {
        return getmenfashion(id);
    }

    public int menfashionDelete(int fid) throws SQLException { return deleteById("menfashion", "fid", fid); }
    public int womenfashionDelete(int fid) throws SQLException { return deleteById("womenfashion", "fid", fid); }
    public int menbodyDelete(int id) throws SQLException { return deleteById("menbodytype", "bodytypeid", id); }
    public int womenbodyDelete(int id) throws SQLException { return deleteById("womenbodytype", "bodytypeid", id); }

    // table and column names below are fixed constants, never user input
    private static int deleteById(String table, String idCol, int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("delete from " + table + " where " + idCol + "=?")) {
            ps.setInt(1, id);
            return ps.executeUpdate();
        }
    }
}
