package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class AccountDetailsPage extends CommonNetRevealPage<AccountDetailsPage> {
    public static AccountDetailsPage initAccountDetailsPage() {
        return new AccountDetailsPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'EIM_NewExpiryDate')]")
    private WebElement newExpiryDateTextFieldExemptions;

    @FindBy(xpath = "//textarea[contains(@id,'EIM_Comments')]")
    private WebElement commentsTextFieldExemptions;

    @FindBy(xpath = "//span[contains(@id,'AddOrUpdate')]")
    private WebElement addOrUpdateButton;

    @FindBy(xpath = "//input[contains(@id,'MonAccountExpiryDate')]")
    private WebElement newExpiryDateTextFieldMonitors;

    @FindBy(xpath = "//textarea[contains(@id,'MonAccountComments')]")
    private WebElement commentsTextFieldMonitors;

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());
    
    String sampleText = "BEAST text " + timestamp;

    String sampleDate = "31/12/2022";

    public void navigateToTab(String tab) {
        String path = "//li/a[contains(text(),'" + tab + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void overwriteTheExemptionsData() {
        newExpiryDateTextFieldExemptions.clear();
        newExpiryDateTextFieldExemptions.sendKeys(sampleDate);
        commentsTextFieldExemptions.clear();
        commentsTextFieldExemptions.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
    }

    public void addOrUpdateChanges() {
        waits.waitForElementToBeClickableAndClick(addOrUpdateButton);
    }

    public boolean isUpdatedExemptionsDataPresent() {
        String updatedCommentPath = "//td[contains(@class,'ActionComments')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(updatedCommentPath));
    }

    public void overwriteTheMonitorsData() {
        newExpiryDateTextFieldMonitors.clear();
        newExpiryDateTextFieldMonitors.sendKeys(sampleDate);
        commentsTextFieldMonitors.clear();
        commentsTextFieldMonitors.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
    }

    public boolean isUpdatedMonitorsDataPresent() {
        String updatedCommentPath = "//td[contains(@class,'CurrentMonitorsComment')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(updatedCommentPath));
    }
}