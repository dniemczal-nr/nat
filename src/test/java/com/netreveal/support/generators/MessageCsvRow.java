package com.netreveal.support.generators;

import java.util.Objects;

public final class MessageCsvRow {
    private final String id;
    private final String dsFieldName;
    private final String suffix;
    private final String hittingValue;
    private final String messageType;
    private final String xpath;
    private final String additionalFieldValue;
    private final String additionalXpath;
    private final String checkName;
    private final String emptyJColumn;
    private final String relatedJiraDefects;
    private final String xpathId;
    private final String realXpath;
    private final String filePath;
    private final String filename;
    private final String present;

    public MessageCsvRow(String id, String dsFieldName, String suffix, String hittingValue, String messageType,
                         String xpath, String additionalFieldValue, String additionalXpath, String checkName,
                         String emptyJColumn, String relatedJiraDefects, String xpathId,
                         String realXpath, String filePath, String filename, String present) {
        this.id = id;
        this.dsFieldName = dsFieldName;
        this.suffix = suffix;
        this.hittingValue = hittingValue;
        this.messageType = messageType;
        this.xpath = xpath;
        this.additionalFieldValue = additionalFieldValue;
        this.additionalXpath = additionalXpath;
        this.checkName = checkName;
        this.emptyJColumn = emptyJColumn;
        this.relatedJiraDefects = relatedJiraDefects;
        this.xpathId = xpathId;
        this.realXpath = realXpath;
        this.filePath = filePath;
        this.filename = filename;
        this.present = present;
    }

    public String id() {
        return id;
    }

    public String dsFieldName() {
        return dsFieldName;
    }

    public String suffix() {
        return suffix;
    }

    public String hittingValue() {
        return hittingValue;
    }

    public String messageType() {
        return messageType;
    }

    public String xpath() {
        return xpath;
    }

    public String additionalFieldValue() {
        return additionalFieldValue;
    }

    public String additionalXpath() {
        return additionalXpath;
    }

    public String checkName() {
        return checkName;
    }

    public String emptyJColumn() {
        return emptyJColumn;
    }

    public String relatedJiraDefects() {
        return relatedJiraDefects;
    }

    public String xpathId() {
        return xpathId;
    }

    public String realXpath() {
        return realXpath;
    }

    public String filePath() {
        return filePath;
    }

    public String filename() {
        return filename;
    }

    public String present() {
        return present;
    }

    @Override
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != this.getClass()) {
            return false;
        }
        var that = (MessageCsvRow) obj;
        return Objects.equals(this.id, that.id)
                && Objects.equals(this.dsFieldName, that.dsFieldName)
                && Objects.equals(this.suffix, that.suffix)
                && Objects.equals(this.hittingValue, that.hittingValue)
                && Objects.equals(this.messageType, that.messageType)
                && Objects.equals(this.xpath, that.xpath)
                && Objects.equals(this.additionalFieldValue, that.additionalFieldValue)
                && Objects.equals(this.additionalXpath, that.additionalXpath)
                && Objects.equals(this.checkName, that.checkName)
                && Objects.equals(this.emptyJColumn, that.emptyJColumn)
                && Objects.equals(this.relatedJiraDefects, that.relatedJiraDefects)
                && Objects.equals(this.xpathId, that.xpathId)
                && Objects.equals(this.realXpath, that.realXpath)
                && Objects.equals(this.filePath, that.filePath)
                && Objects.equals(this.filename, that.filename)
                && Objects.equals(this.present, that.present);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, dsFieldName, suffix, hittingValue, messageType, xpath, additionalFieldValue,
                additionalXpath, checkName, emptyJColumn, relatedJiraDefects, xpathId, realXpath, filePath, filename,
                present);
    }

    @Override
    public String toString() {
        return "MessageCsvRow["
                + "id=" + id + ", "
                + "dsFieldName=" + dsFieldName + ", "
                + "suffix=" + suffix + ", "
                + "hittingValue=" + hittingValue + ", "
                + "messageType=" + messageType + ", "
                + "xpath=" + xpath + ", "
                + "additionalFieldValue=" + additionalFieldValue + ", "
                + "additionalXpath=" + additionalXpath + ", "
                + "checkName=" + checkName + ", "
                + "emptyJColumn=" + emptyJColumn + ", "
                + "relatedJiraDefects=" + relatedJiraDefects + ", "
                + "xpathId=" + xpathId + ", "
                + "realXpath=" + realXpath + ", "
                + "filePath=" + filePath + ", "
                + "filename=" + filename + ", "
                + "present=" + present + ']';
    }
}
