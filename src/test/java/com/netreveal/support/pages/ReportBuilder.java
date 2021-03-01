package com.netreveal.support.pages;

public class ReportBuilder {
    private String channel = "";
    private String dataSource = "";
    private String dimension = "";
    private String graphType = "";
    private String measure = "";
    private String metric = "";
    private String name = "";
    private String series = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Channel":
                channel = value;
                break;
            case "Data Source":
                dataSource = value;
                break;
            case "Graph Type":
                graphType = value;
                break;
            case "Series":
                series = value;
                break;
            case "X-Axis":
                dimension = value;
                break;
            case "Y-Axis":
                metric = value;
                break;
            case "Measure":
                measure = value;
                break;
            case "Name":
                name = value;
                break;
            default:
                break;
        }
    }

    public String getChannel() {
        return channel;
    }

    public String getDataSource() {
        return dataSource;
    }

    public String getGraphType() {
        return graphType;
    }

    public String getSeries() {
        return series;
    }

    public String getXAxis() {
        return dimension;
    }

    public String getYAxis() {
        return metric;
    }

    public String getMeasure() {
        return measure;
    }

    public String getName() {
        return name;
    }
}
