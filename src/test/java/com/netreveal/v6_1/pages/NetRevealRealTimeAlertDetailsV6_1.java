package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetails;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class NetRevealRealTimeAlertDetailsV6_1 extends AbstractNetRevealRealTimeAlertDetails {

    @FindBy(id = "NORD_WLMRTAlertDetails_1tab")
    private WebElement realTimeAlertDetailsHeader;

    @FindBy(css = "body > div.warning")
    private WebElement alertLocked;


    @Override
    public String getRealTimeAlertDetailsHeader() {
        if (alertLocked.isDisplayed()
                && !alertLocked.getText().isEmpty()
                && alertLocked.getText().contains("has been locked by user")) {
            System.out.println("The selected alert is locked.");
            return null;
        } else {
            Actions actions = new Actions(driver);
            actions.moveToElement(realTimeAlertDetailsHeader).pause(1000).perform();
            return realTimeAlertDetailsHeader.getText();
        }

    }
}
