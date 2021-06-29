package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionDetailsPage extends CommonNetRevealPage<TransactionDetailsPage> {

    public static TransactionDetailsPage initTransactionDetailsPage() {
        return new TransactionDetailsPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'CreateNewAletAndLink')]/img")
    private WebElement linkTransactionToNewAlertButton;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[@class='ab-icon ab-icon-chevron-right']")
    private WebElement goToNextPage;

    @FindBy(xpath = "//input[contains(@id,'Alert_Score')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    private WebElement mainActionHover;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntityRow;

    @FindBy(xpath = "//span[contains(@id,'CreateCaseLinkTxn')]/img")
    private WebElement linkTransactionToNewCaseButton;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//img[contains(@alt,'current case')]")
    private WebElement linkTransactionToCurrentCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseId;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'A')])[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//input[contains(@title,'Description')]")
    private WebElement alertDescriptionFilterCell;

    @FindBy(xpath = "//img[contains(@alt,'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "//input[contains(@title,'Alert Identifier')]")
    private WebElement alertIdentifierFilterCell;

    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFound;

    @FindBy(xpath = "//input[contains(@title,'Name')][contains(@id,'Case')]")
    private WebElement caseNameFilterCell;

    @FindBy(xpath = "//input[contains(@title,'ID')][contains(@id,'Case')]")
    private WebElement caseIdFilterCell;

    public void clickLinkTransactionToNewAlertButton() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToNewAlertButton);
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
        waits.waitForElementVisibility(firstEntityRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkTransactionToNewCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToNewCaseButton);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        caseNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("caseName", uniqueText);
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isRememberedCaseNamePresent() {
        String path = "//td[contains(@class,'CASE_NAME')][contains(text(),'"
                + scenarioDataContainer.getValue("caseName") + "')]";
        waits.waitForElementVisibility(firstEntityRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkTransactionToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToCurrentCaseIcon);
    }

    public void findCaseById(String caseId) {
        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
        searchButton.click();
    }

    public void getFirstCaseId() {
        String caseId = firstCaseId.getText();
        String selectedCaseId = caseId.substring(7);
        scenarioDataContainer.putValue("caseId", selectedCaseId);
    }

    public void selectFirstCase() {
        waits.waitForElementToBeClickableAndClick(firstCaseId);
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public void searchRememberedAlertDescriptionUsingSubsearcher() {
        waits.waitForElementVisibility(alertDescriptionFilterCell);
        alertDescriptionFilterCell.clear();
        waits.waitForElementToBeClickable(alertDescriptionFilterCell);
        alertDescriptionFilterCell.clear();
        alertDescriptionFilterCell.sendKeys(scenarioDataContainer.getValue("sampleText"));
        refreshButton.click();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public void searchRememberedAlertIDUsingSubsearcher() {
        waits.waitForElementToBeClickable(alertIdentifierFilterCell);
        alertIdentifierFilterCell.clear();
        waits.waitForElementToBeClickable(alertIdentifierFilterCell);
        Thread currentThread = Thread.currentThread();
        alertIdentifierFilterCell.sendKeys(scenarioDataContainer.getValue("alertId" + currentThread.getId()));
        if (!utils.isElementPresent(noRecordsFound)) {
            waits.waitForElementVisibility(firstEntityRow);
        }
    }

    public void searchRememberedCaseNameUsingSubsearcher() {
        waits.waitForElementVisibility(caseNameFilterCell);
        caseNameFilterCell.clear();
        waits.waitForElementToBeClickable(caseNameFilterCell);
        caseNameFilterCell.clear();
        caseNameFilterCell.sendKeys(scenarioDataContainer.getValue("caseName"));
        refreshButton.click();
    }

    public void searchRememberedCaseIdUsingSubsearcher() {
        waits.waitForElementVisibility(caseIdFilterCell);
        caseIdFilterCell.clear();
        waits.waitForElementToBeClickable(caseIdFilterCell);
        caseIdFilterCell.clear();
        caseIdFilterCell.sendKeys(scenarioDataContainer.getValue("caseId"));
        refreshButton.click();
    }

    public boolean isRememberedCaseIdPresent() {
        String path = "//td[contains(@class,'CASE_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("caseId") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }
}