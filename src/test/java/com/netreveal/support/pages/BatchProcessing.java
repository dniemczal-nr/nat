package com.netreveal.support.pages;

import java.nio.file.Paths;

public class BatchProcessing {
    private String dataSources;
    private String dataSourceTransfromer;
    private String entireFilePath;

    public void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "data sources":
                dataSources = value;
                break;
            case "data source transformer":
                dataSourceTransfromer = value;
                break;
            case "entire file path":
                entireFilePath = Paths.get(value).toAbsolutePath().toString();
                break;
            default:
                break;
        }
    }

    public String getDataSources() {
        return dataSources;
    }

    public String getDataSourceTransfromer() {
        return dataSourceTransfromer;
    }

    public String getEntireFilePath() {
        return entireFilePath;
    }
}
