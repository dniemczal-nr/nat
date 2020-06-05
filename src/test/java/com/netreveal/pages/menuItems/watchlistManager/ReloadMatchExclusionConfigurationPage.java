package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ReloadMatchExclusionConfigurationPage extends CommonNetRevealPage<ReloadMatchExclusionConfigurationPage> {
    @FindBy(id = "Reload_spanicon")
    private WebElement reloadButton;

    public static ReloadMatchExclusionConfigurationPage initReloadMatchExclusionConfigurationPage() {
        return new ReloadMatchExclusionConfigurationPage().get();
    }

    public void reloadConfiguration() {
        waits.waitForElementToBeClickableAndClick(reloadButton);
    }
}