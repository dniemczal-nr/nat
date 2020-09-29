package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TextNormalizationWatchListRulesPage extends CommonNetRevealPage<TextNormalizationWatchListRulesPage> {

    @FindBy(xpath = "//select[@name = 'LIST_DEFINITION_ID']")
    private WebElement watchListDropdown;

    @FindBy(xpath = "//span[text() = 'Submit']")
    private WebElement submitButton;

    public static TextNormalizationWatchListRulesPage initTextNormalizationWatchListRulesPage() {
        return new TextNormalizationWatchListRulesPage().get();
    }

    public void selectOptionFromWatchListDropdownAndSubmit(String option) {
        waits.waitForElementToBeClickable(watchListDropdown);
        utils.selectElementByVisibleText(watchListDropdown, option);
        waits.waitForElementToBeClickableAndClick(submitButton);
    }
}
