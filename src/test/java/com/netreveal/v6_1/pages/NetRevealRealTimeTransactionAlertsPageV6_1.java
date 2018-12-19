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

    private boolean isElementPresent(By by) {
        try {
            driver.findElement(by);
            return true;
        } catch (org.openqa.selenium.NoSuchElementException e) {
            return false;
        }
    }

    private void findUnlockedAlert() {
        String tableXPath = "//form[@name='NORD_SearchRealTimeAlertOutputForm']/table[@class='data medium']";
        WebElement tableElement = driver.findElement(By.xpath(tableXPath));
        List<WebElement> trCollection = tableElement.findElements(By.xpath(tableXPath + "//tr"));
        int rowNum = 0;
        boolean result = false;

        while (!result) {
            for (WebElement trElement : trCollection) {
                if (!isElementPresent(By.xpath(tableXPath + "//tr[@id=\"NORD_SearchRealTimeAlertOutputrow"
                        + rowNum + "\"]"))) {
                    WebElement nextPage = driver.findElement(By.xpath("//form[@name=\"gotoPageForm4904\"]//"
                            + "a/img[@title=\"Go To Next Page\"]"));
                    nextPage.click();
                    waitForElementVisibility(By.xpath((tableXPath + "//tr[@id=\"NORD_SearchRealTimeAlertOutputrow0\""
                            + "]")));
                    rowNum = 0;
                    System.out.println("nie ma wiersza, więc idziemy do 2 strony");
                    continue;
                } else {
                    if (isElementPresent(By.xpath("//tr[@id=\"NORD_SearchRealTimeAlertOutputrow"
                            + rowNum + "\"]/td[1]/img"))) {
                        rowNum++;
                        System.out.println("jest kłódka i wiersz, więc przechodzimy do kolejnego wiersza");
                    } else {
                        WebElement alertIdLink = driver.findElement(By.xpath("//tr[@id=\"NORD_SearchRealTimeAlert"
                                + "Outputrow" + rowNum + "\"]/td[3]/a"));
                        alertIdLink.click();
                        result = true;
                        System.out.println("klikamy w alert id w wierszu bez kłódki");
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