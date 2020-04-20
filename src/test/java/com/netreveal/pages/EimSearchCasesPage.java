package com.netreveal.pages;

import com.netreveal.support.EimSearchAlerts;
import com.netreveal.support.EimSearchCases;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimSearchCasesPage extends CommonNetRevealPage<EimSearchCasesPage> {
    public static EimSearchCasesPage initEimSearchCasesPage() {
        return new EimSearchCasesPage().get();
    }

    @FindBy(xpath = "//select[contains(@id,'DOMAIN')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id,'LinkAlertToCase__2')]")
    private WebElement StayOnThisAlert;

    public void fillSearchForCase(EimSearchCases eimSearchCases) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, eimSearchCases.getTypeSubType());
        searchButton.click();
    }



}