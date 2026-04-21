package com.netreveal.support.caas;

import java.util.List;

public class CaasResponse {
    private String messageId;
    private String refId;
    private String caseId;
    private String code;
    private String description;
    private String overallStatus;

    private List<ScreeningResultItem> screeningResult;
    private List<ErrorItem> errors;
    private List<WarningItem> warnings;

    public String getMessageId() {
        return messageId;
    }

    public void setMessageId(String messageId) {
        this.messageId = messageId;
    }

    public String getRefId() {
        return refId;
    }

    public void setRefId(String refId) {
        this.refId = refId;
    }

    public String getCaseId() {
        return caseId;
    }

    public void setCaseId(String caseId) {
        this.caseId = caseId;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getOverallStatus() {
        return overallStatus;
    }

    public void setOverallStatus(String overallStatus) {
        this.overallStatus = overallStatus;
    }

    public List<ScreeningResultItem> getScreeningResult() {
        return screeningResult;
    }

    public void setScreeningResult(List<ScreeningResultItem> screeningResult) {
        this.screeningResult = screeningResult;
    }

    public List<ErrorItem> getErrors() {
        return errors;
    }

    public void setErrors(List<ErrorItem> errors) {
        this.errors = errors;
    }

    public List<WarningItem> getWarnings() {
        return warnings;
    }

    public void setWarnings(List<WarningItem> warnings) {
        this.warnings = warnings;
    }

}
