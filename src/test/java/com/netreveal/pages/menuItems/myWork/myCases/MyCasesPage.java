package com.netreveal.pages.menuItems.myWork.myCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.MyCases;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class MyCasesPage extends CommonNetRevealPage<MyCasesPage> {
    public static MyCasesPage initMyCasesPage() {
        return new MyCasesPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//a[contains(@class,'minMaxButton')]")
    private WebElement minMaxButton;

    @FindBy(xpath = "//input[contains(@name,'CREATION_TIMESTAMP_FROM')]")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "//input[contains(@id,'SearchCaseIncludeName')]")
    private WebElement caseName;

    @FindBy(xpath = "//img[contains(@alt,'Create New Case')]")
    private WebElement createNewCaseButton;

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void fillMyAlertsFields(MyCases myCases) {
        waits.waitForElementVisibility(createdBetweenFrom);
        createdBetweenFrom.sendKeys(myCases.getCreateBetweenFrom());
    }

    public void clickCreateNewCaseButton() {
        waits.waitForElementToBeClickableAndClick(createNewCaseButton);
    }
}