package com.netreveal.model;

import java.time.LocalDateTime;

public class TestResult {
    private String testId;
    private String messageType;
    private String fieldName;
    private String checkName;
    private String status;
    private String alertId;
    private LocalDateTime timestamp;

    public TestResult() {
    }

    public TestResult(String testId, String messageType, String fieldName, String checkName, 
                     String status, String alertId, LocalDateTime timestamp) {
        this.testId = testId;
        this.messageType = messageType;
        this.fieldName = fieldName;
        this.checkName = checkName;
        this.status = status;
        this.alertId = alertId;
        this.timestamp = timestamp;
    }

    // Getters
    public String getTestId() { return testId; }
    public String getMessageType() { return messageType; }
    public String getFieldName() { return fieldName; }
    public String getCheckName() { return checkName; }
    public String getStatus() { return status; }
    public String getAlertId() { return alertId; }
    public LocalDateTime getTimestamp() { return timestamp; }

    // Setters
    public void setTestId(String testId) { this.testId = testId; }
    public void setMessageType(String messageType) { this.messageType = messageType; }
    public void setFieldName(String fieldName) { this.fieldName = fieldName; }
    public void setCheckName(String checkName) { this.checkName = checkName; }
    public void setStatus(String status) { this.status = status; }
    public void setAlertId(String alertId) { this.alertId = alertId; }
    public void setTimestamp(LocalDateTime timestamp) { this.timestamp = timestamp; }

    @Override
    public String toString() {
        return String.format("%s;%s;%s;%s;%s;%s;%s",
            testId, messageType, fieldName, checkName, status, alertId,
            timestamp != null ? timestamp.toString() : "");
    }
}