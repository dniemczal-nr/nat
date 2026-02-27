package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.*;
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
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditComment')])[3]/textarea")
    private WebElement thirdLastComment;
    @FindBy(xpath = "//input[contains(@title, 'Date From')]")
    private WebElement dateFrom;
    @FindBy(xpath = "(//td[contains(@class, 'AuditReason')])[1]/span")
    private WebElement lastReason;
    @FindBy(xpath = "(//td[contains(@class, 'AuditReason')])[2]/span")
    private WebElement secondLastReason;
    @FindBy(xpath = "(//td[contains(@class, 'AuditReason')])[3]/span")
    private WebElement thirdLastReason;
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditAction') and not(contains(@class, 'Date'))])[1]/span")
    private WebElement lastAction;
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditAction') and not(contains(@class, 'Date'))])[2]/span")
    private WebElement secondLastAction;
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditAction') and not(contains(@class, 'Date'))])[3]/span")
    private WebElement thirdLastAction;
    @FindBy(xpath = "//td[contains(@class, 'cell_EIM_AuditFromStatus')]")
    private WebElement lastFromAlertStatus;
    @FindBy(xpath = "//td[contains(@class, 'cell_EIM_AuditToStatus')]")
    private WebElement lastToAlertStatus;
    @FindBy(xpath = "//td[contains(@class, 'cell_SNB_WLM_Domain')]")
    private WebElement domainValue;

    @FindBy(xpath = "//div[@id='outerSectionWLM_AlertDetailsAllMatches_EimInt_v46']")
    private WebElement alertDetailsSection;

    @FindBy(xpath = "//span[@class='live_button minMaxButton ab-collapse']")
    private WebElement minimizeButton;

    @FindBy(xpath = "//div[@class='ab-tab-key hidden' and text()='Audit Log']")
    private WebElement auditLogTab;

    @FindBy(xpath = "//ul[@class='tabs multipleTabs nav nav-tabs cs-secondary-tabs ab-key']/li/a[@data-cspid='WLM_AlertDetailsAllMatches_EimInt_v46tab']")
    private WebElement allMatchesTab;

    @FindBy(xpath = "//button[contains(text(), 'Done')]")
    private WebElement doneButton;

    @FindBy(xpath = "//button[contains(text(), 'Now')]")
    private WebElement nowButton;

    public String getLastComment() {
        return lastComment.getText();
    }

    public String getSecondLastComment() {
        return secondLastComment.getText();
    }

    public String getThirdLastComment() {
        return thirdLastComment.getText();
    }


    public String getLastReason() {
        return lastReason.getText();
    }

    public String getLastFromAlertStatus() {
        return lastFromAlertStatus.getText();
    }

    public String getLastToAlertStatus() {
        return lastToAlertStatus.getText();
    }

    public String getDomainAlertStatus() {
        return domainValue.getText();
    }

    public String getLastAction() {
        return lastAction.getText();
    }

    public String getSecondLastReason() {
        return secondLastReason.getText();
    }

    public String getSecondLastAction() {
        return secondLastAction.getText();
    }

    public String getThirdLastReason() {
        return thirdLastReason.getText();
    }

    public String getThirdLastAction() {
        String text = "";
        try {
            text = thirdLastAction.getText();
        } catch (NoSuchElementException ignored) {

        }
        return text;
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

    public void clickMinimizeButton() {
        minimizeButton.click();
    }

    public void clickAuditLogTab() {
        auditLogTab.click();
    }

    public void clickAllMatchesTab() {
        allMatchesTab.click();
    }

    public boolean isAlertDetailsSectionDisplayed() {
        return alertDetailsSection.isDisplayed();
    }
}
