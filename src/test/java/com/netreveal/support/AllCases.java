package com.netreveal.support;

import java.util.Optional;

public class AllCases {
    private String typeSubType;
    private String searchCaseId;
    private String dateFrom;
    private String status;
    private String active;

    void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Case ID":
                searchCaseId = value;
                break;
            case "Date From":
                dateFrom = value;
                break;
            case "Status":
                status = value;
                break;
            case "Active/Inactive":
                active = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return Optional.ofNullable(typeSubType).orElse("");
    }

    public String getSearchCaseId() {
        return Optional.ofNullable(searchCaseId).orElse("");
    }

    public String getDateFrom() {
        return Optional.ofNullable(dateFrom).orElse("");
    }

    public String getStatus() {
        return Optional.ofNullable(status).orElse("");
    }

    public String getActiveInactive() {
        return Optional.ofNullable(active).orElse("");
    }
}
