package com.netreveal.common.support;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.Select;
import org.testng.mustache.Value;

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


