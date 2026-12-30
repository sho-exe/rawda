package com.rawda.model;

import java.sql.Timestamp;

public class LearningMaterial {
    private int materialId;
    private Integer moderatorId;
    private String category;
    private String title;
    private String content;
    private String verifiedReference;
    private String sourceUrl;
    private String syncStatus;
    private Timestamp lastSyncedAt;

    public int getMaterialId() { return materialId; }
    public void setMaterialId(int materialId) { this.materialId = materialId; }

    public Integer getModeratorId() { return moderatorId; }
    public void setModeratorId(Integer moderatorId) { this.moderatorId = moderatorId; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public String getVerifiedReference() { return verifiedReference; }
    public void setVerifiedReference(String verifiedReference) { this.verifiedReference = verifiedReference; }

    public String getSourceUrl() { return sourceUrl; }
    public void setSourceUrl(String sourceUrl) { this.sourceUrl = sourceUrl; }

    public String getSyncStatus() { return syncStatus; }
    public void setSyncStatus(String syncStatus) { this.syncStatus = syncStatus; }

    public Timestamp getLastSyncedAt() { return lastSyncedAt; }
    public void setLastSyncedAt(Timestamp lastSyncedAt) { this.lastSyncedAt = lastSyncedAt; }
}
