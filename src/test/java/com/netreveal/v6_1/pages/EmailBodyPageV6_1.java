package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractEmailAddressPage;
import com.netreveal.common.pages.AbstractEmailBodyPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EmailBodyPageV6_1 extends AbstractEmailBodyPage {

    @FindBy(xpath = "//h1[@id='main-content']")
    private WebElement emailBodyHeader;

    @FindBy(id = "Next")
    private WebElement nextButton;

    @Override
    public String getEmailBodyHeader() {
        waits.waitForElementVisibility(emailBodyHeader);
        return emailBodyHeader.getText();
    }

    @Override
    public AbstractEmailAddressPage goToEmailAddressPage() {
        waits.waitForElementToBeClickable(nextButton);
        nextButton.click();
        return new EmailAddressPageV6_1().get();
    }
}
