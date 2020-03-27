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

    @FindBy(xpath = "//input[@id='EIM_AccExemptAccount__EIM_NewExpiryDate']")
    private WebElement newExpiryDateTextFieldExemptions;

    @FindBy(xpath = "//textarea[@id='EIM_AccExemptAccount__EIM_Comments']")
    private WebElement commentsTextFieldExemptions;

    @FindBy(id = "EIM_AccExemptAccountEIM_AccExemptAddOrUpdate0_spanicon")
    private WebElement addOrUpdateExemptionsButton;

    @FindBy(id = "EIM_AccMonAccountEIM_AccMonitorAddOrUpdate0_spanicon")
    private WebElement addOrUpdateMonitorsButton;

    @FindBy(xpath = "//input[@id='EIM_AccMonAccount__EIM_AccMonAccountExpiryDate']")
    private WebElement newExpiryDateTextFieldMonitors;

    @FindBy(xpath = "//textarea[@id='EIM_AccMonAccount__EIM_AccMonAccountComments']")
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

    public void addOrUpdateExemptionsChanges() {
        waits.waitForElementToBeClickableAndClick(addOrUpdateExemptionsButton);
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

    public void addOrUpdateMonitorsChanges() {
        waits.waitForElementToBeClickableAndClick(addOrUpdateMonitorsButton);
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
