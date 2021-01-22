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

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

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

    @FindBy(xpath = "//input[contains(@id,'AlertSubjectSearch_ID')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "(//input[contains(@id,'SearchAlertCreatedBetween')])[1]")
    private WebElement searchDataFrom;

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
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId") + "')]";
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
        String caseName = scenarioDataContainer.getValue("caseName");
        System.out.println(caseName);
        String nextPage = "//a[@title='Go To Next Page']";
        boolean isNextPagePresent = utils.isElementPresent(By.xpath(nextPage));
        boolean nextPageTrigger = false;

        if (isNextPagePresent) {
            while (isNextPagePresent) {
                if (nextPageTrigger) {
                    driver.findElement(By.xpath(nextPage)).click();
                    isNextPagePresent = utils.isElementPresent(By.xpath(nextPage));
                    waits.waitForElementInvisibility(By.xpath(nextPage));
                }
                nextPageTrigger = true;
                if (caseName.length() > 25) {
                    String displayedCaseName = caseName.substring(0, 25);
                    String path = "//td[contains(@class,'Case_Name')]/a[contains(text(),'"
                            + displayedCaseName + "')]";
                    System.out.println(path);
                    if (utils.isElementPresent(By.xpath(path))) {
                        return true;
                    }
                } else {
                    String path = "//td[contains(@class,'Case_Name')]/a[contains(text(),'" + caseName + "')]";
                    System.out.println(path);
                    if (utils.isElementPresent(By.xpath(path))) {
                        return true;
                    }
                }
            }
            return false;
        } else {
            if (caseName.length() > 25) {
                String displayedCaseName = caseName.substring(0, 25);
                String path = "//td[contains(@class,'Case_Name')]/a[contains(text(),'" + displayedCaseName + "')]";
                System.out.println(path);
                return utils.isElementPresent(By.xpath(path));
            } else {
                String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + caseName + "')]";
                System.out.println(path);
                return utils.isElementPresent(By.xpath(path));
            }
        }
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
        alertIdFilterCell.sendKeys(scenarioDataContainer.getValue("alertId"));
        refreshButton.click();
    }

    public void searchForRememberedAlert() {
        if (utils.isElementPresent(maximiseButton)) {
            waits.waitForElementToBeClickableAndClick(maximiseButton);
        }
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
        searchDataFrom.clear();
        searchDataFrom.sendKeys("01/05/2009");
        searchButton.click();
    }
}