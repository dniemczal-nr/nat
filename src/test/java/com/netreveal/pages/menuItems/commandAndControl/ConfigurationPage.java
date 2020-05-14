package com.netreveal.pages.menuItems.commandAndControl;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ConfigurationPage extends CommonNetRevealPage<ConfigurationPage> {

    @FindBy(xpath = "//span[contains(@id, \"channel_add_button\")]")
    private WebElement addChannelButton;

    @FindBy(xpath = "//table[contains(@id, \"sys_cc_channel_list_section_listTable\")]/tbody/tr[2]/td[contains"
            + "(@class, \"channel_name\")]/a")
    private WebElement firstChannelNameOnChannelsList;

    public static ConfigurationPage initConfigurationPage() {
        return new ConfigurationPage().get();
    }

    public void goToAddChannelScreen() {
        waits.waitForElementToBeClickableAndClick(addChannelButton);
    }

    public void selectFirstChannelFromChannelsList() {
        waits.waitForElementToBeClickableAndClick(firstChannelNameOnChannelsList);
    }
}
