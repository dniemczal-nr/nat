package com.netreveal.pages;

import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.pages.EimSearchAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class EimSearchAlertsPage extends CommonNetRevealPage<EimSearchAlertsPage> {

    @FindBy(xpath = "//select[contains(@id,'DOMAIN')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public static EimSearchAlertsPage initEimSearchAlertsPage() {
        return new EimSearchAlertsPage().get();
    }

    public void fillSearchForAlert(EimSearchAlerts eimSearchAlerts) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, eimSearchAlerts.getTypeSubType());
        searchButton.click();
    }

    public void selectFirstAlertAndSaveItsId() {
        waits.waitForElementToBeClickable(By.xpath("(//td[contains(@class, 'SELECT_ALERT')])[1]//a"));
        WebElement alertLink = driver.findElement(
                By.xpath("(//td[contains(@class, 'ROW_LOCK') and not(img)]/.."
                        + "//td[contains(@class, 'SELECT_ALERT')]//a)[1]"));
        saveAlertId(alertLink.getText());
        alertLink.click();
    }

    private void saveAlertId(String id) {
        System.out.println("Get text id:" + id);
        ScenarioDataContainer.getInstance().putValue(alertId, id.replace("Select:", "").trim());
    }
}