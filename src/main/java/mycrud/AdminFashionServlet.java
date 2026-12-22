package mycrud;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Locale;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

/**
 * Admin add / update / delete for fashion rows and body types, men and women.
 * POST /admin/manage  with  kind=fashion|bodytype, gender=men|women, action=insert|update|delete.
 * Only reachable by an admin session (see AdminFilter).
 */
@WebServlet("/admin/manage")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024, maxRequestSize = 40 * 1024 * 1024)
public class AdminFashionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final int SLOTS = 6;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String kind = request.getParameter("kind");
        String gender = request.getParameter("gender");
        String action = request.getParameter("action");
        boolean fashion = "fashion".equals(kind);
        if (!(fashion || "bodytype".equals(kind)) || !("men".equals(gender) || "women".equals(gender)) || action == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        String back = "admin" + gender + (fashion ? "fashion.jsp" : "bodyshapeinsert.jsp");
        String table = gender + (fashion ? "fashion" : "bodytype"); // built from the checked values above
        String imageDir = fashion ? "/assets/fashionImg/" + gender + "fashion" : "/assets/BodyShape";
        try {
            switch (action) {
                case "delete":
                    delete(table, fashion ? "fid" : "bodytypeid", intParam(request, "id"));
                    break;
                case "insert":
                    if (fashion) insertFashion(request, table, imageDir); else insertBodyType(request, table, imageDir);
                    break;
                case "update":
                    if (!fashion) { response.sendError(HttpServletResponse.SC_BAD_REQUEST); return; }
                    updateFashion(request, table, imageDir);
                    break;
                default:
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                    return;
            }
            response.sendRedirect(back + "?ok=1");
        } catch (IllegalArgumentException e) {
            response.sendRedirect(back + "?error=" + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
        } catch (SQLException e) {
            log("Admin database error", e);
            response.sendRedirect(back + "?error=" + java.net.URLEncoder.encode("Database error", "UTF-8"));
        }
    }

    private void insertFashion(HttpServletRequest r, String table, String dir) throws IOException, ServletException, SQLException {
        String[] names = new String[SLOTS], imgs = new String[SLOTS];
        for (int i = 0; i < SLOTS; i++) {
            names[i] = required(r.getParameter("f" + (i + 1) + "name"), "Every fashion needs a name.");
            imgs[i] = saveImage(r.getPart("f" + (i + 1) + "image"), dir, true);
        }
        StringBuilder cols = new StringBuilder();
        for (int i = 1; i <= SLOTS; i++) cols.append(i > 1 ? "," : "").append("f").append(i).append("name,f").append(i).append("img");
        String sql = "insert into " + table + " (" + cols + ") values (?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection con = DbUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            for (int i = 0; i < SLOTS; i++) { ps.setString(2 * i + 1, names[i]); ps.setString(2 * i + 2, imgs[i]); }
            ps.executeUpdate();
        }
    }

    private void updateFashion(HttpServletRequest r, String table, String dir) throws IOException, ServletException, SQLException {
        int id = intParam(r, "id");
        StringBuilder set = new StringBuilder();
        for (int i = 1; i <= SLOTS; i++) set.append(i > 1 ? "," : "").append("f").append(i).append("name=?,f").append(i)
                .append("img=coalesce(?,f").append(i).append("img)"); // keep the old image when none is uploaded
        String[] names = new String[SLOTS], imgs = new String[SLOTS];
        for (int i = 0; i < SLOTS; i++) {
            names[i] = required(r.getParameter("f" + (i + 1) + "name"), "Every fashion needs a name.");
            imgs[i] = saveImage(r.getPart("f" + (i + 1) + "image"), dir, false);
        }
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("update " + table + " set " + set + " where fid=?")) {
            for (int i = 0; i < SLOTS; i++) { ps.setString(2 * i + 1, names[i]); ps.setString(2 * i + 2, imgs[i]); }
            ps.setInt(2 * SLOTS + 1, id);
            ps.executeUpdate();
        }
    }

    private void insertBodyType(HttpServletRequest r, String table, String dir) throws IOException, ServletException, SQLException {
        String name = required(r.getParameter("name"), "Body type name is required.");
        String img = saveImage(r.getPart("image"), dir, true);
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("insert into " + table + " (bodytypename,bodytypeimage) values (?,?)")) {
            ps.setString(1, name);
            ps.setString(2, img);
            ps.executeUpdate();
        }
    }

    private void delete(String table, String idCol, int id) throws SQLException {
        try (Connection con = DbUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("delete from " + table + " where " + idCol + "=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    /** Saves an uploaded picture under the web app and returns its stored file name, or null if none was sent and it is optional. */
    private String saveImage(Part part, String dir, boolean mandatory) throws IOException {
        if (part == null || part.getSize() == 0 || part.getSubmittedFileName() == null || part.getSubmittedFileName().isEmpty()) {
            if (mandatory) throw new IllegalArgumentException("Please choose an image.");
            return null;
        }
        String original = new File(part.getSubmittedFileName()).getName();
        String ext = original.contains(".") ? original.substring(original.lastIndexOf('.') + 1).toLowerCase(Locale.ROOT) : "";
        if (!ext.matches("jpg|jpeg|png|gif|webp")) throw new IllegalArgumentException("Images must be jpg, png, gif or webp.");
        String base = original.substring(0, original.length() - ext.length() - 1).replaceAll("[^A-Za-z0-9_-]", "_");
        String stored = (base.isEmpty() ? "image" : base) + "_" + System.currentTimeMillis() + "." + ext;
        File folder = new File(getServletContext().getRealPath(dir));
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("Cannot create " + folder);
        try (InputStream in = part.getInputStream()) {
            Files.copy(in, new File(folder, stored).toPath(), StandardCopyOption.REPLACE_EXISTING);
        }
        return stored;
    }

    private static String required(String v, String message) {
        if (v == null || v.trim().isEmpty()) throw new IllegalArgumentException(message);
        return v.trim();
    }

    private static int intParam(HttpServletRequest r, String name) {
        try {
            return Integer.parseInt(r.getParameter(name));
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Invalid id.");
        }
    }
}
