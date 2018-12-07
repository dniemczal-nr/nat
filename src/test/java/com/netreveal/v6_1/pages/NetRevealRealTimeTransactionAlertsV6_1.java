package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetails;
import com.netreveal.common.pages.AbstractNetRevealRealTimeTransactionAlerts;
import com.netreveal.common.support.RealTimeTransactionAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

public class NetRevealRealTimeTransactionAlertsV6_1 extends AbstractNetRevealRealTimeTransactionAlerts {

    @FindBy(id = "NORD_SearchRealTimeAlertsInputSimple__WLM_alertDateEditable_1__FROM")
    private WebElement alertDateFrom;

    @FindBy(id = "NORD_SearchRealTimeAlertsInputSimple__STATUS_ID")
    private WebElement status;

    @FindBy(id = "Submit_spanicon")
    private WebElement submit;

    @FindBy(id = "NORD_SearchRealTimeAlertOutput_sort0")
    private WebElement alertId;

    @FindBy(css = "#NORD_SearchRealTimeAlertOutputrow0 > td:nth-child(3) > a")
    private  WebElement alertIdLink;

    private WebElement waitForElementVisibility(By locator) {
        return new WebDriverWait(driver, 100)
                .until(ExpectedConditions.presenceOfElementLocated(locator));
    }

    private void dropDownSelectByVisibleText(WebElement element, String visibleText) {
        Select dropDown = new Select(element);
        dropDown.selectByVisibleText(visibleText);
    }

    private void fillSearchFields(RealTimeTransactionAlerts realTimeTransactionAlerts) {
        if (!realTimeTransactionAlerts.getAlertDateFrom().isEmpty()) {
            alertDateFrom.sendKeys(realTimeTransactionAlerts.getAlertDateFrom());
        }
        if (!realTimeTransactionAlerts.getStatus().isEmpty()) {
            dropDownSelectByVisibleText(status, realTimeTransactionAlerts.getStatus());
        }
    }

    public void fillRealTimeTransactionAlerts(RealTimeTransactionAlerts realTimeTransactionAlerts) {
        fillSearchFields(realTimeTransactionAlerts);
        submit.click();
    }

    public void searchRealTimeTransactionAlerts() {
        waitForElementVisibility(By.id("NORD_SearchRealTimeAlertOutput_sort0"));
    }

    @Override
    public void selectRealTimeTransactionAlertFromList() {
        Actions actions = new Actions(driver);
        actions.moveToElement(alertIdLink).pause(2000).perform();
        alertIdLink.isSelected();
    }

    @Override
    public AbstractNetRevealRealTimeAlertDetails goToRealTimeAlertDetails() {
        alertIdLink.click();
        return new NetRevealRealTimeAlertDetailsV6_1().get();
    }
}