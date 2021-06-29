package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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

    @FindBy(xpath = "//span[@class=' cs-icon cs-icon-chevron-right']")
    private WebElement goToNextPage;

    @FindBy(xpath = "//textarea[contains(@id,'MonAccountComments')]")
    private WebElement commentsTextFieldMonitors;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstAlertRow;

    @FindBy(xpath = "//span[contains(@id,'AlertLinkToAccounts')]/img")
    private WebElement linkAccountToNewAlertButton;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@id,'Alert_Score')]")
    private WebElement scoreField;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    private WebElement mainActionButtonHover;

    @FindBy(xpath = "//span[contains(@id,'CreateCaseAndLink')]/img")
    private WebElement linkAccountToNewCaseButton;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//a[contains(@class,'disabled')][contains(@id,'interactiveListTable')][contains(text(),'Next')]")
    private WebElement disabledNextPageButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntityRow;

    @FindBy(xpath = "//input[contains(@title,'Description')]")
    private WebElement alertDescriptionFilterCell;

    @FindBy(xpath = "//input[contains(@title,'Alert Identifier')]")
    private WebElement alertIdFilterCell;

    @FindBy(xpath = "//img[contains(@alt,'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "//a[contains(@title,'Maximise')]")
    private WebElement maximiseButton;

    @FindBy(xpath = "//td[contains(@class,'closed_vertical')]/div[contains(@id,'AlertsSearch')]/ul/li/a")
    private WebElement alertsSearchMinimiseButton;

    @FindBy(xpath = "//div[contains(@id,'AlertLinkAccounts')]//a[contains(text(),'Matching Alerts')]")
    private WebElement matchingAlertSection;

    @FindBy(xpath = "//input[contains(@id,'AlertSubjectSearch_ID')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "(//input[contains(@id,'SearchAlertCreatedBetween')])[1]")
    private WebElement searchDataFrom;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'SubjectAccountCases')]")
    private WebElement caseSection;

    public void navigateToTab(String tab) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tab + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void overwriteTheExemptionsData() {
        newExpiryDateTextFieldExemptions.clear();
        newExpiryDateTextFieldExemptions.sendKeys(utils.getSampleDate());
        commentsTextFieldExemptions.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        commentsTextFieldExemptions.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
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
        newExpiryDateTextFieldMonitors.sendKeys(utils.getSampleDate());
        commentsTextFieldMonitors.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        commentsTextFieldMonitors.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public boolean isUpdatedMonitorsDataPresent() {
        String updatedCommentPath = "//td[contains(@class,'CurrentMonitorsComment')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(updatedCommentPath));
    }

    public boolean isRememberedAlertDescriptionPresent() {
        String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(firstAlertRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAccountToNewAlertButton() {
        waits.waitForElementToBeClickableAndClick(linkAccountToNewAlertButton);
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickMainActionButtonWithOption(String option) {
        String path = "//span[contains(@id,'MainActionButton')][contains(text(),'" + option + "')]";
        waits.waitForElementToBeClickableAndClick(mainActionButton);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isRememberedAlertIdPresent() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId" + currentThread.getId()) + "')]";
        waits.waitForElementVisibility(firstAlertRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAccountToNewCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkAccountToNewCaseButton);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public boolean isRememberedCaseNamePresent() {
        int i = 2;
        Boolean found = false;
        while (!found) {
            waits.waitForElementVisibility(caseSection);
            String caseName = scenarioDataContainer.getValue("caseName");
            if (caseName.length() > 25) {
                caseName = scenarioDataContainer.getValue("caseName").substring(0,25);
            }
            String nextPagePath = "//a[contains(@title,'Go To Page')][contains(text(),'" + i + "')]";
            String path = "//td[contains(@class,'Case_Name')]/a[contains(text(),'" + caseName + "')]";
            waits.waitForElementVisibility(caseSection);
            found = utils.isElementPresent(By.xpath(path));
            if (found) {
                break;
            } else if (utils.isElementPresent(By.xpath(nextPagePath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(nextPagePath));
                String currentPagePath = "//span[contains(@class,'currentPageNumber')][contains(text(),'" + i + "')]";
                waits.waitForElementVisibility(By.xpath(currentPagePath));
            } else {
                break;
            }
            i++;
        }
        return found;
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void findCaseById(String caseId) {
        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
        searchButton.click();
    }

    public void getFirstCaseName() {
        String caseName = firstCaseName.getText();
        String selectedCaseName = caseName.substring(7);
        scenarioDataContainer.putValue("caseName", selectedCaseName);
    }

    public void selectFirstCase() {
        waits.waitForElementToBeClickableAndClick(firstCaseName);
    }

    public void searchRememberedAlertDescriptionUsingSubsearcher() {
        waits.waitForElementVisibility(alertDescriptionFilterCell);
        waits.waitForElementToBeClickable(alertDescriptionFilterCell);
        alertDescriptionFilterCell.clear();
        alertDescriptionFilterCell.sendKeys(scenarioDataContainer.getValue("sampleText"));
        refreshButton.click();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public void searchRememberedAlertIdUsingSubsearcher() {
        waits.waitForElementVisibility(alertIdFilterCell);
        waits.waitForElementToBeClickable(alertIdFilterCell);
        alertIdFilterCell.clear();
        Thread currentThread = Thread.currentThread();
        alertIdFilterCell.sendKeys(scenarioDataContainer.getValue("alertId" + currentThread.getId()));
        refreshButton.click();
    }

    public void searchForRememberedAlert() {
        waits.waitForElementVisibility(matchingAlertSection);
        if (utils.isElementPresent(alertsSearchMinimiseButton)) {
            waits.waitForElementToBeClickableAndClick(alertsSearchMinimiseButton);
        }
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        Thread currentThread = Thread.currentThread();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId" + currentThread.getId()));
        searchDataFrom.clear();
        searchDataFrom.sendKeys("01/05/2009");
        searchButton.click();
    }
}