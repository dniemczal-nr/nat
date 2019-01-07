package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractRealTimeAlertDetailsPage;
import com.netreveal.common.pages.AbstractShowMatchInformationPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ShowMatchInformationV6_1 extends AbstractShowMatchInformationPage {

    @FindBy(xpath = "//h1[@id='main-content']")
    private WebElement showMatchInformationHeader;

    @FindBy(id = "Send")
    private WebElement send;

    @Override
    public String getShowMatchInformationHeader() {
        waits.waitForElementVisibility(showMatchInformationHeader);
        return showMatchInformationHeader.getText();
    }

    @Override
    public AbstractRealTimeAlertDetailsPage goToRealTimeAlertDetailsPage() {
        waits.waitForElementToBeClickable(send);
        send.click();
        return new RealTimeAlertDetailsPageV6_1().get();
    }
}
