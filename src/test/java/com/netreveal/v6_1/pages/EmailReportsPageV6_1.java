package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractEmailReportsPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EmailReportsPageV6_1 extends AbstractEmailReportsPage {

    @FindBy(xpath = "//h1[@id='main-content']")
    private WebElement emailReportsHeader;

    @Override
    public String getEmailReportsHeader() {
        waits.waitForElementVisibility(emailReportsHeader);
        return emailReportsHeader.getText();
    }
}
