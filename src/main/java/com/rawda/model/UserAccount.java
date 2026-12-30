package com.rawda.model;

import java.sql.Timestamp;

public class UserAccount {
    private int userId;
    private String fullName;
    private String email;
    private String passwordHash;
    private String role;
    private String moderatorLevel;
    private String preferences;
    private String accountStatus;
    private Timestamp createdAt;
    private Timestamp lastLoginAt;

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getModeratorLevel() { return moderatorLevel; }
    public void setModeratorLevel(String moderatorLevel) { this.moderatorLevel = moderatorLevel; }

    public String getPreferences() { return preferences; }
    public void setPreferences(String preferences) { this.preferences = preferences; }

    public String getAccountStatus() { return accountStatus; }
    public void setAccountStatus(String accountStatus) { this.accountStatus = accountStatus; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getLastLoginAt() { return lastLoginAt; }
    public void setLastLoginAt(Timestamp lastLoginAt) { this.lastLoginAt = lastLoginAt; }

    public boolean isModerator() {
        return "CONTENT_MODERATOR".equalsIgnoreCase(this.role);
    }
}
