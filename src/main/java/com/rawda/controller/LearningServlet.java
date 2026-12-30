package com.rawda.controller;

import com.rawda.dao.LearningMaterialDAO;
import com.rawda.model.LearningMaterial;
import com.rawda.model.UserAccount;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;
import java.util.List;

@WebServlet(urlPatterns = {
    "/learn",
    "/learn/detail",
    "/moderator",
    "/moderator/save",
    "/moderator/delete"
})
public class LearningServlet extends HttpServlet {

    private final LearningMaterialDAO materialDAO = new LearningMaterialDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();

        if ("/learn".equals(path)) {
            handlePublicHub(req, resp);
        } else if ("/learn/detail".equals(path)) {
            handleMaterialDetail(req, resp);
        } else if ("/moderator".equals(path)) {
            handleModeratorPanel(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();

        if ("/moderator/save".equals(path)) {
            handleModeratorSave(req, resp);
        } else if ("/moderator/delete".equals(path)) {
            handleModeratorDelete(req, resp);
        }
    }

    // FR-001, FR-002 & FR-004
    private void handlePublicHub(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String category = req.getParameter("category");
        if (category == null || category.trim().isEmpty()) {
            category = "ALL";
        }
        String keyword = req.getParameter("keyword");

        req.setAttribute("selectedCategory", category.toUpperCase());
        req.setAttribute("keyword", keyword != null ? keyword : "");

        if ("unauthorized".equals(req.getParameter("error"))) {
            req.setAttribute("error", "Access denied: moderator permissions required.");
        }

        try {
            List<LearningMaterial> materials = materialDAO.findAll(category, keyword);
            req.setAttribute("materials", materials);
        } catch (SQLException e) {
            req.setAttribute("materials", Collections.emptyList());
            req.setAttribute("dbError", "Unable to load learning materials right now. Please retry.");
        }

        req.getRequestDispatcher("/WEB-INF/views/learning-hub.jsp").forward(req, resp);
    }

    // FR-003
    private void handleMaterialDetail(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("id");
        try {
            int id = Integer.parseInt(idParam);
            LearningMaterial material = materialDAO.findById(id);
            if (material == null) {
                req.setAttribute("error", "Learning material not found.");
            } else {
                req.setAttribute("material", material);
            }
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Invalid material identifier.");
        } catch (SQLException e) {
            req.setAttribute("error", "Unable to load material details. Please retry.");
        }

        req.getRequestDispatcher("/WEB-INF/views/learning-detail.jsp").forward(req, resp);
    }

    // FR-014 (Moderator View + Optional Edit Prefill)
    private void handleModeratorPanel(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String keyword = req.getParameter("keyword");
        req.setAttribute("keyword", keyword != null ? keyword : "");

        try {
            List<LearningMaterial> materials = materialDAO.findAll("ALL", keyword);
            req.setAttribute("materials", materials);

            String editIdParam = req.getParameter("editId");
            if (editIdParam != null && !editIdParam.trim().isEmpty()) {
                int editId = Integer.parseInt(editIdParam);
                req.setAttribute("editMaterial", materialDAO.findById(editId));
            }
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Invalid material ID selected for editing.");
        } catch (SQLException e) {
            req.setAttribute("materials", Collections.emptyList());
            req.setAttribute("error", "Unable to load moderation records. Please retry.");
        }

        req.getRequestDispatcher("/WEB-INF/views/moderator-panel.jsp").forward(req, resp);
    }

    // FR-014 (Add or Edit Material)
    private void handleModeratorSave(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        UserAccount moderator = (UserAccount) session.getAttribute("currentUser");

        String idParam = req.getParameter("materialId");
        String category = req.getParameter("category");
        String title = req.getParameter("title");
        String content = req.getParameter("content");
        String verifiedReference = req.getParameter("verifiedReference");
        String sourceUrl = req.getParameter("sourceUrl");

        // Server-side validation
        if (category == null || category.trim().isEmpty()
                || title == null || title.trim().isEmpty()
                || content == null || content.trim().isEmpty()
                || verifiedReference == null || verifiedReference.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/moderator?error=missing_fields");
            return;
        }

        if (sourceUrl != null && !sourceUrl.trim().isEmpty() && !sourceUrl.trim().startsWith("https://")) {
            resp.sendRedirect(req.getContextPath() + "/moderator?error=invalid_url");
            return;
        }

        LearningMaterial m = new LearningMaterial();
        m.setModeratorId(moderator.getUserId());
        m.setCategory(category.trim());
        m.setTitle(title.trim());
        m.setContent(content.trim());
        m.setVerifiedReference(verifiedReference.trim());
        m.setSourceUrl(sourceUrl != null ? sourceUrl.trim() : null);
        m.setSyncStatus("MANUAL");

        try {
            if (idParam != null && !idParam.trim().isEmpty()) {
                m.setMaterialId(Integer.parseInt(idParam));
                materialDAO.update(m);
                resp.sendRedirect(req.getContextPath() + "/moderator?success=updated");
            } else {
                materialDAO.insert(m);
                resp.sendRedirect(req.getContextPath() + "/moderator?success=created");
            }
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/moderator?error=save_failed");
        }
    }

    // FR-014 (Delete Material)
    private void handleModeratorDelete(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        try {
            int materialId = Integer.parseInt(req.getParameter("materialId"));
            materialDAO.delete(materialId);
            resp.sendRedirect(req.getContextPath() + "/moderator?success=deleted");
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/moderator?error=delete_failed");
        }
    }
}
