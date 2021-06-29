package com.netreveal.support.pages;

public class ReportBuilder {

    private String name;
    private String channel;
    private String dataSource;
    private String category;
    private String dimensionXAxis;
    private String metricYAxis;
    private String seriesGroupedBy;
    private String relativeTimeWindowValue;
    private String relativeTimeWindowUnit;
    private String absoluteTimeWindowFrom;
    private String absoluteTimeWindowTo;
    private String graphType;
    private String createdBy;

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Channel":
                channel = value;
                break;
            case "Data Source":
                dataSource = value;
                break;
            case "Category":
                category = value;
                break;
            case "Dimension (X-axis)":
                dimensionXAxis = value;
                break;
            case "Metric (Y-axis)":
                metricYAxis = value;
                break;
            case "Series (Grouped By)":
                seriesGroupedBy = value;
                break;
            case "Relative Time Window Value":
                relativeTimeWindowValue = value;
                break;
            case "Relative Time Window Unit":
                relativeTimeWindowUnit = value;
                break;
            case "Absolute Time Window From":
                absoluteTimeWindowFrom = value;
                break;
            case "Absolute Time Window To":
                absoluteTimeWindowTo = value;
                break;
            case "Graph Type":
                graphType = value;
                break;
            case "Created By":
                createdBy = value;
                break;
            default:
                break;
        }
    }

    public String getName() {
        return name;
    }

    public String getChannel() {
        return channel;
    }

    public String getDataSource() {
        return dataSource;
    }

    public String getCategory() {
        return category;
    }

    public String getDimensionXAxis() {
        return dimensionXAxis;
    }

    public String getMetricYAxis() {
        return metricYAxis;
    }

    public String getSeriesGroupedBy() {
        return seriesGroupedBy;
    }

    public String getRelativeTimeWindowValue() {
        return relativeTimeWindowValue;
    }

    public String getRelativeTimeWindowUnit() {
        return relativeTimeWindowUnit;
    }

    public String getAbsoluteTimeWindowFrom() {
        return absoluteTimeWindowFrom;
    }

    public String getAbsoluteTimeWindowTo() {
        return absoluteTimeWindowTo;
    }

    public String getGraphType() {
        return graphType;
    }

    public String getCreatedBy() {
        return createdBy;
    }
}
