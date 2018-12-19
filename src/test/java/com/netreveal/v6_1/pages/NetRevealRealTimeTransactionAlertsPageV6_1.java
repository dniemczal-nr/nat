package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetailsPage;
import com.netreveal.common.pages.AbstractNetRevealRealTimeTransactionAlertsPage;
import com.netreveal.common.support.RealTimeTransactionAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.List;

public class NetRevealRealTimeTransactionAlertsPageV6_1 extends AbstractNetRevealRealTimeTransactionAlertsPage {

    public static final String TABLE_X_PATH = "//form[@name='NORD_SearchRealTimeAlertOutputForm']/table[@class"
            + "='data medium']";

    @FindBy(id = "NORD_SearchRealTimeAlertsInputSimple__WLM_alertDateEditable_1__FROM")
    private WebElement alertDateFrom;

    @FindBy(id = "NORD_SearchRealTimeAlertsInputSimple__STATUS_ID")
    private WebElement status;

    @FindBy(id = "Submit_spanicon")
    private WebElement submit;

    @FindBy(id = "NORD_SearchRealTimeAlertOutput_sort0")
    private WebElement alertId;

    @FindBy(xpath = "//form[@name=\"gotoPageForm4904\"]//a/img[@title=\"Go To Next Page\"]")
    private WebElement nextPage;

    @FindBy(xpath = TABLE_X_PATH)
    private WebElement table;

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

    private boolean isElementPresent(By by) {
        try {
            driver.findElement(by);
            return true;
        } catch (org.openqa.selenium.NoSuchElementException e) {
            return false;
        }
    }

    private void findUnlockedAlert() {
        List<WebElement> tableRowsList = table.findElements(By.xpath(TABLE_X_PATH + "//tr"));
        int rowNum = 0;
        boolean rowWithLockedAlertFound = true;

        while (rowWithLockedAlertFound) {
            for (WebElement tableRow : tableRowsList) {
                if (!isElementPresent(By.xpath(TABLE_X_PATH + "//tr[@id=\"NORD_SearchRealTimeAlertOutputrow"
                        + rowNum + "\"]"))) {
                    nextPage.click();
                    waitForElementVisibility(By.xpath((TABLE_X_PATH + "//tr[@id=\"NORD_SearchRealTimeAlertOutputrow0\""
                            + "]")));
                    rowNum = 0;
                } else {
                    if (isElementPresent(By.xpath("//tr[@id=\"NORD_SearchRealTimeAlertOutputrow"
                            + rowNum + "\"]/td[1]/img"))) {
                        rowNum++;
                    } else {
                        WebElement alertIdLink = driver.findElement(By.xpath("//tr[@id=\"NORD_SearchRealTimeAlert"
                                + "Outputrow" + rowNum + "\"]/td[3]/a"));
                        alertIdLink.click();
                        rowWithLockedAlertFound = false;
                        break;
                    }
                }
            }
        }
    }

    public AbstractNetRevealRealTimeAlertDetailsPage selectRealTimeTransactionAlertFromList() {
        findUnlockedAlert();
        return new NetRevealRealTimeAlertDetailsPageV6_1().get();
    }
}