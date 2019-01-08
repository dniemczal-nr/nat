package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractEmailAddressPage;
import com.netreveal.common.pages.AbstractShowMatchInformationPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EmailAddressPageV6_1 extends AbstractEmailAddressPage {

    @FindBy(xpath = "//h1[@id='main-content']")
    private WebElement emailAddressHeader;

    @FindBy(id = "Next")
    private WebElement nextButton;

    @Override
    public String getEmailAddressHeader() {
        waits.waitForElementVisibility(emailAddressHeader);
        return emailAddressHeader.getText();
    }

    @Override
    public AbstractShowMatchInformationPage goToShowMatchInformationPage() {
        waits.waitForElementToBeClickable(nextButton);
        nextButton.click();
        return new ShowMatchInformationV6_1().get();
    }
}
