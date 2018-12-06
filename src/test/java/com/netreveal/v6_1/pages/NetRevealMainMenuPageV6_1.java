package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import com.netreveal.common.pages.AbstractNetRevealMainMenuPage;
import com.netreveal.common.pages.AbstractNetRevealRealTimeTransactionAlerts;
import com.netreveal.common.pages.AbstractNetRevealUserCreatePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class NetRevealMainMenuPageV6_1 extends AbstractNetRevealMainMenuPage {

    @FindBy(id = "home.page:cbp.logout")
    private WebElement logout;

    @FindBy(xpath = "//*[@id=\"eim.cm.com.screen.casemanagement\"]")
    private WebElement wlmInvestigation;

    @FindBy(xpath = "//*[@id=\"eim.cm.com.screen.casemanagement:eim.se.cat.screen.search.main\"]")
    private WebElement search;

    @FindBy(css = "#eim\\2e cm\\2e com\\2e screen\\2e casemanagement\\3a eim\\2e se\\2e cat\\2e screen\\2e search\\"
            + "2e main\\3a eim\\2e se\\2e wlm\\2e screen\\2e search\\2e wlmrealtimealerts")
    private WebElement realTimeTransactionAlerts;

    public AbstractNetRevealLoginPage clickOnLogout() {
        logout.click();
        return new NetRevealLoginPageV6_1().get();
    }

    public AbstractNetRevealUserCreatePage goToUserCreateSection() {
        return new NetRevealUserCreatePageV6_1().get();
    }

    @Override
    public AbstractNetRevealRealTimeTransactionAlerts goToRealTimeTransactionAlerts() {
        Actions actions = new Actions(driver);
        actions.moveToElement(wlmInvestigation).pause(2000).perform();
        actions.moveToElement(search).pause(2000).perform();
        realTimeTransactionAlerts.click();
        return new NetRevealRealTimeTransactionAlertsV6_1().get();
    }
}