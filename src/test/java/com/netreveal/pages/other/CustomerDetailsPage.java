package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.DownloadHelper;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.FluentWait;

import java.io.File;
import java.time.Duration;
import java.util.List;

public class CustomerDetailsPage extends CommonNetRevealPage<CustomerDetailsPage> {

    public static CustomerDetailsPage initCustomerDetailsPage() {
        return new CustomerDetailsPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,'AssocInfo')][contains(text(),'Associated Information')]")
    private WebElement associatedInformationTab;

    @FindBy(xpath = "//img[contains(@alt,'Add New Associated Information Item')]")
    private WebElement addItemButton;

    @FindBy(xpath = "//span[contains(@id,'AddArrestDetailItem')]")
    private WebElement arrestDetailsOption;

    @FindBy(xpath = "//span[contains(text(),'Add Arrest Details')]")
    private WebElement addArrestDetailsHeader;

    @FindBy(xpath = "//span[contains(@id,'Rescore')]")
    private WebElement rescoreButton;

    @FindBy(xpath = "//span[contains(@id,'AdjustRisk')]")
    private WebElement adjustRiskButton;

    @FindBy(xpath = "//input[contains(@id,'ExternalInformationScore')]")
    private WebElement externalInfoScoreContributionField;

    @FindBy(xpath = "//span[contains(@class,'CDD')]//textarea[contains(@id,'Rescore')]")
    private WebElement cddRescoringCommentFiled;

    @FindBy(xpath = "//span[contains(@class,'ManualRiskAdjustments_Comment')]//textarea[contains(@id,'Risk')]")
    private WebElement cddRiskAdjustmentCommentFiled;

    @FindBy(xpath = "//span[contains(@class, 'CDD')]//select[contains(@id,'REASON')]")
    private WebElement cddRescoringReasonDropdown;

    @FindBy(xpath = "//div[contains(@id, 'RiskAdjustmentReason')]/div[contains(@id, 'RiskAdjustmentReason')]")
    private WebElement cddRiskAdjustmentReasonDropdown;

    @FindBy(xpath = "(//a[contains(@class,'close')])[1]")
    private WebElement cddRiskAdjustmentReasonChoiceCloseButton;

    @FindBy(xpath = "//span[contains(@class,'CustomerNotes')]//label[contains(@class,'checkbox')]")
    private WebElement cddRescoringAddCustomerNotesCheckbox;

    @FindBy(xpath = "//div[contains(@id, 'CDD')]//a[contains(@title,'Submit')]")
    private WebElement cddRescoringSubmitButton;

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

    @FindBy(xpath = "//a[contains(@id,'AddNew')][contains(@title, 'Create New Associated Party')]/span")
    private WebElement createNewAssociatedPartyArrow;

    @FindBy(xpath = "//span[contains(@id,'AddNew')][contains(text(),'Personal')]")
    private WebElement personalOptionOfNewAssociatedParty;

    @FindBy(xpath = "//span[contains(text(),'New Associated Party')]")
    private WebElement newAssociatedPartyHeader;

    @FindBy(xpath = "//input[contains(@id,'CustomerAssociatedParty_LastName')]")
    private WebElement associatedPartyLastNameField;

    @FindBy(xpath = "//div[contains(@class,'success')][contains(text(),'Workflow action completed')]"
            + "| //div[contains(@class,'success')]/p[contains(text(),'Workflow action completed')]")
    private WebElement workflowActionCompletedLabel;

    @FindBy(xpath = "(//a[contains(@id,'Association')]/img)[1]")
    private WebElement firstRelatedAsButton;

    @FindBy(xpath = "//th[contains(@class,'ASSOCIATED_PARTY_TYPE')]")
    private WebElement associatedPartyTypeColumn;

    @FindBy(xpath = "//tr[contains(@role,'row')][contains(@class,'odd')]")
    private WebElement firstAssoPartyRow;

    @FindBy(xpath = "//a[not(@class='fg-button ui-button ui-state-default next ui-state-disabled')]"
            + "/span[@title='Go To Next Page']")
    private WebElement goToNextPage;

    @FindBy(xpath = "//div[contains(text(),'Showing')]")
    private WebElement endOfAssoPartyTable;

    @FindBy(xpath = "//span[contains(text(),'is Related to Customer')]")
    private WebElement typeOfRelationshipHeader;

    @FindBy(xpath = "//select[contains(@id,'LINKED')]")
    private WebElement relationshipTypeDropdown;

    @FindBy(xpath = "//select[contains(@id,'LINKED')]/option[contains(text(),'Business')]")
    private WebElement businessRelationshipType;

    @FindBy(xpath = "//td[contains(@class,'LINKED_AS')][contains(text(),'Business')]")
    private WebElement businessRelationshipTypeOfCustomerToCustomer;

    @FindBy(xpath = "//td[contains(@class,'RELATED_AS')][contains(text(),'Business')]")
    private WebElement businessRelationshipTypeOfCustomerToAssociatedParty;

    @FindBy(xpath = "//span[contains(@id,'addNote')]/img")
    private WebElement addNoteIcon;

    @FindBy(xpath = "//span[contains(@id,'addNote')]/img")
    private WebElement addNoteButton;

    @FindBy(xpath = "//textarea[contains(@id,'AddNoteText')]")
    private WebElement noteTextField;

    @FindBy(xpath = "//span[contains(text(),'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[@id ='VISA_B2BC_ManualRiskAdjustments_AdjustRiskVISA_B2BC_ManualRiskAdjustments_AdjustRiskButton10_spanicon']")
    private WebElement adjustRiskSaveButton;

    @FindBy(xpath = "//td[@class='dataTables_empty']")
    private WebElement noRecordFoundText;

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

    @FindBy(xpath = "(//td[contains(@class,'SELECT_ASSOCIATED_PARTY')]/a)[1]")
    private WebElement firstAssociatedPartyName;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]")
    private WebElement firstAssociatedPartyNameOnCustDetails;

    @FindBy(xpath = "//td[contains(@class,'UNLINK')]/a")
    private WebElement unlinkButton;

    @FindBy(xpath = "//input[contains(@name,'NEW_EXPIRY_DATE')]")
    private WebElement newExpiryDateField;

    @FindBy(xpath = "//textarea[contains(@id,'CustomerComments')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id,'AddOrUpdate')]")
    private WebElement addOrUpdateButton;

    @FindBy(xpath = "//span[contains(@id,'AlertLinkCustomer')]/img")
    private WebElement linkCustomerToNewAlertButton;

    @FindBy(xpath = "//img[contains(@alt,'MainActionButton')]")
    private WebElement mainActionButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntityRow;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@name,'SCORE')]")
    private WebElement scoreField;

    @FindBy(xpath = "//input[contains(@name,'DUE_DATE')]")
    private WebElement dueDate;

    @FindBy(xpath = "//span[contains(@id,'AddCase')]/img")
    private WebElement linkCustomerToNewCaseButton;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "(//tr[contains(@id,'CurrentExemptionsrow')])[1]")
    private WebElement firstCurrentExemptionsRow;

    @FindBy(xpath = "//a[contains(text(),'Date Charged:')]")
    private WebElement arrestDetailsInformation;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'CustCurrentMonitors')]")
    private WebElement customersCurrentMonitorsSection;

    @FindBy(xpath = "//input[contains(@id, 'AlertID')]")
    private WebElement alertIdValue;

    @FindBy(xpath = "//input[contains(@id, 'Description')]")
    private WebElement alertDescriptionValue;

    @FindBy(xpath = "//span[contains(@class,'chevron-right')]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//a[contains(@class,'disabled')]//span[contains(text(),'Next Page')]")
    private WebElement disabledNextPageButton;

    @FindBy(xpath = "//input[contains(@title,'ID')]")
    private WebElement filterCustomerId;

    @FindBy(xpath = "//input[contains(@id,'LinkedAs')]")
    private WebElement filterRelatedAsType;

    @FindBy(xpath = "//a[contains(@id, 'NextReviewDate')]")
    private WebElement nextReviewDate;

    @FindBy(xpath = "//a[text()='CDD Risk']")
    private WebElement cddRisk;

    @FindBy(xpath = "//div[contains(@id,'screenPopupContainer')]")
    private WebElement nextReviewDatePopup;

    @FindBy(xpath = "//input[contains(@id,'CDD_NextReviewDatePopUp__CDD_NextReviewDate')]")
    private WebElement nrDateOnPopup;

    @FindBy(xpath = "//*[contains(@id,'CDD_AuditComment')]")
    private WebElement auditComment;

    @FindBy(xpath = "//a[contains(@id, 'NextReviewDateSubmit20')]")
    private WebElement nrdSubmit;

    @FindBy(xpath = "//a[contains(@title,'Alert Identifier: A')][1]")
    private WebElement selectFirstPeriodicAlert;

    @FindBy(xpath = "//input[contains(@title,'Type/Sub-Type')]")
    private WebElement selectAlertType;

    @FindBy(xpath = "//a[contains(@data-cspid , 'Summary')]")
    private WebElement summaryTab;

    @FindBy(xpath = "//table[contains(@id, 'EIM_CustomerAlertsList_interactiveListTable')]//tbody//tr")
    List<WebElement> alertTableRows;

    @FindBy(xpath = "//select[@id='VISA_B2BC_ManualRiskAdjustments_Reasons_tokenised_dropdown_VISA_B2BC_ManualRiskAdjustments_AdjustRisk_select_tokenised']")
    private WebElement adjustReasonDropdown;

    @FindBy(xpath = "//ul[@class='chosen-choices']//li[@class='search-field']//input[@value='Start typing to filter options']")
    private WebElement adjustReasonTextBox;

    @FindBy(xpath = "//input[@value='ab-icon ab-icon-refresh']")
    private WebElement refreshButton;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')]")
    private WebElement alertLink;

    @FindBy(xpath = " //td[contains(@class , 'DOCUMENT_NAME')]//a")
    private WebElement documentLink;

    @FindBy(xpath = "EIM_CustomerAlertsList_interactiveListTable_EIM_AlertTypeSubTypeCode_filterCell_0")
    private WebElement typeSubtypeDropdownButton;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')]//a[contains(text(),'CDDRT')]")
    private List<WebElement> allCddRiskLevelChangeAlert;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')]//a[contains(text(),'CDDRT')]")
    private List<WebElement> allCddPeriodicReviewAlert;

    @FindBy(xpath = "//button[@data-handler='today']")
    private WebElement todayDateButton;

    @FindBy(xpath = "(//td[contains(@class,'AssignedRiskLevel_1')])[1]//span")
    private WebElement currentCddRiskScore;

    @FindBy(xpath = "(//td[contains(@class,'CDD_ScoreTimeStamp')])[1]//span")
    private WebElement currentScoreDate;

    @FindBy(xpath = "//input[contains(@id,'CDD_CustRiskHead__CDD_NextReviewDate') and @name='NEXT_REVIEW_DATE']//parent::span//span")
    private WebElement currentNextReviewDate;

    @FindBy(xpath = "//a[@class='search-choice-close']")
    private List<WebElement> unSelectAllSelectedReasonForAdjustmentRiskButtons;


    public void accessAssociatedInformationTab() {
        waits.waitForElementToBeClickableAndClick(associatedInformationTab);
    }

    public void clickAddItemButton() {
        waits.waitForElementToBeClickableAndClick(addItemButton);
    }

    public void selectArrestDetailsOption() {
        Actions actions = new Actions(driver);
        actions.moveToElement(addItemButton)
                .build()
                .perform();
        waits.waitForElementToBeClickableAndClick(arrestDetailsOption);
    }

    public void navigateToCddRisk() {
        waits.waitForElementVisibility(cddRisk);
        cddRisk.click();
    }

    public void navigateToSummaryTab() {
        waits.waitForElementVisibility(summaryTab);
        waits.waitForElementToBeClickableAndClick(summaryTab);
        //summaryTab.click();
    }

    public void nextReviewDate() {
        waits.waitForElementVisibility(nextReviewDate);
        waits.waitForElementToBeClickableAndClick(nextReviewDate);
        waits.waitForElementVisibility(nextReviewDatePopup);
        waits.waitForElementToBeClickableAndClick(nrDateOnPopup);
        waits.waitForElementToBeClickableAndClick(todayDateButton);
        waits.waitForElementVisibility(auditComment);
        auditComment.sendKeys("NRD is changed to current date");
        waits.waitForElementToBeClickableAndClick(nrdSubmit);
    }

    public void selectAlertType(String alertType)    {
        waits.waitForElementVisibility(selectAlertType);
        selectAlertType.sendKeys(alertType);
    }

    public void clickOnCddRiskLevelChangeAlert()    {
        waits.waitForElementToBeClickableAndClick(allCddRiskLevelChangeAlert.get(0));
    }

    public void clickOnCddPeriodicReviewAlert()    {
        waits.waitForElementToBeClickableAndClick(allCddPeriodicReviewAlert.get(0));
    }

    public void waitForTableRow(int timeoutSeconds) {
        wait = new FluentWait<>(driver)
                .withTimeout(Duration.ofSeconds(timeoutSeconds))
                .pollingEvery(Duration.ofSeconds(3))
                .ignoring(NoSuchElementException.class)
                .ignoring(StaleElementReferenceException.class);
        wait.until(d -> {
            List<WebElement> rows = alertTableRows; // PageFactory element
            if (rows.size() == 2 && rows.get(0).isDisplayed()) {
                return rows.get(0); // return first row
            } else {
                driver.navigate().refresh();
                return null; // keep retrying
            }
        });
    }

    public void verifyTableHasRecords() {
        waitForTableRow(240); // 4 minutes
    }

    public void fillRequiredFields() {
        waits.waitForElementVisibility(addArrestDetailsHeader);
        waits.waitForElementVisibility(dateChargedField);
        dateChargedField.sendKeys(utils.getSampleDate());
        waits.waitForElementVisibility(chargedOffenceField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        chargedOffenceField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickSaveInformationButton() {
        waits.waitForElementToBeClickableAndClick(saveAssociatedInformationButton);
    }

    public boolean isCorrectAssociatedInformationAboutArrestDetailsPresent() {
        String path = "//div[contains(@id,'Arrest Details')]/div/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(getHeader());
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
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        chargedOffenceField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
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
        String path = "//li/a[contains(@id,'tab')][contains(text(),'" + tabName + "')]";
        waits.waitForElementVisibility(getHeader());
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickCreateNewAssociatedPartyArrow() {
        waits.waitForElementToBeClickableAndClick(createNewAssociatedPartyArrow);
    }

    public void choosePersonalOptionOfNewAssociatedParty() {
        Actions actions = new Actions(driver);
        actions.moveToElement(createNewAssociatedPartyArrow)
                .build()
                .perform();
        waits.waitForElementToBeClickableAndClick(personalOptionOfNewAssociatedParty);
    }

    public void waitForActionSuccess() {
        String path = "//p[contains(text(), 'Workflow action completed')]";
        waits.waitForElementVisibility(By.xpath(path));
    }

    public void fillRequiredField() {
        waits.waitForElementVisibility(newAssociatedPartyHeader);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        associatedPartyLastNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(workflowActionCompletedLabel);
    }

    public boolean isAssociatedPartyContainsDataEnteredDuringCreating() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]"
                + "/a[contains(text(),'" + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(endOfAssoPartyTable);
        boolean isNextPagePresent = utils.isElementPresent(nextPageButton);
        if (!isNextPagePresent) {
            return utils.isElementPresent(By.xpath(path));
        } else {
            while (isNextPagePresent) {
                if (utils.isElementPresent(By.xpath(path))) {
                    return utils.isElementPresent(By.xpath(path));
                }
                if (utils.isElementPresent(nextPageButton) && nextPageButton.isDisplayed()) {
                    nextPageButton.click();
                    try {
                        Thread.sleep(2000);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                }
                isNextPagePresent = utils.isElementPresent(nextPageButton);
            }
        }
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
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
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
        waits.waitForElementVisibility(firstCustomerId);
        String customerId = firstCustomerId.getText();
        scenarioDataContainer.putValue("customerId", customerId);
    }

    public void filterForRememberedLinkedCustomerId() {
        waits.waitForElementVisibility(filterCustomerId);
        filterRelatedAsType.sendKeys("Unknown");
        filterCustomerId.sendKeys(scenarioDataContainer.getValue("customerId"));
    }

    public boolean isSelectedCustomerLinked() {
        String path = "//td[contains(@class,'ID')][contains(text(),'"
                + scenarioDataContainer.getValue("customerId") + "')]";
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
        String associatedPartyName = firstAssociatedPartyName.getText();
        String assoPartyName = associatedPartyName.substring(7);
        scenarioDataContainer.putValue("assoPartyName", assoPartyName);
    }

    public void selectFirstAvailableAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(firstAssociatedPartyName);
    }

    public boolean isSelectedAssociatedPartyLinked() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("assoPartyName").substring(0, 15) + "')]";
        waits.waitForElementVisibility(endOfAssoPartyTable);
        boolean isNextPagePresent = utils.isElementPresent(
                driver.findElement(By.xpath("//span[@title='Go To Next Page']")));
        while (isNextPagePresent) {
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            driver.findElement(By.xpath("//span[@title='Go To Next Page']")).click();
            try {
                Thread.sleep(3000);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            isNextPagePresent = utils.isElementPresent(
                    driver.findElement(By.xpath("//span[@title='Go To Next Page']")));
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickUnlinkButton() {
        waits.waitForElementToBeClickableAndClick(unlinkButton);
    }

    public void getAssociatedPartyNameFromFirstAvailableRecord() {
        String assoPartyName = firstAssociatedPartyNameOnCustDetails.getText();
        scenarioDataContainer.putValue("assoPartyName", assoPartyName);
    }

    public void fillRequiredFieldsToUpdateCustomerExemptionStatus() {
        waits.waitForElementVisibility(getHeader());
        newExpiryDateField.sendKeys(utils.getSampleDate());
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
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
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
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
        waits.waitForElementVisibility(endOfInteractiveTable);
        alertDescriptionValue.clear();
        alertDescriptionValue.sendKeys(scenarioDataContainer.getValue("sampleText"));
        waits.waitForProcessingToFinish(processingTable);
        String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkCustomerToNewAlertButton() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertButton);
    }

    public void clickMainActionButtonWithOption(String option) {
        String path = "//span[contains(@id,'MainActionButton')][contains(text(),'" + option + "')]";
        Actions action = new Actions(driver);
        action.moveToElement(mainActionButton)
                .build()
                .perform();
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isRememberedAlertIdPresent() {
        waits.waitForProcessingToFinish(processingTable);
        alertIdValue.click();
        alertIdValue.clear();
        alertDescriptionValue.click();
        alertDescriptionValue.clear();
        String alertId = scenarioDataContainer.getValue("alertId");
        alertIdValue.sendKeys(alertId);
        waits.waitForProcessingToFinish(processingTable);
        try {
            Thread.sleep(2000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        waits.waitForElementVisibility(firstEntityRow);
        waits.waitForProcessingToFinish(processingTable);
        alertIdValue.click();
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]//a[contains(text(),'"
                + alertId + "')]";
        String path2 = "//td[contains(@class,'ALERT_IDENTIFIER')][contains(text(),'"
                + alertId + "')]";
        boolean result = utils.isElementPresent(By.xpath(path)) || utils.isElementPresent(By.xpath(path2));
        alertIdValue.clear();
        waits.waitForProcessingToFinish(processingTable);
        return result;
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        dueDate.click();
        dueDate.clear();
        dueDate.sendKeys(utils.getSampleDueDate());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isRememberedCaseNameDetailsPresent() throws InterruptedException {
        String caseName = scenarioDataContainer.getValue("caseNameDetails");
        boolean found;
        boolean nextPagePresent = utils.isElementPresent(goToNextPage);
        while (nextPagePresent) {
            if (caseName.length() > 25) {
                String displayedCaseName = caseName.substring(0, 25);
                String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
                waits.waitForElementVisibility(firstEntityRow);
                waits.waitForProcessingToFinish(processingTable);
                found = utils.isElementPresent(By.xpath(path));
            } else {
                String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
                waits.waitForElementVisibility(firstEntityRow);
                waits.waitForProcessingToFinish(processingTable);
                found = utils.isElementPresent(By.xpath(path));
            }
            if (found) {
                return true;
            }
            goToNextPage.click();
            Thread.sleep(3000);
            nextPagePresent = utils.isElementPresent(goToNextPage);
        }
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
            waits.waitForElementVisibility(firstEntityRow);
            waits.waitForProcessingToFinish(processingTable);
            found = utils.isElementPresent(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
            waits.waitForProcessingToFinish(processingTable);
            waits.waitForElementVisibility(firstEntityRow);
            found = utils.isElementPresent(By.xpath(path));
        }
        return found;
    }

    public boolean isRememberedCaseNamePresent() throws InterruptedException {
        String caseName = scenarioDataContainer.getValue("caseName");
        boolean found;
        boolean nextPagePresent = utils.isElementPresent(goToNextPage);
        while (nextPagePresent) {
            if (caseName.length() > 25) {
                String displayedCaseName = caseName.substring(0, 25);
                String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
                waits.waitForElementVisibility(firstEntityRow);
                waits.waitForProcessingToFinish(processingTable);
                found = utils.isElementPresent(By.xpath(path));
            } else {
                String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
                waits.waitForElementVisibility(firstEntityRow);
                waits.waitForProcessingToFinish(processingTable);
                found = utils.isElementPresent(By.xpath(path));
            }
            if (found) {
                return true;
            }
            goToNextPage.click();
            Thread.sleep(3000);
            nextPagePresent = utils.isElementPresent(goToNextPage);
        }
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
            waits.waitForElementVisibility(firstEntityRow);
            waits.waitForProcessingToFinish(processingTable);
            found = utils.isElementPresent(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
            waits.waitForProcessingToFinish(processingTable);
            waits.waitForElementVisibility(firstEntityRow);
            found = utils.isElementPresent(By.xpath(path));
        }
        return found;
    }

    public void selectRememberedCase() {
        String caseName = scenarioDataContainer.getValue("caseName");
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        }
    }

    public void clickLinkCustomerToNewCaseButton() {
        waits.waitForElementVisibility(linkCustomerToNewCaseButton);
        waits.waitForElementToBeClickable(linkCustomerToNewCaseButton);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", linkCustomerToNewCaseButton);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("Test text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
        clickContinue();
        dueDate.click();
        dueDate.clear();
        dueDate.sendKeys(utils.getSampleDueDate());
        clickSave();
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void linkAnotherCustomerIfThereIsNoCustomerLinked(String customerType) {
        if (utils.isElementPresent(noRecordsFound)) {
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
            String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
            chargedOffenceField.sendKeys(uniqueText);
            waits.waitForElementToBeClickableAndClick(saveAssociatedInformationButton);
        }
    }

    public void getCaseName() {
        Thread currentThread = Thread.currentThread();
        String caseName = caseNameField.getAttribute("value");
        scenarioDataContainer.putValue("caseName" + currentThread.getId(), caseName);
    }

    public void rescoreCustomerCddRiskWithReason(String reason) {
        waits.waitForElementToBeClickableAndClick(rescoreButton);
        utils.chooseValueFromSelectDropdown(cddRescoringReasonDropdown, reason);
        String commentValue = utils.getTextWithUniqueTimestamp("Test rescoring comment");
        scenarioDataContainer.putValue("testComment", commentValue);
        cddRescoringCommentFiled.sendKeys(commentValue);
        waits.waitForElementToBeClickableAndClick(cddRescoringAddCustomerNotesCheckbox);
        cddRescoringSubmitButton.click();
    }

    public void adjustCustomerCddRiskWithReason(String reason) {
        waits.waitForElementToBeClickableAndClick(adjustRiskButton);
        externalInfoScoreContributionField.clear();
        externalInfoScoreContributionField.sendKeys("150");
        utils.clickElementUntilIsPresented(cddRiskAdjustmentReasonChoiceCloseButton, initCommonNetRevealPage()
                .getErrorOrWarningMessageWebElement());
        utils.chooseElementFromTokenizedDropdown(cddRiskAdjustmentReasonDropdown, reason);
        String commentValue = utils.getTextWithUniqueTimestamp("Test rescoring comment");
        scenarioDataContainer.putValue("testComment", commentValue);
        cddRiskAdjustmentCommentFiled.sendKeys(commentValue);
        saveButton.click();
    }

    public boolean isCommentValuePresentOnPage() {
        String commentXpath = "//*[contains(text(),'" + scenarioDataContainer.getValue("testComment") + "')]";
        boolean isPresent = utils.isElementPresent(By.xpath(commentXpath));
        while (!isPresent && goToNextPageIfExists()) {
            waits.waitForElementVisibility(getHeader());
            isPresent = utils.isElementPresent(By.xpath(commentXpath));
        }
        return isPresent;
    }

    public boolean goToNextPageIfExists() {
        boolean disableNextPageButtonNotExists = !utils.isElementPresent(disabledNextPageButton);
        if (disableNextPageButtonNotExists) {
            nextPageButton.click();
        }
        return disableNextPageButtonNotExists;
    }

    public void adjustCustomerCddRiskWithReasonForVisa(String reason) {
        waits.waitForElementToBeClickableAndClick(adjustRiskButton);
        waits.waitForElementToBeClickableAndClick(adjustReasonTextBox);
        String xpath = String.format("//li[text()='%s']", reason);
        driver.findElement(By.xpath(xpath)).click();
        String commentValue = utils.getTextWithUniqueTimestamp("Test rescoring comment");
        scenarioDataContainer.putValue("testComment", commentValue);
        waits.waitForElementToBeClickableAndClick(cddRiskAdjustmentCommentFiled);
        cddRiskAdjustmentCommentFiled.sendKeys(commentValue);
        adjustRiskSaveButton.click();
        clickRefreshButton();
    }

    public void clickOnAlertIdLink() {
        waits.waitForElementToBeClickableAndClick(alertLink);
    }

    public String getCurrentCddRisk() {
        waits.waitForElementVisibility(currentCddRiskScore);
        return currentCddRiskScore.getText();
    }

    public String getCurrentScoreDate() {
        waits.waitForElementVisibility(currentScoreDate);
        return currentScoreDate.getText();
    }

    public String getNextReviewDate() {
        waits.waitForElementVisibility(currentNextReviewDate);
        return currentNextReviewDate.getText();
    }

    public void deSelectAllReasonForCddRiskAdjustment() {
        WebElement popup = driver.findElement(By.id("screenPopupContainer"));

        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].style.width='900px';"
                        + "arguments[0].style.height='600px';"
                        + "arguments[0].style.maxWidth='none';", popup
        );
        waits.waitForElementToBeClickableAndClick(adjustRiskButton);
        for (WebElement reason : unSelectAllSelectedReasonForAdjustmentRiskButtons) {
            waits.waitForElementToBeClickableAndClick(reason);
        }
        String commentValue = utils.getTextWithUniqueTimestamp("Test rescoring comment");
        scenarioDataContainer.putValue("testComment", commentValue);
        waits.waitForElementToBeClickableAndClick(cddRiskAdjustmentCommentFiled);
        cddRiskAdjustmentCommentFiled.sendKeys(commentValue);
        adjustRiskSaveButton.click();
        clickRefreshButton();
    }

    public void clickOnPDFDownloadLink() {
        waits.waitForElementToBeClickableAndClick(documentLink);
    }

    public void verifyAmlqPdfDownloadedSuccessfully() {
        DownloadHelper downloadHelper = new DownloadHelper();
        downloadHelper.waitForFileDownload();
        if (!downloadHelper.isPdfDownloaded("VBC_AMLQ_GoodPDF_Editable")) {
            throw new RuntimeException("AMLQ PDF was not downloaded successfully");
        }
    }

    public boolean isPdfDownloaded(String downloadPath, String fileNameContains, int timeout) {

        File folder = new File(downloadPath);

        System.out.println("Checking download folder: " + downloadPath);

        if (!folder.exists()) {
            folder.mkdirs();
            return false;
        }

        for (int i = 0; i < timeout; i++) {

            File[] pdfFiles = folder.listFiles((dir, name) -> {

                String lowerName = name.toLowerCase();

                // ignore incomplete downloads
                if (lowerName.endsWith(".crdownload") || lowerName.endsWith(".tmp")) {
                    return false;
                }

                return lowerName.endsWith(".pdf")
                        && lowerName.contains(fileNameContains.toLowerCase());
            });

            if (pdfFiles != null && pdfFiles.length > 0) {

                // EXTRA SAFETY: ensure file is fully written
                File file = pdfFiles[0];

                if (file.length() > 0) {
                    System.out.println("PDF found: " + file.getName());
                    return true;
                }
            }

            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return false;
            }
        }

        System.out.println("PDF not found in folder within timeout");
        return false;
    }

    public boolean isDownloaded(String downloadDir, String fileContains, int timeout) {

        File folder = new File(downloadDir);

        for (int i = 0; i < timeout; i++) {

            File[] files = folder.listFiles((d, name) ->
                    name.endsWith(".pdf")
                            && name.contains(fileContains)
                            && !name.endsWith(".crdownload")
                            && !name.endsWith(".tmp")
            );

            if (files != null && files.length > 0) {

                File f = files[0];

                long size1 = f.length();
                try {
                    Thread.sleep(1000);
                } catch (Exception ignored) {
                }
                long size2 = f.length();

                if (size1 > 0 && size1 == size2) {
                    System.out.println("Downloaded: " + f.getName());
                    return true;
                }
            }

            try {
                Thread.sleep(1000);
            } catch (Exception ignored) {
            }
        }

        return false;
    }

    public File findDownloadedFile(String fileContains) {

        String[] paths = {
                System.getProperty("user.dir") + "/artifacts/selenium-download",
                System.getProperty("user.home") + "/Downloads",
                System.getProperty("java.io.tmpdir") + "/downloads"
        };

        for (String path : paths) {

            File folder = new File(path);

            if (!folder.exists()) { continue; }

            File[] files = folder.listFiles();

            if (files == null) { continue; }

            for (File f : files) {

                String name = f.getName().toLowerCase();

                if (name.contains(fileContains.toLowerCase())
                        && name.endsWith(".pdf")
                        && !name.endsWith(".crdownload")) {

                    return f;
                }
            }
        }

        return null;
    }

    public boolean waitForDownload(String fileContains, int timeoutSec) {
        for (int i = 0; i < timeoutSec; i++) {
            File downloadedFile = findDownloadedFile(fileContains);
            if (downloadedFile != null && downloadedFile.length() > 0) {
                return true;
            }
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return false;
            }
        }
        return false;
    }
}