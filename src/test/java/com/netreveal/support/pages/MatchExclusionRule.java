package com.netreveal.support.pages;

import org.apache.commons.lang3.RandomStringUtils;

public class MatchExclusionRule {

    private String dataSource;
    private String dataSourceField;
    private String description;
    private boolean enabled;
    private String list;
    private String listEntityId;
    private String listIndex;
    private String matchExclusionTerm;
    private String name;
    private String saveAction;
    private String watchlistExpression;

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value.equals("any") ? RandomStringUtils.randomAlphanumeric(12) : value;
                break;
            case "Match Exclusion Term":
                matchExclusionTerm = value;
                break;
            case "List":
                list = value;
                break;
            case "List Index":
                listIndex = value;
                break;
            case "List Entity ID":
                listEntityId = value;
                break;
            case "Watchlist Expression":
                watchlistExpression = value;
                break;
            case "Description":
                description = value;
                break;
            case "enabled":
                enabled = value.equals("Y");
                break;
            case "Data Source":
                dataSource = value;
                break;
            case "Data Source Field":
                dataSourceField = value;
                break;
            case "Save action":
                saveAction = value;
                break;
            default:
                break;
        }
    }

    public String getName() {
        return name;
    }

    public String getMatchExclusionTerm() {
        return matchExclusionTerm;
    }

    public String getList() {
        return list;
    }

    public String getListIndex() {
        return listIndex;
    }

    public String getListEntityId() {
        return listEntityId;
    }

    public String getWatchlistExpression() {
        return watchlistExpression;
    }

    public String getDescription() {
        return description;
    }

    public String getDataSource() {
        return dataSource;
    }

    public boolean getEnabled() {
        return enabled;
    }

    public String getDataSourceField() {
        return dataSourceField;
    }

    public String getSaveAction() {
        return saveAction;
    }
}