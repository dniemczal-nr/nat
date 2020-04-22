package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(xpath = "//div[contains(@class,'success')]")
    private WebElement successLabel;

    @FindBy(xpath = "//span[contains(@class,'AssignedTo')]/input")
    private WebElement assignedTo;

    @FindBy(xpath = "//a[contains(@id,'CaseManagemen')]")
    private WebElement caseManagementLabel;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@name,'CURRENT_CASE_IDENTIFIER')]")
    private WebElement caseIdentifier;

    @FindBy(xpath = "//textarea[contains(@id,'CaseDescription')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'CaseSummary_Update')]")
    private WebElement updateCaseDetailsButton;

    @FindBy(xpath = "//span[contains(@id,'ViewAssembleCaseInformationCaseDetailsEIM_btnEntities')]/img")
    private WebElement entitiesOverlap;

    @FindBy(xpath = "//a[contains(@id,'CaseEntitiesCardstab')]")
    private WebElement cardEntitiesOverlap;

    @FindBy(xpath = "//div[contains(@id,'EIM_CaseEntitiesCards_interactiveListTable_info')]")
    private WebElement endOfTableWithMatchingCards;

    @FindBy(xpath = "//span[contains(@id,'GoToAlertDetails')]/img")
    private WebElement currentAlertButton;

    @FindBy(xpath = "//span[contains(@id,'LinkAlertToCurrentCase')]")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(xpath = "//span[contains(@id,'LinkToCase')]/img")
    private WebElement linkAlertToTheCaseButton;

    @FindBy(xpath = "//input[contains(@name,'ALERT_IDENTIFIER')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'SELECT_ALERT')]/a)[1]")
    private WebElement firstAvailableToSelectAlert;

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//a[contains(@id,'RelatedAlertstab')]")
    private WebElement relatedAlertsTab;

    @FindBy(xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlert;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_AlertStatus')]/span/input")
    private WebElement statusSubsearcher;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_AlertStatus')]/span/button")
    private WebElement statusSubsearcherArrow;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstCheckbox;

    @FindBy(xpath = "//a[contains(text(),'Current Alerts')]")
    private WebElement currentAlertsTab;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_paginate')]")
    private WebElement previousNextButton;

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement minorGroupNameField;

    @FindBy(xpath = "//div[contains(@id,'CaseEntitiesCards_interactiveListTable')][contains(text(),'Showing')]")
    private WebElement endOfCardsTable;

    private String successLabelCorrect = "CFG-20009 - Workflow action completed. ";

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleText = "BEAST text " + timestamp;

    public boolean verifyCaseCreatedSuccessfully() {
        return successLabel.getText().matches(successLabelCorrect);
    }

    public String getAssignedToValue() {
        return assignedTo.getAttribute("value");
    }

    public void openCaseManagementSection() {
        caseManagementLabel.click();
    }

    public void fillCommentField() {
        commentField.sendKeys("BEAST comment");
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(@id,'CaseKeyAction')][contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCorrectButtonPresent(String action) {
        String path = "//span[contains(text(),'" + action + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCorrectIconPresent(String iconName) {
        if (iconName.equals("Link selected alert(s) to the current case")) {
            iconName = "link Alert to current Case";
        }
        String path = "//img[contains(@alt,'" + iconName + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void getCaseIdFromMainContent() {
        waits.waitForElementVisibility(getHeader());
        String caseId = caseIdentifier.getAttribute("value");
        scenarioDataContainer.putValue("caseId", caseId);
    }

    public boolean isAppropriateLinkedAlertStatusPresent(String status) {
        int row = 1;
        while (row <= 20) {
            String path = "(//tr/td[contains(text(),'" + status + "')]/preceding-sibling::td[contains(concat('"
                    + " ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("alertId") + "')])[" + row + "]";
            waits.waitForElementVisibility(By.xpath(path));
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            row++;
        }
        return false;
    }

    public void fillDescriptionField() {
        descriptionField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }

    public boolean isTextEnteredDuringEditionPresent() {
        String updatedDescriptionFieldPath = "//textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(updatedDescriptionFieldPath));
    }

    public boolean isUpdateCaseDetailsButtonPresent() {
        return utils.isElementPresent(updateCaseDetailsButton);
    }

    public void getIntoCardsTab() {
        waits.waitForElementToBeClickableAndClick(entitiesOverlap);
        waits.waitForElementToBeClickableAndClick(cardEntitiesOverlap);
    }

    public boolean isAppropriateCardIdPresent() {
        String path = "//a[contains(text(),'" + scenarioDataContainer.getValue("cardId") + "')]";
        waits.waitForElementVisibility(getHeader());
        waits.waitForElementVisibility(endOfTableWithMatchingCards);
        if (utils.isElementPresent(By.xpath(path))) {
            return true;
        }
        return false;
    }

    public void clickCurrentAlertButton() {
        waits.waitForElementToBeClickableAndClick(currentAlertButton);
    }

    public void clickLinkAlertToTheCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkAlertToTheCaseButton);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectAlert);
    }

    public void fillSearchAlertIdFieldWithSpecificId() {
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void clickOnRelatedAlertsTab() {
        waits.waitForElementToBeClickableAndClick(relatedAlertsTab);
    }

    public void getAlertIdFromFirstAlertInRelatedAlertsTab() {
        waits.waitForElementVisibility(previousNextButton);
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void searchAlertInStatusUsingSubsearcher(String status) {
        waits.waitForElementVisibility(previousNextButton);
        waits.waitForElementVisibility(statusSubsearcher);
        statusSubsearcher.sendKeys(status);
        waits.waitForElementToBeClickableAndClick(statusSubsearcherArrow);
    }

    public void chooseFirstAlertCheckBox() {
        waits.waitForElementToBeClickableAndClick(firstCheckbox);
    }

    public void chooseLinkAlertToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseButton);
    }

    public void getFirstAlertId() {
        waits.waitForElementVisibility(previousNextButton);
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void clickOnCurrentAlertsTab() {
        waits.waitForElementToBeClickableAndClick(currentAlertsTab);
    }

    public boolean isAppropriateAlertIdPresent() {
        waits.waitForElementVisibility(previousNextButton);
        String path = "//a[contains(text(),'" + scenarioDataContainer.getValue("alertId") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableAlertInRelatedAlertTab() {
        waits.waitForElementToBeClickableAndClick(firstAlert);
    }

    public void selectCaseAction(String action) {
        String path = "//a[contains(@class,'textbutton')]/span[contains(text(),'" + action + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void fillRequiredToLinkCaseToNewMinorGroupField() {
        waits.waitForElementVisibility(minorGroupNameField);
        minorGroupNameField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
    }

    public boolean isCardLinkedCase() {
        String path = "//td[contains(@class,'CARD_NUMBER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("cardNumber") + "')]";
        waits.waitForElementVisibility(endOfCardsTable);
        return utils.isElementPresent(By.xpath(path));
    }
}