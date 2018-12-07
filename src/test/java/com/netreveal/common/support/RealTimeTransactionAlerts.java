package com.netreveal.common.support;

public class RealTimeTransactionAlerts {
    private String alertDateFrom;
    private String status;


    public String getAlertDateFrom() {
        return alertDateFrom;
    }

    public String getStatus() {
        return status;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Alert Date (From)":
                alertDateFrom = value;
                break;
            case "Status":
                status = value;
                break;
            default:
                break;
        }
    }
}


