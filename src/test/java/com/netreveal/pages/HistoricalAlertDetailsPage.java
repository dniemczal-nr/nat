package com.netreveal.pages;

import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;

public class HistoricalAlertDetailsPage extends CommonNetRevealPage<HistoricalAlertDetailsPage> {

    //@FindBy(xpath = "//a[contains(@id, 'VMRO_EIM_Customer_HistoricalAlertDetails') and contains(normalize-space(.), 'Historical Alert Audit Log')]")
    @FindBy(xpath = "//a[contains(@id, 'HistoricalAlert') and contains(normalize-space(.), 'Historical Alert Audit Log')]")
    private WebElement alertAuditLog;

    //@FindBy(xpath = "//a[contains(@id, 'AuditLogtab') and contains(normalize-space(.), 'Historical Alert Audit Log')]")
    //private WebElement alertDetails;

    public static HistoricalAlertDetailsPage initHistoricalAlertDetailsPage() {
        return new HistoricalAlertDetailsPage().get();
    }

    public void alertAuditLogClick() {
        waits.waitForElementToBeClickableAndClick(alertAuditLog);
    }

}