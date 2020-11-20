package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TextNormalizationDataSourceRulesPage extends CommonNetRevealPage<TextNormalizationDataSourceRulesPage> {

    @FindBy(xpath = "//select[contains(@name, 'DATA_SOURCE')]")
    private WebElement selectDataSourceDropdown;

    @FindBy(xpath = "//span[text() = 'Submit']")
    private WebElement submitButton;

    public static TextNormalizationDataSourceRulesPage initTextNormalizationDataSourceRulesPage() {
        return new TextNormalizationDataSourceRulesPage().get();
    }

    public void selectOptionFromSelectDataSourceDropdown(String option) {
        utils.selectElementByVisibleText(selectDataSourceDropdown, option);
        waits.waitForElementToBeClickableAndClick(submitButton);
    }
}
