package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimSearchDisclosuresPage extends CommonNetRevealPage<EimSearchDisclosuresPage> {
    public static EimSearchDisclosuresPage initEimSearchDisclosuresPage() {
        return new EimSearchDisclosuresPage().get();
    }

    @FindBy(xpath = "//select[@name = 'STATUS_ID']")
    private WebElement disclosureStatusDropdown;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public void selectOptionFromDisclosureStatusDropdown(String option) {
        waits.waitForElementToBeClickable(disclosureStatusDropdown);
        utils.selectElementByVisibleText(disclosureStatusDropdown, option);
    }

    public void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }
}
