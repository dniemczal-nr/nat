package com.netreveal.support.pages;

public class ReportBuilder {
    private String channel = "";
    private String dataSource = "";
    private String graphType = "";
    private String measure = "";
    private String series = "";
    private String xAxis = "";
    private String yAxis = "";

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
                xAxis = value;
                break;
            case "Y-Axis":
                yAxis = value;
                break;
            case "Measure":
                measure = value;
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
        return xAxis;
    }

    public String getYAxis() {
        return yAxis;
    }

    public String getMeasure() {
        return measure;
    }
}
