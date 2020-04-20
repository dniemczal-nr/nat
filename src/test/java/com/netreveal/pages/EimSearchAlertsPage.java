package com.netreveal.pages;

import com.netreveal.support.EimSearchAlerts;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimSearchAlertsPage extends CommonNetRevealPage<EimSearchAlertsPage> {
    public static EimSearchAlertsPage initEimSearchAlertsPage() {
        return new EimSearchAlertsPage().get();
    }

    @FindBy(xpath = "//select[contains(@id,'DOMAIN')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public void fillSearchForAlert(EimSearchAlerts eimSearchAlerts) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, eimSearchAlerts.getTypeSubType());
        searchButton.click();
    }

}