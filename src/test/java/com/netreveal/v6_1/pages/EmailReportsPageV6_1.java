package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractEmailBodyPage;
import com.netreveal.common.pages.AbstractEmailReportsPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class EmailReportsPageV6_1 extends AbstractEmailReportsPage {

    @FindBy(xpath = "//h1[@id='main-content']")
    private WebElement emailReportsHeader;

    @FindBy(id = "WLM_EmailReportChoice__REPORT_TEMP_NAME")
    private WebElement reportTemplateName;

    @FindBy(id = "Next")
    private WebElement nextButton;

    @Override
    public String getEmailReportsHeader() {
        waits.waitForElementVisibility(emailReportsHeader);
        return emailReportsHeader.getText();
    }

    private void dropDownSelectByIndex(WebElement element, String index) {
        Select dropDown = new Select(element);
        dropDown.selectByValue(index);
    }

    @Override
    public void populateReportTemplateName() {
        reportTemplateName.getText();
        if (reportTemplateName != null) {
            dropDownSelectByIndex(reportTemplateName, "0");
        }
    }

    @Override
    public AbstractEmailBodyPage goToEmailBodyPage() {
        waits.waitForElementToBeClickable(nextButton);
        nextButton.click();
        return new  EmailBodyPageV6_1().get();
    }
}
