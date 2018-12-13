package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetails;
import com.netreveal.common.pages.AbstractNetRevealRealTimeTransactionAlertsPage;
import com.netreveal.common.support.RealTimeTransactionAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.List;

public class NetRevealRealTimeTransactionAlertsPageV6_1 extends AbstractNetRevealRealTimeTransactionAlertsPage {

    @FindBy(id = "NORD_SearchRealTimeAlertsInputSimple__WLM_alertDateEditable_1__FROM")
    private WebElement alertDateFrom;

    @FindBy(id = "NORD_SearchRealTimeAlertsInputSimple__STATUS_ID")
    private WebElement status;

    @FindBy(id = "Submit_spanicon")
    private WebElement submit;

    @FindBy(id = "NORD_SearchRealTimeAlertOutput_sort0")
    private WebElement alertId;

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

    public boolean isElementPresent(By by) {
        try {
            driver.findElement(by);
            return true;
        } catch (org.openqa.selenium.NoSuchElementException e) {
            return false;
        }
    }

    @Override
    public void findUnlockedAlert() {
        WebElement tableElement = driver.findElement(By.xpath("/html/body/table/tbody/tr[2]/td/div/div/div/div"
                + "/div[2]/form/table"));
        List<WebElement> trCollection = tableElement.findElements(By.xpath("/html/body/table/tbody/tr[2]/td"
                + "/div/div/div/div/div[2]/form/table/tbody/tr"));

        int rowNum;
        int colNum;
        rowNum = 0;
        for (WebElement trElement : trCollection) {
            List<WebElement> tdCollection = trElement.findElements(By.xpath("td"));
            colNum = 1;
            for (WebElement tdElement : tdCollection) {
                if (isElementPresent(By.cssSelector("#NORD_SearchRealTimeAlertOutputrow" + rowNum + " > td:nth-child(1)"
                        + " > img"))) {
                    rowNum++;
                    System.out.println("if????");
                } else {
                    colNum++;
                    colNum++;
                    WebElement alertIdLink = driver.findElement(By.xpath("//*[@id=\"NORD_SearchRealTimeAlertOutputrow"
                            + rowNum + "\"]/td[3]/a"));
                    alertIdLink.click();
                    System.out.println("else????");
                    break;
                }
            }
        }
    }

    public AbstractNetRevealRealTimeAlertDetails selectRealTimeTransactionAlertFromList() {
        findUnlockedAlert();
        return new NetRevealRealTimeAlertDetailsV6_1().get();
    }
}