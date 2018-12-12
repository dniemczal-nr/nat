package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public abstract class AbstractNetRevealMainMenuPage extends BasePage<AbstractNetRevealMainMenuPage> {

    @FindBy(id = "menu-item.group_work.path:menu-item.all_alerts.path")
    private WebElement groupWorkAllAlerts;

    @FindBy(id = "menu-item.group_work.path")
    private WebElement groupWorkMenu;

    @FindBy(id = "cbp.logout")
    private WebElement logout;

    public abstract AbstractNetRevealLoginPage clickOnLogout();

    public abstract AbstractNetRevealUserCreatePage goToUserCreateSection();

    public abstract AbstractNetRevealRealTimeTransactionAlertsPage goToRealTimeTransactionAlerts();

    public abstract AbstractNetRevealUserPage goToUserSection();

    public abstract AbstractNetRevealSendTestMessagePage goToSendTestMessageSection();

}
