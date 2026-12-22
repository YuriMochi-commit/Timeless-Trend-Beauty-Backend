package mycrud;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/** Only a logged-in admin may open admin pages or the admin servlets. */
@WebFilter(urlPatterns = {"/admin*.jsp", "/admin/*"})
public class AdminFilter implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpSession session = request.getSession(false);
        if (session != null && "admin".equals(session.getAttribute("role"))) {
            chain.doFilter(req, res);
        } else {
            ((HttpServletResponse) res).sendRedirect(request.getContextPath() + "/login.jsp?error=admin");
        }
    }
}
