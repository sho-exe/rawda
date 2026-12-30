package com.rawda.filter;

import com.rawda.model.UserAccount;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthRoleFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // No initialization needed
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(true);

        // Global EN / BM language toggle handler
        String setLang = request.getParameter("setLang");
        if ("EN".equalsIgnoreCase(setLang) || "BM".equalsIgnoreCase(setLang)) {
            session.setAttribute("lang", setLang.toUpperCase());
        } else if (session.getAttribute("lang") == null) {
            session.setAttribute("lang", "EN");
        }

        String path = request.getRequestURI().substring(request.getContextPath().length());
        UserAccount currentUser = (UserAccount) session.getAttribute("currentUser");

        // Server-side RBAC: Moderator routes
        if (path.startsWith("/moderator")) {
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            if (!currentUser.isModerator()) {
                response.sendRedirect(request.getContextPath() + "/learn?error=unauthorized");
                return;
            }
        }

        // Server-side auth check: Account routes
        if (path.startsWith("/account")) {
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // No cleanup needed
    }
}
