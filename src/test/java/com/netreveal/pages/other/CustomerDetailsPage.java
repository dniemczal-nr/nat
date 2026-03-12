package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.Objects;
import static com.google.common.truth.Truth.assertThat;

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

    @FindBy(xpath = "//div[contains(@class,'success')][contains(text(),'Workflow action completed')]")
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

    @FindBy(xpath = "//td[contains(@class,'RELATED_AS')][contains(text(),'Business')]")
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

    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFound;

    @FindBy(xpath = "(//tr[contains(@id,'CurrentExemptionsrow')])[1]")
    private WebElement firstCurrentExemptionsRow;

    @FindBy(xpath = "//a[contains(text(),'Date Charged:')]")
    private WebElement arrestDetailsInformation;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'CustCurrentMonitors')]")
    private WebElement customersCurrentMonitorsSection;

    @FindBy(xpath = "//input[contains(@id, 'alertID')]")
    private WebElement alertIdValue;

    @FindBy(xpath = "//span[contains(@class,'chevron-right')]")
    private WebElement nextPageButton;

    public void accessAssociatedInformationTab() {
        waits.waitForElementToBeClickableAndClick(associatedInformationTab);
    }

    public void clickAddItemButton() {
        waits.waitForElementToBeClickableAndClick(addItemButton);
    }

    public void selectArrestDetailsOption() {
        waits.waitForProcessingToFinish(processingTable);
        Actions actions = new Actions(driver);
        actions.moveToElement(addItemButton)
                .build()
                .perform();
        waits.waitForElementToBeClickableAndClick(arrestDetailsOption);
    }

    public void fillRequiredFields() {
        waits.waitForElementVisibility(addArrestDetailsHeader);
        waits.waitForElementVisibility(dateChargedField);
        dateChargedField.sendKeys(utils.getSampleDate());
        waits.waitForElementVisibility(chargedOffenceField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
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
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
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
        waits.waitForProcessingToFinish(processingTable);
        String path = "//div[contains(@id,'Arrest Details')]/div/a[contains(text(),'"
                + scenarioDataContainer.getValue("valueOfChargedOffenceField") + "')]";
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectedValuesOfAlertArePresent() {

        String orbisId =  driver.findElement(By.xpath(
                ".//table/tbody//tr/td[@class='Bvd_Id_Number' and //span[string-length(text()) > 0]]  |"
                        + " //table/tbody//tr/td[@class='Bvd_Id_Number']//span[string-length(text()) > 0]  |"
                        + " .//span[contains(@class,'Bvd_Id_Number')]//span[string-length(text()) > 0]"
        )).getText();

        String adminUrl = driver.findElement(By.xpath(
                ".//table/tbody//tr/td[@class='KYB_KYP_URL' and //span[string-length(text()) > 0]]  |"
                        + " //table/tbody//tr/td[@class='KYB_KYP_URL']//span[string-length(text()) > 0]  |"
                        + " .//span[contains(@class,'KYB_KYP_URL')]//span[string-length(text()) > 0] |"
                        + " .//span[contains(@class,'KYB_KYP_URL')]//a[string-length(text()) > 0] "
        )).getText();

        String searchResult = driver.findElement(By.xpath(
                ".//table/tbody//tr/td[@class='KYB_BvD_Search_Result' and //span[string-length(text()) > 0]]  |"
                        + " //table/tbody//tr/td[@class='KYB_BvD_Search_Result']//span[string-length(text()) > 0]  |"
                        + " .//span[contains(@class,'KYB_BvD_Search_Result')]//span[string-length(text()) > 0]"
        )).getText();

        String businessEntityReviewResult = driver.findElement(By.xpath(
                ".//table/tbody//tr/td[@class='KYB_BvD_Review_Result' and //span[string-length(text()) > 0]]  |"
                        + " //table/tbody//tr/td[@class='KYB_BvD_Review_Result']//span[string-length(text()) > 0]  |"
                        + " .//span[contains(@class,'KYB_BvD_Review_Result')]//span[string-length(text()) > 0]"
        )).getText();

        String source = driver.findElement(By.xpath(
                ".//table/tbody//tr/td[@class='KYB_BvD_Source' and //span[string-length(text()) > 0]]  |"
                        + " //table/tbody//tr/td[@class='KYB_BvD_Source']//span[string-length(text()) > 0]  |"
                        + " .//span[contains(@class,'KYB_BvD_Source')]//span[string-length(text()) > 0]"
        )).getText();

        String sourceDate = driver.findElement(By.xpath(
                ".//table/tbody//tr/td[@class='KYB_BvD_Source_Date' and //span[string-length(text()) > 0]]  |"
                        + " //table/tbody//tr/td[@class='KYB_BvD_Source_Date']//span[string-length(text()) > 0]  |"
                        + " .//span[contains(@class,'KYB_BvD_Source_Date')]//span[string-length(text()) > 0]"
        )).getText();

        String path = "//div[contains(@id,'Arrest Details')]/div/a[contains(text(),'"
                + scenarioDataContainer.getValue("valueOfChargedOffenceField") + "')]";

        assertThat(Objects.equals(orbisId, scenarioDataContainer.getValue("orbisId"))).isTrue();
        assertThat(Objects.equals(adminUrl, scenarioDataContainer.getValue("adminUrl"))).isTrue();
        assertThat(Objects.equals(searchResult, scenarioDataContainer.getValue("searchResult"))).isTrue();
        assertThat(Objects.equals(businessEntityReviewResult, scenarioDataContainer.getValue(
                "businessEntityReviewResult"))).isTrue();
        assertThat(Objects.equals(source, scenarioDataContainer.getValue("source"))).isTrue();
        assertThat(Objects.equals(sourceDate, scenarioDataContainer.getValue("sourceDate"))).isTrue();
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
        Actions actions = new Actions(driver);
        actions.moveToElement(createNewAssociatedPartyArrow)
                .build()
                .perform();
        waits.waitForElementToBeClickableAndClick(personalOptionOfNewAssociatedParty);
    }

    public void fillRequiredField() {
        waits.waitForElementVisibility(newAssociatedPartyHeader);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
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
                    waits.waitForProcessingToFinish(processingTable);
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
        waits.waitForElementVisibility(firstCustomerId);
        String customerId = firstCustomerId.getText();
        scenarioDataContainer.putValue("customerId", customerId);
    }

    public boolean isSelectedCustomerLinked() {
        String path = "//td[contains(@class,'ID')][contains(text(),'"
                + scenarioDataContainer.getValue("customerId") + "')]";
        System.out.println(path);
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
            waits.waitForProcessingToFinish(processingTable);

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

    public boolean isRememberedAlertDescriptionPresent() throws InterruptedException {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(endOfInteractiveTable);
        String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        boolean isNextPagePresent = utils.isElementPresent(
                driver.findElement(By.xpath("//span[contains(@title, 'Go To Next Page')]")));
        while (isNextPagePresent) {
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            driver.findElement(By.xpath("//span[contains(@title, 'Go To Next Page')]")).click();
            waits.waitForProcessingToFinish(processingTable);

            isNextPagePresent = utils.isElementPresent(
                    driver.findElement(By.xpath("//span[contains(@title, 'Go To Next Page')]")));
        }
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
        String alertId = scenarioDataContainer.getValue("alertId");
        System.out.println("Alert ID: " + alertId);
        waits.waitForProcessingToFinish(processingTable);
        alertIdValue.click();
        alertIdValue.clear();
        alertIdValue.sendKeys(alertId);
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(firstEntityRow);
        waits.waitForProcessingToFinish(processingTable);
        alertIdValue.click();
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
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
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        dueDate.sendKeys(utils.getSampleDueDate());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isRememberedCaseNameDetailsPresent() throws InterruptedException {
        String caseName = scenarioDataContainer.getValue("caseNameDetails");
        System.out.println(caseName);
        boolean found;
        boolean nextPagePresent = utils.isElementPresent(goToNextPage);
        while (nextPagePresent) {
            if (caseName.length() > 25) {
                String displayedCaseName = caseName.substring(0, 25);
                String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
                System.out.println(path);
                waits.waitForElementVisibility(firstEntityRow);
                waits.waitForProcessingToFinish(processingTable);
                found = utils.isElementPresent(By.xpath(path));
            } else {
                String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
                System.out.println(path);
                waits.waitForElementVisibility(firstEntityRow);
                waits.waitForProcessingToFinish(processingTable);
                found = utils.isElementPresent(By.xpath(path));
            }
            if (found) {
                return true;
            }
            goToNextPage.click();
            waits.waitForProcessingToFinish(processingTable);
            nextPagePresent = utils.isElementPresent(goToNextPage);
        }
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
            System.out.println(path);
            waits.waitForElementVisibility(firstEntityRow);
            waits.waitForProcessingToFinish(processingTable);
            found = utils.isElementPresent(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
            System.out.println(path);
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
                found = utils.isElementPresent(By.xpath(path));
            } else {
                String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
                waits.waitForElementVisibility(firstEntityRow);
                found = utils.isElementPresent(By.xpath(path));
            }
            if (found) {
                return true;
            }
            goToNextPage.click();
            nextPagePresent = utils.isElementPresent(goToNextPage);
        }
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + displayedCaseName + "')]";
            waits.waitForElementVisibility(firstEntityRow);
            found = utils.isElementPresent(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'CASE_NAME')]/a[contains(text(),'" + caseName + "')]";
            waits.waitForElementVisibility(firstEntityRow);
            found = utils.isElementPresent(By.xpath(path));
        }
        return found;
    }

    public void selectRememberedCase() {
        String caseName = scenarioDataContainer.getValue("caseName");
        System.out.println(caseName);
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
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        clickContinue();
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
            String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
            chargedOffenceField.sendKeys(uniqueText);
            waits.waitForElementToBeClickableAndClick(saveAssociatedInformationButton);
        }
    }

    public void getCaseName() {
        Thread currentThread = Thread.currentThread();
        String caseName = caseNameField.getAttribute("value");
        scenarioDataContainer.putValue("caseName" + currentThread.getId(), caseName);
    }
}