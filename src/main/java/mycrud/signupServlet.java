package mycrud;

import java.io.IOException;
import java.net.URLEncoder;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/** Create an account, then send the person to the login page. */
@WebServlet("/signup")
public class signupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = v(request.getParameter("name"));
        String email = v(request.getParameter("email")).toLowerCase();
        String password = v(request.getParameter("password"));
        String confirm = request.getParameter("cpassword");

        String problem = null;
        if (name.isEmpty()) problem = "Please enter your name.";
        else if (!email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) problem = "Please enter a valid email address.";
        else if (password.length() < 6) problem = "Password must be at least 6 characters.";
        else if (confirm != null && !confirm.equals(password)) problem = "Passwords do not match.";
        try {
            signupDAO dao = new signupDAO();
            if (problem == null && dao.emailExists(email)) problem = "This email is already registered.";
            if (problem == null) {
                signup s = new signup();
                s.setName(name);
                s.setEmail(email);
                s.setPassword(password);
                dao.savesignup(s);
                response.sendRedirect("login.jsp?registered=1");
                return;
            }
        } catch (Exception e) {
            log("Signup failed", e);
            problem = "Sorry, we could not create the account. Please try again later.";
        }
        response.sendRedirect("signup.jsp?error=" + URLEncoder.encode(problem, "UTF-8"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("signup.jsp");
    }

    private static String v(String s) {
        return s == null ? "" : s.trim();
    }
}
