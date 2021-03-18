package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CustomerDetailsPage extends CommonNetRevealPage<CustomerDetailsPage> {

    public static CustomerDetailsPage initCustomerDetailsPage() {
        return new CustomerDetailsPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,'AssocInfo')][contains(text(),'Associated Information')]")
    private WebElement associatedInformationTab;

    @FindBy(xpath = "//a[contains(@title,'Add New Associated Information Item')]/img")
    private WebElement addItemButton;

    @FindBy(xpath = "//span[contains(@id,'AddArrestDetailItem')]")
    private WebElement arrestDetailsOption;

    @FindBy(xpath = "//span[contains(text(),'Add Arrest Details')]")
    private WebElement addArrestDetailsHeader;

    @FindBy(xpath = "//input[contains(@id,'ArrestDetails_DateCharged')]")
    private WebElement dateChargedField;

    @FindBy(xpath = "//span[contains(text(),'Edit Arrest Details')]")
    private WebElement editArrestDetailsHeader;

    @FindBy(xpath = "//input[contains(@id,'ArrestDetails_ChargeOffence')]")
    private WebElement chargedOffenceField;

    @FindBy(xpath = "//span[contains(@id,'AssociatedInformation')][contains(text(),'Save')]")
    private WebElement saveAssociatedInformationButton;

    @FindBy(xpath = "//span[contains(@id,'AssociatedParty')][contains(text(),'Save')]")
    private WebElement saveAssociatedPartyButton;

    @FindBy(xpath = "//span[contains(@id,'Relationships')][contains(text(),'Save')]")
    private WebElement saveRelationshipStatusButton;

    @FindBy(xpath = "//a[contains(@id,'EditAssociatedInformationArrestDetails')]/img")
    private WebElement arrestDetailsEditingSectionButton;

    @FindBy(xpath = "//span[contains(@id,'DeleteAssociatedInformation')]")
    private WebElement deleteButton;

    @FindBy(xpath = "(//a[contains(@class,'node')]/br)[1]")
    private WebElement firstAvailableInformationInAssociatedInformationTab;

    @FindBy(xpath = "(//img[contains(@alt,'NODE_TITLE')])[1]")
    private WebElement firstAvailableEditingSection;

    @FindBy(xpath = "//span[contains(@id,'ArrestDetailsCopy')]")
    private WebElement copyButton;

    @FindBy(xpath = "//a[contains(@id,'AddNew')]/img")
    private WebElement createNewAssociatedPartyArrow;

    @FindBy(xpath = "//span[contains(@id,'AddNew')][contains(text(),'Personal')]")
    private WebElement personalOptionOfNewAssociatedParty;

    @FindBy(xpath = "//span[contains(text(),'New Associated Party')]")
    private WebElement newAssociatedPartyHeader;

    @FindBy(xpath = "//input[contains(@id,'CustomerAssociatedParty_LastName')]")
    private WebElement associatedPartyLastNameField;

    @FindBy(xpath = "//div[contains(@class,'success')][contains(text(),'Workflow action completed')]")
    private WebElement workflowActionCompletedLabel;

    @FindBy(xpath = "(//a[contains(@id,'Association')]/img)[1]")
    private WebElement firstRelatedAsButton;

    @FindBy(xpath = "//th[contains(@class,'ASSOCIATED_PARTY_TYPE')]")
    private WebElement associatedPartyTypeColumn;

    @FindBy(xpath = "//tr[contains(@role,'row')][contains(@class,'odd')]")
    private WebElement firstAssoPartyRow;

    @FindBy(xpath = "//div[contains(text(),'Showing')]")
    private WebElement endOfAssoPartyTable;

    @FindBy(xpath = "//span[contains(text(),'is Related to Customer')]")
    private WebElement typeOfRelationshipHeader;

    @FindBy(xpath = "//select[contains(@id,'LINKED')]")
    private WebElement relationshipTypeDropdown;

    @FindBy(xpath = "//select[contains(@id,'RELATIONSHIP_STATUS')]")
    private WebElement relationshipStatusDropdown;

    @FindBy(xpath = "//select[contains(@id,'RELATIONSHIP_STATUS')]/option[contains(@value,'C')]"
            + "[contains(@selected,'selected')]")
    private WebElement currentRelationshipStatusOptionSelected;

    @FindBy(xpath = "//select[contains(@id,'RELATIONSHIP_STATUS')]/option[contains(@value,'C')]")
    private WebElement currentRelationshipStatusOption;

    @FindBy(xpath = "//select[contains(@id,'RELATIONSHIP_STATUS')]/option[contains(@value,'P')]")
    private WebElement pastRelationshipStatusOption;

    @FindBy(xpath = "//select[contains(@id,'LINKED')]/option[contains(text(),'Business')]")
    private WebElement businessRelationshipType;

    @FindBy(xpath = "//td[contains(@class,'LINKED_AS')][contains(text(),'Business')]")
    private WebElement businessRelationshipTypeOfCustomerToCustomer;

    @FindBy(xpath = "//td[contains(@class,'RELATED_AS')][contains(text(),'Business')]")
    private WebElement businessRelationshipTypeOfCustomerToAssociatedParty;

    @FindBy(xpath = "//span[contains(@id,'addNote')]/img")
    private WebElement addNoteIcon;

    @FindBy(xpath = "//textarea[contains(@id,'AddNoteText')]")
    private WebElement noteTextField;

    @FindBy(xpath = "//span[contains(text(),'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//img[contains(@alt,'Link another Customer')]")
    private WebElement linkAnotherCustomerButton;

    @FindBy(xpath = "//select[contains(@id,'CUSTOMER_TYPE')]")
    private WebElement customerTypeDropdown;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CUSTOMER')])[1]/a")
    private WebElement firstAvailableCustomer;

    @FindBy(xpath = "(//td[contains(@class,'ID')])[1]")
    private WebElement firstCustomerId;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable')]/a[contains(@id,'previous')]")
    private WebElement endOfInteractiveTable;

    @FindBy(xpath = "//span[contains(@id,'LinkAnExistingParty')]/img")
    private WebElement linkAnotherAssociatedPartyButton;

    @FindBy(xpath = "//input[contains(@name,'ASSOCIATED_PARTY_NAME')]")
    private WebElement associatedPartyNameField;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]")
    private WebElement firstAssociatedPartyName;

    @FindBy(xpath = "(//th[contains(@class,'ASSOCIATED_PARTY_NAME')]/div)[1]")
    private WebElement associatedPartyNameColumn;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]")
    private WebElement firstAssociatedPartyNameOnCustDetails;

    @FindBy(xpath = "//td[contains(@class,'UNLINK')]/a")
    private WebElement unlinkButton;

    @FindBy(xpath = "//input[contains(@name,'NEW_EXPIRY_DATE')]")
    private WebElement newExpiryDateField;

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id,'AddOrUpdate')]")
    private WebElement addOrUpdateButton;

    @FindBy(xpath = "//span[contains(@id,'AlertLinkCustomer')]/img")
    private WebElement linkCustomerToNewAlertButton;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntityRow;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'Score')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'AddCase')]/img")
    private WebElement linkCustomerToNewCaseButton;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFound;

    @FindBy(xpath = "//td[contains(text(),'No data available in table')]")
    private WebElement noDataAvailableInTable;

    @FindBy(xpath = "(//tr[contains(@id,'CurrentExemptionsrow')])[1]")
    private WebElement firstCurrentExemptionsRow;

    @FindBy(xpath = "//a[contains(text(),'Date Charged:')]")
    private WebElement arrestDetailsInformation;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'CustCurrentMonitors')]")
    private WebElement customersCurrentMonitorsSection;

    @FindBy(xpath = "//span[contains(@id,'ChangeRisk')]")
    private WebElement changeRiskButton;

    @FindBy(xpath = "//select[contains(@name,'NEW_ASSIGNED_RISK_LEVEL_ID')]")
    private WebElement cddRiskValueDropdown;

    @FindBy(xpath = "//div[contains(@id,'SectionCDD_CustRiskHead')]")
    private WebElement cddRiskSection;

    @FindBy(xpath = "//label[contains(text(),'FI Questionnaire for:')]")
    private WebElement fiQuestionnaireForField;

    @FindBy(xpath = "//label[contains(text(),'Reason KYC:')]")
    private WebElement reasonKycField;

    @FindBy(xpath = "//label[contains(text(),'Customer Category:')]")
    private WebElement customerCategoryField;

    @FindBy(xpath = "//label[contains(text(),'ID Checklist Number:')]")
    private WebElement idChecklistNumberField;

    @FindBy(xpath = "//label[contains(text(),'Checklist Status:')]")
    private WebElement checklistStatusField;

    @FindBy(xpath = "//span[contains(@class,'Right')][contains(@class,'QuestHeadForCust')]")
    private WebElement fiQuestionnaireForValue;

    @FindBy(xpath = "//span[contains(@class,'Right')][contains(@class,'ReasonKYC')]")
    private WebElement reasonKycValue;

    @FindBy(xpath = "//span[contains(@class,'Right')][contains(@class,'CustomerCategory')]")
    private WebElement customerCategoryValue;

    @FindBy(xpath = "//span[contains(@class,'Right')][contains(@class,'IDChecklistNum')]")
    private WebElement idChecklistNumberValue;

    @FindBy(xpath = "//span[contains(@class,'Right')][contains(@class,'ChecklistStatus')]")
    private WebElement checklistStatusValue;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextButton;

    @FindBy(xpath = "//a[contains(@onclick,'ScoreContributionList')][contains(text(),'Next')]")
    private WebElement cddRiskScoreContributionsNextButton;

    @FindBy(xpath = "(//tr/td[contains(@class,'FI_QUESTION')])[1]")
    private WebElement fiQuestionnaireTableFirstRow;

    @FindBy(xpath = "(//tr/td[contains(@class,'ContributionCheckName')])[1]")
    private WebElement scoreContributionsTableFirstRow;

    @FindBy(xpath = "//label[contains(@for,'LegalProceedings')]")
    private WebElement legalProceedingsLabel;

    @FindBy(xpath = "//span[contains(@class,'LegalProceedings')][contains(text(),'Permission denied')]")
    private WebElement legalProceedingsInfoPermissionDenied;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'CDDRiskFactors')]")
    private WebElement cddRiskFactorsSection;

    @FindBy(xpath = "//span[contains(@class,'CDDRisk')][contains(text(),'Permission denied')]")
    private WebElement cddRiskInfoPermissionDenied;

    @FindBy(xpath = "//div/div[contains(@id,'AssocInfo_TreeView')]")
    private WebElement associatedInformationTreeView;

    @FindBy(xpath = "//img[contains(@alt,'View Full Details')]")
    private WebElement viewFullDetailsButton;

    @FindBy(xpath = "//a[contains(@id,'CDDScoreContributionList')]/img[contains(@alt,'Ascending')]")
    private WebElement sortingByNameAscendingArrow;

    @FindBy(xpath = "//a[contains(@id,'CDDScoreContributionList')][contains(text(),'Check Name')]")
    private WebElement checkNameHeadline;

    @FindBy(xpath = "//input[contains(@id,'AlertID')][contains(@id,'filterCell')]")
    private WebElement alertIdentifierFilterCell;

    @FindBy(xpath = "//img[contains(@alt,'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "//input[contains(@title,'ID')]")
    private WebElement customerIdFilterCell;

    @FindBy(xpath = "//input[contains(@title,'Name')]")
    private WebElement associatedPartyNameFilterCell;

    @FindBy(xpath = "//input[contains(@title,'Name')][contains(@id,'Case')]")
    private WebElement caseNameFilterCell;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameInputField;

    @FindBy(xpath = "(//img[contains(@alt,'locked')])[1]")
    private WebElement firstLockIcon;

    public void accessAssociatedInformationTab() {
        waits.waitForElementToBeClickableAndClick(associatedInformationTab);
    }

    public void clickAddItemButton() {
        waits.waitForElementToBeClickableAndClick(addItemButton);
    }

    public void selectArrestDetailsOption() {
        waits.waitForElementToBeClickableAndClick(arrestDetailsOption);
    }

    public void fillRequiredFields() {
        waits.waitForElementVisibility(addArrestDetailsHeader);
        waits.waitForElementVisibility(dateChargedField);
        dateChargedField.sendKeys(utils.getSampleDate());
        waits.waitForElementVisibility(chargedOffenceField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        chargedOffenceField.sendKeys(uniqueText);
        Thread currentThread = Thread.currentThread();
        scenarioDataContainer.putValue("sampleText" + currentThread.getId(), uniqueText);
    }

    public void clickSaveInformationButton() {
        waits.waitForElementToBeClickableAndClick(saveAssociatedInformationButton);
    }

    public boolean isCorrectAssociatedInformationAboutArrestDetailsPresent() {
        Thread currentThread = Thread.currentThread();
        String path = "//div[contains(@id,'Arrest Details')]/div/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText" + currentThread.getId()) + "')]";
        waits.waitForElementVisibility(associatedInformationTreeView);
        return utils.isElementPresent(By.xpath(path));
    }

    public void navigateToArrestDetailsEditingSection() {
        waits.waitForElementToBeClickableAndClick(arrestDetailsEditingSectionButton);
    }

    public void navigateToArrestDetailsEditingSection(Integer number) {
        String path = "(//a[contains(@id,'EditAssociatedInformationArrestDetails')]/img)[" + number + "]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void updateRequiredFields() {
        waits.waitForElementVisibility(editArrestDetailsHeader);
        waits.waitForElementVisibility(chargedOffenceField);
        chargedOffenceField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        chargedOffenceField.sendKeys(uniqueText);
        Thread currentThread = Thread.currentThread();
        scenarioDataContainer.putValue("sampleText" + currentThread.getId(), uniqueText);
    }

    public void clickDeleteButton() {
        waits.waitForElementToBeClickableAndClick(deleteButton);
    }

    public void navigateToFirstAvailableEditingSection() {
        waits.waitForElementToBeClickableAndClick(firstAvailableEditingSection);
    }

    public void getDataFromChargedOffenceField() {
        waits.waitForElementVisibility(editArrestDetailsHeader);
        String valueOfChargedOffenceField = chargedOffenceField.getAttribute("value");
        scenarioDataContainer.putValue("valueOfChargedOffenceField", valueOfChargedOffenceField);
    }

    public boolean isRememberedAssociatedInformationAboutArrestDetailsPresent() {
        String path = "//div[contains(@id,'Arrest Details')]/div/a[contains(text(),'"
                + scenarioDataContainer.getValue("valueOfChargedOffenceField") + "')]";
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(By.xpath(path));
    }

    public void copyArrestDetailsAssociatedInformation() {
        waits.waitForElementToBeClickableAndClick(copyButton);
    }

    public void navigateToTab(String tabName) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tabName + "')]";
        waits.waitForElementVisibility(getHeader());
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickCreateNewAssociatedPartyArrow() {
        waits.waitForElementToBeClickableAndClick(createNewAssociatedPartyArrow);
    }

    public void choosePersonalOptionOfNewAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(personalOptionOfNewAssociatedParty);
    }

    public void fillRequiredField() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(newAssociatedPartyHeader);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        associatedPartyLastNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("assoPartyName" + currentThread.getId(), uniqueText);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
    }

    public boolean isAssociatedPartyContainsDataEnteredDuringCreating() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]"
                + "/a[contains(text(),'" + scenarioDataContainer.getValue("assoPartyName"
                + currentThread.getId()) + "')]";
        waits.waitForElementVisibility(endOfAssoPartyTable);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickOnFirstRelatedAsIcon() {
        waits.waitForElementToBeClickableAndClick(firstRelatedAsButton);
    }

    public void clickOnFirstRelatedAsIconInAssociatedPartyTab() {
        waits.waitForElementVisibility(associatedPartyTypeColumn);
        waits.waitForElementToBeClickableAndClick(firstRelatedAsButton);
    }

    public void changeRelationshipType() {
        waits.waitForElementVisibility(typeOfRelationshipHeader);
        waits.waitForElementToBeClickableAndClick(relationshipTypeDropdown);
        waits.waitForElementToBeClickableAndClick(businessRelationshipType);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isFirstRelationshipTypeOfCustomerToCustomerChanged() {
        return utils.isElementPresent(businessRelationshipTypeOfCustomerToCustomer);
    }

    public boolean isFirstRelationshipTypeOfCustomerToAssociatedPartyChanged() {
        return utils.isElementPresent(businessRelationshipTypeOfCustomerToAssociatedParty);
    }

    public void addNote() {
        waits.waitForElementToBeClickableAndClick(addNoteIcon);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        noteTextField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isNoteContainsAppropriateInformation() {
        String path = "//textarea[@name='NOTE_CONTENT'][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAnotherCustomerButton() {
        waits.waitForElementVisibility(getHeader());
        waits.waitForElementToBeClickableAndClick(linkAnotherCustomerButton);
    }

    public void searchCustomerUsingCustomerType(String customerType) {
        waits.waitForElementToBeClickableAndClick(customerTypeDropdown);
        String path = "//select[contains(@id,'CUSTOMER_TYPE')]/option[contains(text(),'" + customerType + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableCustomer() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCustomer);
    }

    public void getCustomerIdFromFirstAvailableCustomer() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(firstCustomerId);
        String customerId = firstCustomerId.getText();
        scenarioDataContainer.putValue("customerId" + currentThread.getId(), customerId);
    }

    public boolean isSelectedCustomerLinked() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'ID')][contains(text(),'"
                + scenarioDataContainer.getValue("customerId" + currentThread.getId()) + "')]";
        waits.waitForElementVisibility(endOfInteractiveTable);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAnotherAssociatedPartyButton() {
        waits.waitForElementVisibility(getHeader());
        waits.waitForElementToBeClickableAndClick(linkAnotherAssociatedPartyButton);
    }

    public void searchAssociatedPartyByName(String name) {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.sendKeys(name);
        searchButton.click();
    }

    public void getAssociatedPartyNameFromFirstAvailableRecordWhileSearching() {
        Thread currentThread = Thread.currentThread();
        String associatedPartyName = firstAssociatedPartyName.getText();
        String assoPartyName = associatedPartyName.substring(7);
        scenarioDataContainer.putValue("assoPartyName" + currentThread.getId(), assoPartyName);
    }

    public void selectFirstAvailableAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(firstAssociatedPartyName);
    }

    public boolean isSelectedAssociatedPartyLinked() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("assoPartyName" + currentThread.getId()) + "')]";
        waits.waitForElementVisibility(nextButton);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickUnlinkButton() {
        waits.waitForElementToBeClickableAndClick(unlinkButton);
    }

    public void getAssociatedPartyNameFromFirstAvailableRecord() {
        String assoPartyName = firstAssociatedPartyName.getText();
        scenarioDataContainer.putValue("assoPartyName", assoPartyName);
    }

    public void fillRequiredFieldsToUpdateCustomerExemptionStatus() {
        waits.waitForElementVisibility(getHeader());
        newExpiryDateField.sendKeys(utils.getSampleDate());
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        commentField.clear();
        commentField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickAddOrUpdateButton() {
        waits.waitForElementToBeClickableAndClick(addOrUpdateButton);
    }

    public boolean isCustomerExemptionStatusContainsTextEnteredDuringAddingOrUpdating() {
        String path = "//textarea[contains(@name,'ACTION_COMMENTS')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(firstCurrentExemptionsRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void fillRequiredFieldsToUpdateCustomerMonitoringStatus() {
        waits.waitForElementVisibility(getHeader());
        newExpiryDateField.sendKeys(utils.getSampleDate());
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        commentField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public boolean isCustomerMonitoringStatusContainsTextEnteredDuringAddingOrUpdating() {
        String path = "//textarea[contains(@name,'ACTION_COMMENTS')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(customersCurrentMonitorsSection);
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isRememberedAlertDescriptionPresent() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(endOfInteractiveTable);
        String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText" + currentThread.getId()) + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkCustomerToNewAlertButton() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertButton);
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
        String path2 = "//td[contains(@class,'ALERT_IDENTIFIER')][contains(text(),'"
                + scenarioDataContainer.getValue("alertId" + currentThread.getId()) + "')]";
        waits.waitForElementVisibility(firstEntityRow);
        Boolean result = utils.isElementPresent(By.xpath(path)) || utils.isElementPresent(By.xpath(path2));
        return result;
    }

    public void fillRequiredToCreateNewAlertFields() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText" + currentThread.getId(), uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isRememberedCaseNamePresent() {
        String caseName = scenarioDataContainer.getValue("caseName");
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
            waits.waitForElementVisibility(firstEntityRow);
            return utils.isElementPresent(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
            waits.waitForElementVisibility(firstEntityRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedCase() {
        String caseName = scenarioDataContainer.getValue("caseName");
        String path = "";
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
        } else {
            path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
        }
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCustomerToNewCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewCaseButton);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void linkAnotherCustomerIfThereIsNoCustomerLinked(String customerType) {
        if (utils.isElementPresent(noRecordsFound) || utils.isElementPresent(noDataAvailableInTable)) {
            waits.waitForElementToBeClickableAndClick(linkAnotherCustomerButton);
            waits.waitForElementToBeClickableAndClick(customerTypeDropdown);
            String path = "//select[contains(@id,'CUSTOMER_TYPE')]/option[contains(text(),'" + customerType + "')]";
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
            waits.waitForElementToBeClickableAndClick(searchButton);
            waits.waitForElementVisibility(firstCustomerId);
            waits.waitForElementToBeClickableAndClick(firstAvailableCustomer);
        }
    }

    public void countNumberOfArrestDetailsInformation() {
        Integer counter = 0;
        Integer row = 1;
        while (true) {
            String path = "(//a[contains(text(),'Date Charged:')])[" + row + "]";
            if (utils.isElementPresent(By.xpath(path))) {
                counter++;
                row++;
            } else {
                String stringCounter = String.valueOf(counter);
                scenarioDataContainer.putValue("counter", stringCounter);
                break;
            }
        }
    }

    public boolean isOneMoreArrestDetailsAssociatedInformation() {
        Integer counter = 0;
        Integer row = 1;
        while (true) {
            String path = "(//a[contains(text(),'Date Charged:')])[" + row + "]";
            if (utils.isElementPresent(By.xpath(path))) {
                counter++;
                row++;
            } else {
                break;
            }
        }
        String amountOfInfoBeforeCopy = scenarioDataContainer.getValue("counter");
        int inyAmountOfInfoBeforeCopy = Integer.parseInt(amountOfInfoBeforeCopy);
        return (inyAmountOfInfoBeforeCopy + 1 == counter);
    }

    public void clickSaveAssociatedPartyButton() {
        waits.waitForElementToBeClickableAndClick(saveAssociatedPartyButton);
    }

    public void clickSaveRelationshipStatusButton() {
        waits.waitForElementToBeClickableAndClick(saveRelationshipStatusButton);
    }

    public void linkAnotherAssociatedPartyIfThereIsNoAssociatedPartyLinked(String name) {
        if (utils.isElementPresent(noRecordsFound)) {
            waits.waitForElementToBeClickableAndClick(linkAnotherAssociatedPartyButton);
            waits.waitForElementVisibility(associatedPartyNameField);
            associatedPartyNameField.sendKeys(name);
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstAssociatedPartyName);
        }
    }

    public void addAssociatedInformationAboutArrestDetailsIfThereIsNoAdded() {
        if (!utils.isElementPresent(arrestDetailsInformation)) {
            waits.waitForElementToBeClickableAndClick(addItemButton);
            waits.waitForElementToBeClickableAndClick(arrestDetailsOption);
            waits.waitForElementVisibility(addArrestDetailsHeader);
            waits.waitForElementVisibility(dateChargedField);
            dateChargedField.sendKeys(utils.getSampleDate());
            waits.waitForElementVisibility(chargedOffenceField);
            String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
            chargedOffenceField.sendKeys(uniqueText);
            waits.waitForElementToBeClickableAndClick(saveAssociatedInformationButton);
        }
    }

    public void clickChangeRiskButton() {
        waits.waitForElementToBeClickableAndClick(changeRiskButton);
    }

    public void setCddRiskValueTo(String cddRiskLevel) {
        String path = "//select[contains(@name,'NEW_ASSIGNED_RISK_LEVEL_ID')]/option[contains(text(),'"
                + keepCddRiskLevelStartsCapitalLetter(cddRiskLevel) + "')]";
        waits.waitForElementVisibility(cddRiskValueDropdown);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    private String keepCddRiskLevelStartsCapitalLetter(String cddRiskValue) {
        switch (cddRiskValue) {
            case "high":
                cddRiskValue = "High";
                break;
            case "medium":
                cddRiskValue = "Medium";
                break;
            case "low":
                cddRiskValue = "Low";
                break;
            default:
                break;
        }
        return cddRiskValue;
    }

    public void fillCommentField() {
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("BEAST comment");
    }

    public boolean isCddRiskLevelPresent(String cddRiskLevel) {
        String path = "//input[contains(@name,'ASSIGNED_RISK_LEVEL')][contains(@value,'"
                + keepCddRiskLevelStartsCapitalLetter(cddRiskLevel) + "')]";
        waits.waitForElementVisibility(cddRiskSection);
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isFIQuestionnairePageDisplayedCorrectly() {
        return isFIQuestionnaireSummaryDisplayedCorrectly() && isFIQuestionnaireTableDisplayedCorrectly();
    }

    public boolean isFIQuestionnaireTableDisplayedCorrectly() {
        Integer counter = 0;
        for (int i = 1; i < 66; i++) {
            String path = "//td[contains(@class,'FI_QUESTION')][contains(text(),'R"
                    + printNumberWithZerosIfIsOneDigit(i) + "')][contains(text(),\"" + printQuestionText(i) + "\")]";
            if (!utils.isElementPresent(noRecordsFound)) {
                waits.waitForElementVisibility(fiQuestionnaireTableFirstRow);
            }
            if (utils.isElementPresent(By.xpath(path))) {
                counter++;
            }
            if (utils.isElementPresent(nextButton) && (i == 20 || i == 40 || i == 60)) {
                waits.waitForElementToBeClickableAndClick(nextButton);
            }
        }
        return (counter == 65);
    }

    private String printNumberWithZerosIfIsOneDigit(int number) {
        String stringNumber = "";
        if (number < 10) {
            stringNumber = "0" + String.valueOf(number);
        } else {
            stringNumber = String.valueOf(number);
        }
        return stringNumber;
    }

    private String printQuestionText(int number) {
        String questionText = "";
        switch (number) {
            case 1:
                questionText = "Money Transfer Risk";
                break;
            case 2:
                questionText = "Money transfer without the Policy AML and CTF Risk";
                break;
            case 3:
                questionText = "Customer Fiduciaria Risk";
                break;
            case 4:
                questionText = "Customer Trust Risk";
                break;
            case 5:
                questionText = "The customer is residing in a high risk country with a reference to AML rules";
                break;
            case 6:
                questionText = "Shell bank Risk";
                break;
            case 7:
                questionText = "Foreign financial or credit intermediary not subject to the Supervisory Authority"
                        + " authorization Risk of the country";
                break;
            case 8:
                questionText = "Unlicensed or unregulated change company or money transfer agent Risk";
                break;
            case 9:
                questionText = "Virtual currency exchange Risk";
                break;
            case 10:
                questionText = "Sector of Activity Risk";
                break;
            case 11:
                questionText = "UBO Sector of Activity Risk";
                break;
            case 12:
                questionText = "Unwilling to provide necessary paperwork or providing incorrect information Risk";
                break;
            case 13:
                questionText = "PEPs among the directors or executives Risk";
                break;
            case 14:
                questionText = "Beneficial owners PEP Risk";
                break;
            case 15:
                questionText = "FI operating under an Offshore Banking or Sector Competent Authority License Risk";
                break;
            case 16:
                questionText = "Customer is incorporated less then one year Risk";
                break;
            case 17:
                questionText = "Number of employees size Risk";
                break;
            case 18:
                questionText = "Total shareholders equity Risk";
                break;
            case 19:
                questionText = " Italian nationality among representatives or partners or directors or authorized "
                        + "persons or traders of the foreign broker dealer Risk";
                break;
            case 20:
                questionText = "Italian person that has legitimate connection with the country where the broker dealer"
                        + " is based or registered Risk";
                break;
            case 21:
                questionText = "Previously declined by ISP due to high money laundering Risk";
                break;
            case 22:
                questionText = "Reputational damage Risk";
                break;
            case 23:
                questionText = "Illegitimate sources of funds Risk";
                break;
            case 24:
                questionText = "Fines related to financial crimes greater than 5 percent of its equity risk in the "
                        + "last 3 years Risk";
                break;
            case 25:
                questionText = "Beneficial owner subject to criminal proceedings Risk";
                break;
            case 26:
                questionText = "Customer or Beneficial owner conviction of financial crimes Risk";
                break;
            case 27:
                questionText = "Negative news conviction of Customer or a related party Risk";
                break;
            case 28:
                questionText = "Non material negative news or material news related to customer or related party older "
                        + "than 3 years Risk";
                break;
            case 29:
                questionText = "A related conviction of EU OFAC Section of the USA PATRIOT Act or other Black List of "
                        + "subjects not allowed to operate on the basis of ISP Group policies Risk";
                break;
            case 30:
                questionText = "A related conviction of Black List of subjects considered high risk on the basis of "
                        + "ISP Group policies Risk";
                break;
            case 31:
                questionText = "Beneficial owner conviction of representative of the Financial Institution connected"
                        + " with other high risk entities Risk";
                break;
            case 32:
                questionText = "The beneficial conviction of subject of a suspicious activity report in connection "
                        + "with ongoing monitoring Risk";
                break;
            case 33:
                questionText = "Accounts and the relationships terminated recorder in internal list due to suspicious "
                        + "activity Risk";
                break;
            case 34:
                questionText = "Bearer shares Risk";
                break;
            case 35:
                questionText = "Capital represented by bearer shares Risk";
                break;
            case 36:
                questionText = "Complex multilayer ownership Risk";
                break;
            case 37:
                questionText = "Trust or a fiduciaria in the customer control chain Risk";
                break;
            case 38:
                questionText = "Foundations in the control chain with a participation beyond the significance "
                        + "threshold Risk";
                break;
            case 39:
                questionText = "Companies partnerships conviction of personal investment vehicles charitable "
                        + "organizations in the control chain Risk";
                break;
            case 40:
                questionText = "Nesting or Downstream activity detection Risk";
                break;
            case 41:
                questionText = "Information provided materiality accuracy Risk";
                break;
            case 42:
                questionText = "Suspicious activity report filing in connection with transactions channelled by the"
                        + " customer Risk";
                break;
            case 43:
                questionText = "Suspicious activity report filing in connection with client Risk";
                break;
            case 44:
                questionText = "Traffic generated by the customer is consistent with the customer profile Risk";
                break;
            case 45:
                questionText = "Jurisdiction in which the customer is subject to licence with a Banking Regulator Risk";
                break;
            case 46:
                questionText = "Banking license issued by a country designated as non cooperative Risk";
                break;
            case 47:
                questionText = "Jurisdiction in which country the customer is subject to supervision Risk";
                break;
            case 48:
                questionText = "Company country or residence Risk";
                break;
            case 49:
                questionText = "Company main business country Risk";
                break;
            case 50:
                questionText = "Top 5 countries of origin and destination of channelled funds Risk";
                break;
            case 51:
                questionText = "Customer residence in an offshore jurisdiction Risk";
                break;
            case 52:
                questionText = "Compliance with conviction of established in ISP Off shore policy Risk";
                break;
            case 53:
                questionText = "The parent company is a vehicle or structure residing in an offshore jurisdiction Risk";
                break;
            case 54:
                questionText = "Compliance with ISP Off shore policy Risk";
                break;
            case 55:
                questionText = "Country of residence of the Branches with whom ISP maintains a direct "
                        + "relationship Risk";
                break;
            case 56:
                questionText = " The parent company has Branches in High Risk countries Risk";
                break;
            case 57:
                questionText = "Beneficial owner and legal representatives country of residence Risk";
                break;
            case 58:
                questionText = "Agency agreement of money transfer entity Risk";
                break;
            case 59:
                questionText = "ISP Head office opening a banking account for a money transfer Risk";
                break;
            case 60:
                questionText = "Products offered to the customers";
                break;
            case 61:
                questionText = "Unlawful Internet gambling services Risk";
                break;
            case 62:
                questionText = "Products or services for non account holders Risk";
                break;
            case 63:
                questionText = "CB services to institutions operating under an offshore banking license Risk";
                break;
            case 64:
                questionText = "Significant offshore customer base by number of customers or by revenue Risk";
                break;
            case 65:
                questionText = "Products offered by the customers to its clients";
                break;
            default:
                questionText = "error";
                break;
        }
        return questionText;
    }

    public boolean isFIQuestionnaireSummaryDisplayedCorrectly() {
        Boolean isFIQuestionnaireSummaryDisplayedCorrectly = utils.isElementPresent(fiQuestionnaireForField)
                && utils.isElementPresent(reasonKycField) && utils.isElementPresent(customerCategoryField)
                && utils.isElementPresent(idChecklistNumberField) && utils.isElementPresent(checklistStatusField);
        Boolean isFIQuestionnaireSummaryNotEmpty = !fiQuestionnaireForValue.getText().contains("null")
                && !reasonKycValue.getText().isEmpty() && !customerCategoryValue.getText().isEmpty()
                && !idChecklistNumberValue.getText().isEmpty() && !checklistStatusValue.getText().isEmpty();
        return isFIQuestionnaireSummaryDisplayedCorrectly && isFIQuestionnaireSummaryNotEmpty;
    }

    public boolean isInformationAboutLegalProceedingsPresent() {
        waits.waitForElementVisibility(legalProceedingsLabel);
        return !utils.isElementPresent(legalProceedingsInfoPermissionDenied);
    }

    public boolean isTabPresent(String tabName) {
        String path = "//li/a[contains(@id,'tab')][contains(text(),'" + tabName + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCddRiskInformationPresent() {
        waits.waitForElementVisibility(cddRiskFactorsSection);
        return !utils.isElementPresent(cddRiskInfoPermissionDenied);
    }

    public boolean isScoreContributionsTabIsDisplayedCorrectly() {
        Integer counter = 0;
        for (int i = 1; i < 66; i++) {
            String path = "//td[contains(@class,'ContributionCheckName')][contains(text(),'R"
                    + printNumberWithZerosIfIsOneDigit(i) + "')][contains(text(),\"" + printQuestionText(i) + "\")]";
            if (!utils.isElementPresent(noRecordsFound)) {
                waits.waitForElementVisibility(scoreContributionsTableFirstRow);
            }
            if (utils.isElementPresent(By.xpath(path))) {
                counter++;
            }
            if (utils.isElementPresent(cddRiskScoreContributionsNextButton) && (i == 20 || i == 40 || i == 60)) {
                waits.waitForElementToBeClickableAndClick(cddRiskScoreContributionsNextButton);
            }
        }
        return (counter == 65);
    }

    public void clickViewFullDetailsButton() {
        waits.waitForElementToBeClickableAndClick(viewFullDetailsButton);
    }

    public void makeSureThatTheSortIsAscendingByName() {
        Boolean isSortAscending = false;
        while (!isSortAscending) {
            waits.waitForElementToBeClickableAndClick(checkNameHeadline);
            isSortAscending = utils.isElementPresent(sortingByNameAscendingArrow);
        }
    }

    public void searchRememberedAlertIdUsingSubsearcher() {
        waits.waitForElementVisibility(alertIdentifierFilterCell);
        alertIdentifierFilterCell.clear();
        waits.waitForElementToBeClickable(alertIdentifierFilterCell);
        alertIdentifierFilterCell.clear();
        waits.waitForElementToBeClickable(alertIdentifierFilterCell);
        Thread currentThread = Thread.currentThread();
        alertIdentifierFilterCell.sendKeys(scenarioDataContainer.getValue("alertId" + currentThread.getId()));
        if (!utils.isElementPresent(noRecordsFound)) {
            waits.waitForElementVisibility(firstEntityRow);
        }
    }

    public void searchRememberedCustomerIdUsingSubsearcher() {
        waits.waitForElementVisibility(customerIdFilterCell);
        customerIdFilterCell.clear();
        waits.waitForElementToBeClickableAndClick(customerIdFilterCell);
        customerIdFilterCell.clear();
        Thread currentThread = Thread.currentThread();
        customerIdFilterCell.sendKeys(scenarioDataContainer.getValue("customerId" + currentThread.getId()));
        refreshButton.click();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public void searchRememberedAssociatedPartyNameUsingSubsearcher() {
        waits.waitForElementVisibility(associatedPartyNameFilterCell);
        associatedPartyNameFilterCell.clear();
        waits.waitForElementToBeClickable(associatedPartyNameFilterCell);
        associatedPartyNameFilterCell.clear();
        Thread currentThread = Thread.currentThread();
        associatedPartyNameFilterCell.sendKeys(scenarioDataContainer.getValue("assoPartyName"
                + currentThread.getId()));
        refreshButton.click();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public void searchRememberedCaseNameUsingSubsearcher() {
        waits.waitForElementVisibility(caseNameFilterCell);
        caseNameFilterCell.clear();
        waits.waitForElementToBeClickable(caseNameFilterCell);
        caseNameFilterCell.clear();
        String displayedCaseName = scenarioDataContainer.getValue("caseName");
        if (displayedCaseName.length() > 25) {
            displayedCaseName = displayedCaseName.substring(0, 25);
        }
        caseNameFilterCell.sendKeys(displayedCaseName);
        refreshButton.click();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public void getCaseName() {
        String caseName = caseNameInputField.getAttribute("value");
        scenarioDataContainer.putValue("caseName", caseName);
    }

    public void countDisplayingRecords(String entity) {
        int counter = 0;
        Thread currentThread = Thread.currentThread();
        String customerPath = "//div[contains(@id,'CustomerAssociatedCustomers')]//tr"
                + "/td[contains(@class,'CUSTOMER_SOURCE_REF_ID')][contains(text(),'"
                + scenarioDataContainer.getValue("customerId" + currentThread.getId()) + "')]";
        String assoPartyPath = "//div[contains(@id,'CustomerOtherAssociatedParties')]//tr"
                + "/td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("assoPartyName" + currentThread.getId()) + "')]";
        String arrestDetailsPath = "//div[contains(@id,'AssocInfo_TreeView')]//div[contains(@id,'Arrest Details')]"
                + "/div/a[contains(text(),'Date Charged:')]";
        String path = "";
        switch (entity.toLowerCase()) {
            case "customer":
                path = customerPath;
                break;
            case "associated party":
                path = assoPartyPath;
                break;
            case "arrest details":
                path = arrestDetailsPath;
                break;
            default:
                break;
        }
        counter = driver.findElements(By.xpath(path)).size();
        String stringCounter = String.valueOf(counter);
        scenarioDataContainer.putValue("numberOfRecords" + currentThread.getId(), stringCounter);
    }

    public boolean isCorrectNumberOfRecordsPresent(String entity) {
        Thread currentThread = Thread.currentThread();
        String stringNumberOfRecords = scenarioDataContainer.getValue("numberOfRecords" + currentThread.getId());
        Integer numberOfRecords = Integer.valueOf(stringNumberOfRecords);
        int counter = 0;
        String customerPath = "//div[contains(@id,'CustomerAssociatedCustomers')]//tr"
                + "/td[contains(@class,'CUSTOMER_SOURCE_REF_ID')][contains(text(),'"
                + scenarioDataContainer.getValue("customerId" + currentThread.getId()) + "')]";
        String assoPartyPath = "//div[contains(@id,'CustomerOtherAssociatedParties')]//tr"
                + "/td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("assoPartyName" + currentThread.getId()) + "')]";
        String path = "";
        switch (entity.toLowerCase()) {
            case "customer":
                path = customerPath;
                break;
            case "associated party":
                path = assoPartyPath;
                break;
            default:
                break;
        }
        counter = driver.findElements(By.xpath(path)).size();
        return (counter == numberOfRecords - 1);
    }

    public void makeSureThatFirstRecordHasCorrectRelationshipStatus(String relationshipStatus) {
        waits.waitForElementToBeClickableAndClick(firstRelatedAsButton);
        waits.waitForElementVisibility(typeOfRelationshipHeader);
        switch (relationshipStatus) {
            case "Current":
                if (!utils.isElementPresent(currentRelationshipStatusOptionSelected)) {
                    waits.waitForElementToBeClickableAndClick(relationshipStatusDropdown);
                    waits.waitForElementToBeClickableAndClick(currentRelationshipStatusOption);
                }
                waits.waitForElementToBeClickableAndClick(saveRelationshipStatusButton);
                break;
            case "Past":
                if (utils.isElementPresent(currentRelationshipStatusOptionSelected)) {
                    waits.waitForElementToBeClickableAndClick(relationshipStatusDropdown);
                    waits.waitForElementToBeClickableAndClick(pastRelationshipStatusOption);
                }
                waits.waitForElementToBeClickableAndClick(saveRelationshipStatusButton);
                break;
            default:
                break;
        }
    }

    public boolean isNumberOfArrestDetailsRecordsDecreasedByOne() {
        Thread currentThread = Thread.currentThread();
        String stringNumberOfRecords = scenarioDataContainer.getValue("numberOfRecords" + currentThread.getId());
        Integer numberOfRecords = Integer.valueOf(stringNumberOfRecords);
        int counter = 0;
        String arrestDetailsPath = "//div[contains(@id,'AssocInfo_TreeView')]//div[contains(@id,'Arrest Details')]"
                + "/div/a[contains(text(),'Date Charged:')]";
        counter = driver.findElements(By.xpath(arrestDetailsPath)).size();
        return (counter == numberOfRecords - 1);
    }

    public boolean isNumberOfRecordsDecreasedByOne(String entity) {
        Thread currentThread = Thread.currentThread();
        String stringNumberOfRecords = scenarioDataContainer.getValue("numberOfRecords" + currentThread.getId());
        Integer numberOfRecords = Integer.valueOf(stringNumberOfRecords);
        int counter = 0;
        String customerPath = "//div[contains(@id,'CustomerAssociatedCustomers')]//tr"
                + "/td[contains(@class,'CUSTOMER_SOURCE_REF_ID')][contains(text(),'"
                + scenarioDataContainer.getValue("customerId" + currentThread.getId()) + "')]";
        String assoPartyPath = "//div[contains(@id,'CustomerOtherAssociatedParties')]//tr"
                + "/td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("assoPartyName" + currentThread.getId()) + "')]";
        String arrestDetailsPath = "//div[contains(@id,'AssocInfo_TreeView')]//div[contains(@id,'Arrest Details')]"
                + "/div/a[contains(text(),'Date Charged:')]";
        String path = "";
        switch (entity.toLowerCase()) {
            case "customer":
                path = customerPath;
                break;
            case "associated party":
                path = assoPartyPath;
                break;
            case "arrest detail information":
                path = arrestDetailsPath;
                break;
            default:
                break;
        }
        counter = driver.findElements(By.xpath(path)).size();
        return (counter == numberOfRecords - 1);
    }
}