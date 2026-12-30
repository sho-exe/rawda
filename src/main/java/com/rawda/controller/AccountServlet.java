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

@WebServlet(urlPatterns = {"/account", "/account/profile", "/account/password"})
public class AccountServlet extends HttpServlet {

    private final UserAccountDAO userDAO = new UserAccountDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        UserAccount sessionUser = (UserAccount) session.getAttribute("currentUser");

        try {
            UserAccount freshUser = userDAO.findById(sessionUser.getUserId());
            if (freshUser != null) {
                session.setAttribute("currentUser", freshUser);
                populatePreferenceAttributes(req, freshUser.getPreferences());
            }
        } catch (SQLException e) {
            req.setAttribute("error", "Unable to refresh account details.");
            populatePreferenceAttributes(req, sessionUser.getPreferences());
        }

        req.getRequestDispatcher("/WEB-INF/views/account.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();
        if ("/account/profile".equals(path)) {
            handleProfileUpdate(req, resp);
        } else if ("/account/password".equals(path)) {
            handlePasswordChange(req, resp);
        }
    }

    // FR-018: Update profile name and UI preferences
    private void handleProfileUpdate(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);
        UserAccount currentUser = (UserAccount) session.getAttribute("currentUser");

        String fullName = req.getParameter("fullName");
        String prefLang = req.getParameter("prefLang");
        String prefText = req.getParameter("prefText");
        String prefTheme = req.getParameter("prefTheme");

        if (fullName == null || fullName.trim().isEmpty() || fullName.trim().length() > 100) {
            resp.sendRedirect(req.getContextPath() + "/account?error=invalid_name");
            return;
        }

        String lang = "BM".equalsIgnoreCase(prefLang) ? "BM" : "EN";
        String text = ("S".equalsIgnoreCase(prefText) || "L".equalsIgnoreCase(prefText))
                ? prefText.toUpperCase() : "M";
        String theme = "DARK".equalsIgnoreCase(prefTheme) ? "DARK" : "LIGHT";

        String prefString = "lang=" + lang + ";text=" + text + ";theme=" + theme;

        try {
            userDAO.updateProfileAndPreferences(currentUser.getUserId(), fullName.trim(), prefString);
            currentUser.setFullName(fullName.trim());
            currentUser.setPreferences(prefString);
            session.setAttribute("currentUser", currentUser);
            session.setAttribute("lang", lang);
            resp.sendRedirect(req.getContextPath() + "/account?success=profile_updated");
        } catch (SQLException e) {
            resp.sendRedirect(req.getContextPath() + "/account?error=profile_failed");
        }
    }

    // FR-019: Change password with BCrypt verification and hashing
    private void handlePasswordChange(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);
        UserAccount currentUser = (UserAccount) session.getAttribute("currentUser");

        String currentPassword = req.getParameter("currentPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        if (currentPassword == null || newPassword == null || confirmPassword == null
                || currentPassword.isEmpty() || newPassword.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/account?error=password_empty");
            return;
        }

        if (newPassword.length() < 8) {
            resp.sendRedirect(req.getContextPath() + "/account?error=password_short");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            resp.sendRedirect(req.getContextPath() + "/account?error=password_mismatch");
            return;
        }

        try {
            UserAccount dbUser = userDAO.findById(currentUser.getUserId());
            if (dbUser == null || !PasswordUtil.verifyPassword(currentPassword, dbUser.getPasswordHash())) {
                resp.sendRedirect(req.getContextPath() + "/account?error=wrong_current_password");
                return;
            }

            String newHash = PasswordUtil.hashPassword(newPassword);
            userDAO.updatePasswordHash(currentUser.getUserId(), newHash);
            currentUser.setPasswordHash(newHash);
            session.setAttribute("currentUser", currentUser);

            resp.sendRedirect(req.getContextPath() + "/account?success=password_updated");
        } catch (SQLException e) {
            resp.sendRedirect(req.getContextPath() + "/account?error=password_failed");
        }
    }

    private void populatePreferenceAttributes(HttpServletRequest req, String prefs) {
        String lang = "EN";
        String text = "M";
        String theme = "LIGHT";

        if (prefs != null) {
            for (String part : prefs.split(";")) {
                String[] kv = part.split("=");
                if (kv.length == 2) {
                    if ("lang".equals(kv[0])) lang = kv[1];
                    if ("text".equals(kv[0])) text = kv[1];
                    if ("theme".equals(kv[0])) theme = kv[1];
                }
            }
        }

        req.setAttribute("prefLang", lang);
        req.setAttribute("prefText", text);
        req.setAttribute("prefTheme", theme);
    }
}
