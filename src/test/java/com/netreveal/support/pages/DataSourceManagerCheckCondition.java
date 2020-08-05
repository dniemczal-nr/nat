package com.netreveal.support.pages;

public class DataSourceManagerCheckCondition {
    private String dataSourceField = "";
    private String isField = "";
    private String value = "";

    public void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "data source field":
                dataSourceField = value;
                break;
            case "is":
                isField = value;
                break;
            case "value":
                this.value = value;
                break;
            default:
                break;
        }
    }

    public String getDataSourceField() {
        return dataSourceField;
    }

    public String getIsField() {
        return isField;
    }

    public String getValue() {
        return value;
    }
}
