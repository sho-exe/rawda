package com.rawda.controller;

import com.rawda.dao.UserAccountDAO;
import com.rawda.model.UserAccount;
import com.rawda.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(urlPatterns = {"/login", "/logout", "/register"})
public class AuthServlet extends HttpServlet {

    private final UserAccountDAO userDAO = new UserAccountDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();
        HttpSession session = req.getSession(false);

        if ("/logout".equals(path)) {
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(req.getContextPath() + "/learn");
            return;
        }

        if ("/register".equals(path)) {
            if (session != null && session.getAttribute("currentUser") != null) {
                resp.sendRedirect(req.getContextPath() + "/account");
                return;
            }
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();
        if ("/register".equals(path)) {
            handleRegister(req, resp);
        } else {
            handleLogin(req, resp);
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
            req.setAttribute("error", "Email and password are required.");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        try {
            UserAccount user = userDAO.findByEmail(email.trim().toLowerCase());
            if (user == null || !PasswordUtil.verifyPassword(password, user.getPasswordHash())) {
                req.setAttribute("error", "Invalid email or password.");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
                return;
            }

            if (!"ACTIVE".equalsIgnoreCase(user.getAccountStatus())) {
                req.setAttribute("error", "This account is currently inactive or suspended.");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
                return;
            }

            userDAO.updateLastLogin(user.getUserId());

            HttpSession session = req.getSession(true);
            session.setAttribute("currentUser", user);

            if (user.getPreferences() != null && user.getPreferences().contains("lang=BM")) {
                session.setAttribute("lang", "BM");
            } else {
                session.setAttribute("lang", "EN");
            }

            if (user.isModerator()) {
                resp.sendRedirect(req.getContextPath() + "/moderator");
            } else {
                resp.sendRedirect(req.getContextPath() + "/learn");
            }

        } catch (SQLException e) {
            req.setAttribute("error", "Database error during login. Please try again.");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
        }
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        // Keep form input on validation error
        req.setAttribute("fullName", fullName != null ? fullName.trim() : "");
        req.setAttribute("email", email != null ? email.trim().toLowerCase() : "");

        if (fullName == null || fullName.trim().isEmpty() || fullName.trim().length() > 100) {
            req.setAttribute("error", "Full name is required (max 100 characters).");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        if (email == null || email.trim().isEmpty() || !email.contains("@") || email.trim().length() > 150) {
            req.setAttribute("error", "Please enter a valid email address.");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        if (password == null || password.length() < 8) {
            req.setAttribute("error", "Password must be at least 8 characters.");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Password and confirmation do not match.");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
            return;
        }

        String normalizedEmail = email.trim().toLowerCase();

        try {
            if (userDAO.findByEmail(normalizedEmail) != null) {
                req.setAttribute("error", "An account with this email already exists.");
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
                return;
            }

            HttpSession session = req.getSession(true);
            String sessionLang = "BM".equals(session.getAttribute("lang")) ? "BM" : "EN";

            UserAccount newUser = new UserAccount();
            newUser.setFullName(fullName.trim());
            newUser.setEmail(normalizedEmail);
            newUser.setPasswordHash(PasswordUtil.hashPassword(password));
            newUser.setPreferences("lang=" + sessionLang + ";text=M;theme=LIGHT");

            userDAO.createUser(newUser);
            resp.sendRedirect(req.getContextPath() + "/login?success=registered");

        } catch (SQLException e) {
            req.setAttribute("error", "Unable to create account right now. Please try again.");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
        }
    }
}
