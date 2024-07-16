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

    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditComment')])[1]/textarea")
    private WebElement lastComment;

    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditComment')])[2]/textarea")
    private WebElement secondLastComment;

    @FindBy(xpath = "//input[contains(@title, 'Date From')]")
    private WebElement dateFrom;

    @FindBy(xpath = "(//td[contains(@class, 'Reason')])[1]/span")
    private WebElement lastReason;

    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditAction') and not(contains(@class, 'Date'))])[1]/span")
    private WebElement lastAction;

    public String getLastComment() {
        System.out.println(lastComment.getText());
        return lastComment.getText();
    }

    public String getSecondLastComment() {
        System.out.println(secondLastComment.getText());
        return secondLastComment.getText();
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
