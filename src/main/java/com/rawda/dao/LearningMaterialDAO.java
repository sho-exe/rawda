package com.rawda.dao;

import com.rawda.model.LearningMaterial;
import com.rawda.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

public class LearningMaterialDAO {

    // FR-001 & FR-002: Browse by category and search by keyword
    public List<LearningMaterial> findAll(String category, String keyword) throws SQLException {
        StringBuilder sql = new StringBuilder("SELECT * FROM learning_material WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (category != null && !category.trim().isEmpty() && !"ALL".equalsIgnoreCase(category.trim())) {
            sql.append(" AND category = ?");
            params.add(category.trim().toUpperCase());
        }

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (title LIKE ? OR content LIKE ? OR verified_reference LIKE ?)");
            String pattern = "%" + keyword.trim() + "%";
            params.add(pattern);
            params.add(pattern);
            params.add(pattern);
        }

        sql.append(" ORDER BY material_id DESC");

        List<LearningMaterial> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    // FR-003: View single material detail
    public LearningMaterial findById(int materialId) throws SQLException {
        String sql = "SELECT * FROM learning_material WHERE material_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, materialId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    // FR-014: Moderator create material
    public boolean insert(LearningMaterial m) throws SQLException {
        String sql = "INSERT INTO learning_material " +
                     "(moderator_id, category, title, content, verified_reference, source_url, sync_status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (m.getModeratorId() != null) {
                ps.setInt(1, m.getModeratorId());
            } else {
                ps.setNull(1, Types.INTEGER);
            }
            ps.setString(2, m.getCategory().toUpperCase());
            ps.setString(3, m.getTitle());
            ps.setString(4, m.getContent());
            ps.setString(5, m.getVerifiedReference());
            if (m.getSourceUrl() != null && !m.getSourceUrl().trim().isEmpty()) {
                ps.setString(6, m.getSourceUrl().trim());
            } else {
                ps.setNull(6, Types.VARCHAR);
            }
            ps.setString(7, m.getSyncStatus() != null ? m.getSyncStatus() : "MANUAL");
            return ps.executeUpdate() > 0;
        }
    }

    // FR-014: Moderator update material
    public boolean update(LearningMaterial m) throws SQLException {
        String sql = "UPDATE learning_material " +
                     "SET moderator_id = ?, category = ?, title = ?, content = ?, verified_reference = ?, source_url = ? " +
                     "WHERE material_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (m.getModeratorId() != null) {
                ps.setInt(1, m.getModeratorId());
            } else {
                ps.setNull(1, Types.INTEGER);
            }
            ps.setString(2, m.getCategory().toUpperCase());
            ps.setString(3, m.getTitle());
            ps.setString(4, m.getContent());
            ps.setString(5, m.getVerifiedReference());
            if (m.getSourceUrl() != null && !m.getSourceUrl().trim().isEmpty()) {
                ps.setString(6, m.getSourceUrl().trim());
            } else {
                ps.setNull(6, Types.VARCHAR);
            }
            ps.setInt(7, m.getMaterialId());
            return ps.executeUpdate() > 0;
        }
    }

    // FR-014: Moderator delete material
    public boolean delete(int materialId) throws SQLException {
        String sql = "DELETE FROM learning_material WHERE material_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, materialId);
            return ps.executeUpdate() > 0;
        }
    }

    private LearningMaterial mapRow(ResultSet rs) throws SQLException {
        LearningMaterial m = new LearningMaterial();
        m.setMaterialId(rs.getInt("material_id"));
        int modId = rs.getInt("moderator_id");
        m.setModeratorId(rs.wasNull() ? null : modId);
        m.setCategory(rs.getString("category"));
        m.setTitle(rs.getString("title"));
        m.setContent(rs.getString("content"));
        m.setVerifiedReference(rs.getString("verified_reference"));
        m.setSourceUrl(rs.getString("source_url"));
        m.setSyncStatus(rs.getString("sync_status"));
        m.setLastSyncedAt(rs.getTimestamp("last_synced_at"));
        return m;
    }
}
