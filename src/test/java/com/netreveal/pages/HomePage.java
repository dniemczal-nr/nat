package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HomePage extends CommonNetRevealPage<HomePage> {
    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    @FindBy(id = "menu-item.my_work.path:menu-item.my_alerts.path:menu-item.create_alert.path")
    private WebElement linkCreateAlert;

    public boolean isCreateNewAlertOptionPresent() {
        try {
            if (linkCreateAlert.isEnabled()) {
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            return false;
        }
    }

}