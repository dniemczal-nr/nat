package com.netreveal.support.helperRecords;

public class MxMessage {
    private String uniqueId;
    private String expectedMatch;
    private String transactionId;
    private String filePath;

    public String getFilePath() {
        return filePath;
    }

    public void setFilePath(String filePath) {
        this.filePath = filePath;
    }

    public String getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }

    public String getExpectedMatch() {
        return expectedMatch;
    }

    public void setExpectedMatch(String expectedMatch) {
        this.expectedMatch = expectedMatch;
    }

    public String getUniqueId() {
        return uniqueId;
    }

    public void setUniqueId(String uniqueId) {
        this.uniqueId = uniqueId;
    }
}
