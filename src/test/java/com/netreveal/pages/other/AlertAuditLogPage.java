package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

public class AlertAuditLogPage extends CommonNetRevealPage<AlertAuditLogPage> {

    public static AlertAuditLogPage initAlertAuditLogPage() {
        return new AlertAuditLogPage().get();
    }

    @FindBy(xpath = "(//td[contains(@class, 'COMMENT')])[1]")
    private WebElement lastComment;

    @FindBy(xpath = "//input[contains(@title, 'Date From')]")
    private WebElement dateFrom;

    @FindBy(xpath = "(//td[contains(@class, 'REASON')])[1]")
    private WebElement lastReason;

    @FindBy(xpath = "(//td[contains(@class, 'ACTION')])[1]")
    private WebElement lastAction;

    public String getLastComment() {
        return lastComment.getText();
    }

    public String getLastReason() {
        return lastReason.getText();
    }

    public String getLastAction() {
        return lastAction.getText();
    }

    public void fillDateFromFieldWithTodayDate() {
        Date today = Calendar.getInstance().getTime();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        sdf.format(today);
        waits.waitForElementToBeClickableAndClick(dateFrom);
        dateFrom.clear();
        dateFrom.sendKeys(today + ", 00:00:00");
    }
}
