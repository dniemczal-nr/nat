package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import cucumber.api.java.en.Then;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.How;

import java.util.stream.Stream;

public class NetRevealMainMenuPage extends BasePage<NetRevealMainMenuPage> {


    @FindBy(id = "menu-item.group_work.path")
    private WebElement groupWorkMenu;

    @FindBy(id = "menu-item.group_work.path:menu-item.all_alerts.path")
    private WebElement groupWorkAllAlerts;

    @FindBy(id = "cbp.logout")
    private WebElement logout;

    @Then("Get NetReveal MainMenu Page")
    public NetRevealMainMenuPage getNetRevealMainMenuPage() {
        return new NetRevealMainMenuPage().get();
    }

    public NetRevealLoginPage clickOnLogout() {
        logout.click();
        return new NetRevealLoginPage().get();
    }
}
