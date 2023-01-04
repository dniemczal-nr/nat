package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertAuditLogPage extends CommonNetRevealPage<AlertAuditLogPage> {

    public static AlertAuditLogPage initAlertAuditLogPage() {
        return new AlertAuditLogPage().get();
    }

    @FindBy(xpath = "(//td[contains(@class, 'COMMENT')])[1]")
    private WebElement lastComment;

    @FindBy(xpath = "//div[contains(text(), 'Date')]")
    private WebElement date;

    @FindBy(xpath = "(//td[contains(@class, 'REASON')])[1]")
    private WebElement lastReason;


    public String getLastComment() {
        return lastComment.getText();
    }

    public String getLastReason() {
        return lastReason.getText();
    }

    public void sortByDate() {
        waits.waitForElementToBeClickableAndClick(date);
    }

}
