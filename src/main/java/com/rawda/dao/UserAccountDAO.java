package com.rawda.dao;

import com.rawda.model.UserAccount;
import com.rawda.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserAccountDAO {

    
     // Register a new Platform User account
    public boolean createUser(UserAccount user) throws SQLException {
        String sql = "INSERT INTO user_account " +
                     "(full_name, email, password_hash, role, moderator_level, preferences, account_status) " +
                     "VALUES (?, ?, ?, 'PLATFORM_USER', NULL, ?, 'ACTIVE')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPasswordHash());
            ps.setString(4, user.getPreferences());
            return ps.executeUpdate() > 0;
        }
    }
    
    public UserAccount findByEmail(String email) throws SQLException {
        String sql = "SELECT * FROM user_account WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public UserAccount findById(int userId) throws SQLException {
        String sql = "SELECT * FROM user_account WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public void updateLastLogin(int userId) throws SQLException {
        String sql = "UPDATE user_account SET last_login_at = NOW() WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.executeUpdate();
        }
    }

    // FR-018: Update user profile name and preferences
    public boolean updateProfileAndPreferences(int userId, String fullName, String preferences) throws SQLException {
        String sql = "UPDATE user_account SET full_name = ?, preferences = ? WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, fullName);
            ps.setString(2, preferences);
            ps.setInt(3, userId);
            return ps.executeUpdate() > 0;
        }
    }

    // FR-019: Update cryptographically hashed password
    public boolean updatePasswordHash(int userId, String newPasswordHash) throws SQLException {
        String sql = "UPDATE user_account SET password_hash = ? WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPasswordHash);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        }
    }

    private UserAccount mapRow(ResultSet rs) throws SQLException {
        UserAccount u = new UserAccount();
        u.setUserId(rs.getInt("user_id"));
        u.setFullName(rs.getString("full_name"));
        u.setEmail(rs.getString("email"));
        u.setPasswordHash(rs.getString("password_hash"));
        u.setRole(rs.getString("role"));
        u.setModeratorLevel(rs.getString("moderator_level"));
        u.setPreferences(rs.getString("preferences"));
        u.setAccountStatus(rs.getString("account_status"));
        u.setCreatedAt(rs.getTimestamp("created_at"));
        u.setLastLoginAt(rs.getTimestamp("last_login_at"));
        return u;
    }
}
