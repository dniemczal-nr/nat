package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;
import java.util.Calendar;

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

    protected Timestamp timestamp = new Timestamp(Calendar.getInstance().getTimeInMillis());

    protected String todayDate = timestamp.toString().split(" ")[0];
    
    String beastUpdateComment = "Beast Comment " + todayDate;

    String beastUpdateExpiryDate = "31/12/2022";

    public void navigateToTab(String tab) {
        String path = "//li/a[contains(text(),'" + tab + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void overwriteTheExemptionsData() {
        newExpiryDateTextFieldExemptions.clear();
        newExpiryDateTextFieldExemptions.sendKeys(beastUpdateExpiryDate);
        commentsTextFieldExemptions.clear();
        commentsTextFieldExemptions.sendKeys(beastUpdateComment);
    }

    public void addOrUpdateChanges() {
        waits.waitForElementToBeClickableAndClick(addOrUpdateButton);
    }

    public boolean isUpdatedExemptionsDataPresent() {
        String updatedExpiryDatePath = "//td[@class='cell_EIM_ExpiresOn'][contains(text(),'" + beastUpdateExpiryDate
                + "')]";
        String updatedCommentPath = "//td[@class='cell_EIM_ActionComments']/textarea[contains(text(),'"
                + beastUpdateComment + "')]";
        boolean result = utils.isElementPresent(By.xpath(updatedExpiryDatePath))
                && utils.isElementPresent(By.xpath(updatedCommentPath));
        return result;
    }

    public void overwriteTheMonitorsData() {
        newExpiryDateTextFieldMonitors.clear();
        newExpiryDateTextFieldMonitors.sendKeys(beastUpdateExpiryDate);
        commentsTextFieldMonitors.clear();
        commentsTextFieldMonitors.sendKeys(beastUpdateComment);
    }

    public boolean isUpdatedMonitorsDataPresent() {
        String updatedExpiryDatePath = "//td[@class='cell_EIM_AccCurrentMonitorsExpiresOn'][contains(text(),'"
                + beastUpdateExpiryDate + "')]";
        String updatedCommentPath = "//td[@class='cell_EIM_AccCurrentMonitorsComment']/textarea[contains(text(),'"
                + beastUpdateComment + "')]";
        boolean result = utils.isElementPresent(By.xpath(updatedExpiryDatePath))
                && utils.isElementPresent(By.xpath(updatedCommentPath));
        return result;
    }
}
