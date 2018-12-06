package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealRealTimeTransactionAlerts;
import com.netreveal.common.support.NewRealTimeAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

public class NetRevealRealTimeTransactionAlertsV6_1 extends AbstractNetRevealRealTimeTransactionAlerts {

    @FindBy(id = "NORD_SearchRealTimeAlertsInputSimple__WLM_alertDateEditable_1__FROM")
    private WebElement alertDateFrom;

    @FindBy(xpath = "//*[@id=\"NORD_SearchRealTimeAlertsInputSimple__STATUS_ID\"]")
    private WebElement status;

    @FindBy(id = "Submit_spanicon")
    private WebElement submit;

    @FindBy(id = "NORD_SearchRealTimeAlertOutput_sort0")
    private WebElement alertId;

    private WebElement waitForElementVisibility(By locator) {
        return new WebDriverWait(driver, 70)
                .until(ExpectedConditions.presenceOfElementLocated(locator));
    }

    private void fillSearchFields(NewRealTimeAlerts newRealTimeAlerts) {
        if (!newRealTimeAlerts.getAlertDateFrom().isEmpty()) {
            alertDateFrom.sendKeys(newRealTimeAlerts.getAlertDateFrom());
        }
        if (!newRealTimeAlerts.getStatus().isEmpty()) {
            Select dropDown = new Select(status);
            dropDown.selectByVisibleText(newRealTimeAlerts.getStatus());
        }
    }

    public void fillNewRealTimeAlerts(NewRealTimeAlerts newRealTimeAlerts) {
        fillSearchFields(newRealTimeAlerts);
        submit.click();

    }

    public void searchNewRealTimeAlerts() {
        waitForElementVisibility(By.id("NORD_SearchRealTimeAlertOutput_sort0"));
    }
}