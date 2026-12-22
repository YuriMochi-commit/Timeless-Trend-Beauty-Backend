package mycrud;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/** Log in. The admin account comes from TTB_ADMIN_EMAIL / TTB_ADMIN_PASSWORD; everyone else from the user table. */
@WebServlet("/login")
public class login extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = trim(request.getParameter("email")).toLowerCase();
        String password = trim(request.getParameter("password"));
        String role = null;
        String name = null;

        String adminEmail = DbUtil.env("TTB_ADMIN_EMAIL", "admin@gmail.com").toLowerCase();
        String adminPassword = DbUtil.env("TTB_ADMIN_PASSWORD", "123");
        if (email.equals(adminEmail) && java.security.MessageDigest.isEqual(password.getBytes(), adminPassword.getBytes())) {
            role = "admin";
            name = "Admin";
        } else if (!email.isEmpty() && !password.isEmpty()) {
            try {
                signup user = new signupDAO().login(email, password);
                if (user != null) {
                    role = "user";
                    name = user.getName();
                }
            } catch (Exception e) {
                log("Login lookup failed", e);
                response.sendRedirect("login.jsp?error=server");
                return;
            }
        }
        if (role == null) {
            response.sendRedirect("login.jsp?error=1");
            return;
        }
        HttpSession old = request.getSession(false);
        if (old != null) old.invalidate(); // new session id after login
        HttpSession session = request.getSession(true);
        session.setAttribute("user", name);
        session.setAttribute("role", role);
        response.sendRedirect("admin".equals(role) ? "adminindex.jsp" : "index.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("login.jsp");
    }

    private static String trim(String s) {
        return s == null ? "" : s.trim();
    }
}
