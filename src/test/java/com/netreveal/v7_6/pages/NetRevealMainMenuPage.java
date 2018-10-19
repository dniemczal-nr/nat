package com.netreveal.v7_6.pages;

import com.frameworkium.core.ui.pages.BasePage;
import cucumber.api.java.en.Then;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealMainMenuPage extends BasePage<NetRevealMainMenuPage> {

    @FindBy(id = "menu-item.group_work.path:menu-item.all_alerts.path")
    private WebElement groupWorkAllAlerts;


    @FindBy(id = "menu-item.group_work.path")
    private WebElement groupWorkMenu;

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

    public NetRevealMainMenuPage clickOnGroupWork() {
        groupWorkMenu.click();
        return new NetRevealMainMenuPage().get();
    }

    public NetRevealSearchAlertsPage clickOnAllAlerts() {
        groupWorkAllAlerts.click();
        return new NetRevealSearchAlertsPage().get();
    }
}
