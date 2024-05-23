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

    @FindBy(xpath = "//button[contains(text(), 'Done')]")
    private WebElement doneButton;

    @FindBy(xpath = "//button[contains(text(), 'Now')]")
    private WebElement nowButton;

    public String getLastComment() {
        return lastComment.getText();
    }

    public String getLastReason() {
        return lastReason.getText();
    }

    public void fillDateFromFieldWithTodayDate() {
        Date today = Calendar.getInstance().getTime();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy, HH:mm:ss");
        waits.waitForElementToBeClickableAndClick(dateFrom);
        try {
            String twoMinutesBeforeDate = utils.getDateWithMinutesChanged(sdf.format(today),
                    "dd/MM/yyyy, HH:mm:ss", -2);
            dateFrom.clear();
            dateFrom.sendKeys(twoMinutesBeforeDate);
            doneButton.click();
        } catch (Exception ex) {
            nowButton.click();
        }
    }
}
