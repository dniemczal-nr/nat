package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;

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

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameField;

    @FindBy(xpath = "//td[contains(@class,'UserNameResults')]/a")
    private WebElement groupNameButton;

    @FindBy(xpath = "//span[contains(@class,'AssignedTo')]")
    private WebElement assignment;

    @FindBy(xpath = "(//td[contains(@class,'CaseAttachedFile_DocumentName')]/a[contains(@target,'new')])[1]")
    private WebElement firstAttachedDocumentName;

    @FindBy(xpath = "(//tr[contains(@id,'row')])[1]")
    private WebElement firstAttachedFilesRow;

    @FindBy(xpath = "(//img[contains(@alt,'Delete Attachment')])[1]")
    private WebElement firstDeleteTrashIcon;

    @FindBy(xpath = "(//span[contains(@class,'TypeSubType')])[2]")
    private WebElement caseTypeSubType;

    @FindBy(xpath = "//span[contains(@id,'ChangeCaseType')]")
    private WebElement changeCaseTypeButton;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'Correspondent Banking')]")
    private WebElement typeSubTypeDropdownSelectedOptionAmlCb;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'Suspicious Activity')]")
    private WebElement typeSubTypeDropdownSelectedOptionAmlSa;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]/option[text()='AML']")
    private WebElement typeSubTypeDropdownOptionToSelectAml;

    @FindBy(xpath = "//select[contains(@name,'DOMAIN_ID')]/option[contains(text(),'Suspicious Activity')]")
    private WebElement typeSubTypeDropdownOptionToSelectAmlSa;

    @FindBy(xpath = "//span[contains(@id,'AttachFile')]/img")
    private WebElement attachFileButton;

    @FindBy(xpath = "//input[contains(@name,'DOCUMENT_NAME')]")
    private WebElement documentNameField;

    @FindBy(xpath = "//input[contains(@name,'DOCUMENT_URL')]")
    private WebElement chooseFileButton;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(text(),'Submit')]")
    private WebElement submitButton;

    @FindBy(xpath = "//a[contains(@id,'LinkNewParty')]/img")
    private WebElement plusIconArrow;

    @FindBy(xpath = "//a[contains(@id,'LinkAssocPartyButton')]/img")
    private WebElement personIconAddAssoPartyArrow;

    @FindBy(xpath = "//input[contains(@name,'LASTNAME')]")
    private WebElement associatedPartyLastNameField;

    @FindBy(xpath = "//a[contains(@title,'Link Customer To Case')]/span/img")
    private WebElement linkCustomerToCaseArrow;

    @FindBy(xpath = "//input[contains(@id,'CustomerSourceRefID')]")
    private WebElement customerIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CUSTOMER')]/a)[1]")
    private WebElement firstAvailableToSelectCustomer;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntitiesRow;

    @FindBy(xpath = "//span[contains(@id,'_LinkCustomerButton')]/img")
    private WebElement personIconLinkCustomer;

    @FindBy(xpath = "//input[contains(@id,'CaseName')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//span[contains(@id,'Accounts_LinkToCase')]/img")
    private WebElement linkAccountToCaseArrow;

    @FindBy(xpath = "//input[contains(@name,'ACCOUNT_NAME')]")
    private WebElement accountNameField;

    @FindBy(xpath = "(//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a)[1]")
    private WebElement firstAvailableToSelectAccount;

    @FindBy(xpath = "//span/img[contains(@alt,'Link a card to the case')]")
    private WebElement linkCardToCaseArrow;

    @FindBy(xpath = "//input[contains(@name,'CARD_HOLDER_NAME')]")
    private WebElement cardNameField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CARD')]/a)[1]")
    private WebElement firstCardNumber;

    @FindBy(xpath = "//span[contains(@id,'LinkEmployeeToCase')]/img")
    private WebElement linkEmployeeToCaseButton;

    @FindBy(xpath = "//input[contains(@id,'EmployeeSearch_EmployeeId')]")
    private WebElement employeeIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_EMPLOYEE')]/a)[1]")
    private WebElement firstEmployee;

    @FindBy(xpath = "//span[contains(@id,'LinkEmployeeButton')]/img")
    private WebElement personIconLinkEmployee;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement createCaseNameField;

    @FindBy(xpath = "//span[contains(@id,'CreateNewCaseLinkEmployee')]/img")
    private WebElement linkEmployeeToNewCaseIcon;

    @FindBy(xpath = "(//td[contains(@class,'EMPLOYEE_NAME')]/a)[1]")
    private WebElement firstEmployeeName;

    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]/img")
    private WebElement linkEmployeeToExistingCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//span[contains(@id,'AssociatedParties')]/img[contains(@alt,'Link another Associated Party')]")
    private WebElement linkAssociatedPartyButton;

    @FindBy(xpath = "//input[contains(@name,'ASSOCIATED_PARTY_NAME')]")
    private WebElement associatedPartyNameField;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]")
    private WebElement firstAssociatedParty;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "//span[contains(@id,'LinkExistingAssocPartyButton')]/img")
    private WebElement personIconLinkAssoParty;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstCheckboxButton;

    private String successLabelCorrect = "CFG-20009 - Workflow action completed. ";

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
        waits.waitForElementVisibility(descriptionField);
        descriptionField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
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

    public boolean isAppropriateCardPresent() {
        String path = "//a[contains(text(),'" + scenarioDataContainer.getValue("cardNumber") + "')]";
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
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        minorGroupNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public boolean isCardLinkedCase() {
        String path = "//td[contains(@class,'CARD_NUMBER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("cardNumber") + "')]";
        waits.waitForElementVisibility(endOfCardsTable);
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectGroupToWhomCaseWillBeAssigned(String groupName) {
        String name = "%" + groupName + "%";
        groupNameField.clear();
        groupNameField.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(groupNameButton);
    }

    public boolean isCaseAssignToUser(String user) {
        if (!utils.isElementPresent(assignment)) {
            waits.waitForElementToBeClickableAndClick(caseManagementLabel);
        }
        if (user.equals("admin")) {
            user = "admin lastname";
        }
        String path = "//span[contains(@class,'AssignedTo')][contains(text(),'" + user + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void navigateToSpecifiedTabInContentTab(String tabName) {
        String partOfName = tabName.substring(0, 3);
        String path = "//a[contains(@id,'" + partOfName + "')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void getFirstAttachedDocumentName() {
        waits.waitForElementVisibility(firstAttachedFilesRow);
        scenarioDataContainer.putValue("documentName", firstAttachedDocumentName.getText());
    }

    public void deleteFirstAttachedDocumentUsingTrashIcon() {
        waits.waitForElementToBeClickableAndClick(firstDeleteTrashIcon);
    }

    public boolean isRememberedDocumentPresent() {
        String path = "//td[contains(@class,'CaseAttachedFile_DocumentName')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("documentName") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void getCaseTypeSubType() {
        waits.waitForElementVisibility(caseTypeSubType);
        scenarioDataContainer.putValue("caseTypeSubType", caseTypeSubType.getText());
    }

    public void clickChangeCaseTypeButton() {
        waits.waitForElementToBeClickableAndClick(changeCaseTypeButton);
    }

    public void fillRequiredToChangeCaseTypeFields() {
        waits.waitForElementToBeClickableAndClick(typeSubTypeDropdown);
        if (utils.isElementPresent(typeSubTypeDropdownSelectedOptionAmlCb)
                || utils.isElementPresent(typeSubTypeDropdownSelectedOptionAmlSa)) {
            waits.waitForElementToBeClickableAndClick(typeSubTypeDropdownOptionToSelectAml);
            scenarioDataContainer.putValue("typeSubType", typeSubTypeDropdownOptionToSelectAml.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(typeSubTypeDropdownOptionToSelectAmlSa);
            scenarioDataContainer.putValue("typeSubType", typeSubTypeDropdownOptionToSelectAmlSa.getText());
        }
    }

    public void clickAttachFileButton() {
        waits.waitForElementToBeClickableAndClick(attachFileButton);
    }

    public void fillRequiredToAttachFileFields() {
        waits.waitForElementVisibility(documentNameField);
        documentNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("documentName", utils.getTextWithUniqueTimestamp("BEAST text"));
        File file = new File(".\\TestFiles\\attachments\\BEAST.png");
        String absolutePath = file.getAbsolutePath();
        chooseFileButton.sendKeys(absolutePath);
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public boolean isRememberedTypeSubTypePresent() {
        String path = "//span[contains(@class,'TypeSubType')][contains(text(),'"
                + scenarioDataContainer.getValue("typeSubType") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void makeSureThatCaseHasDescription() {
        if (descriptionField.getText().equals("")) {
            descriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        }
    }

    public void navigateToSpecifiedTabInSubjectsTab(String tabName) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickPlusIconToAddAssociatedParty(String option) {
        String path = "//span[contains(@id,'LinkNewParty')][contains(text(),'" + option + "')]";
        waits.waitForElementToBeClickableAndClick(plusIconArrow);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void fillRequiredToAddPersonalAssociatedPartyField() {
        waits.waitForElementVisibility(associatedPartyLastNameField);
        associatedPartyLastNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("associatedPartyName", utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickSubmit() {
        waits.waitForElementToBeClickableAndClick(submitButton);
    }

    public boolean isRememberedAssociatedPartyPresent() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("associatedPartyName") + "')]";
        waits.waitForElementVisibility(previousNextButton);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickPersonIconToAddAssociatedParty(String option) {
        String path = "//span[contains(@id,'LinkAssocPartyButton')][contains(text(),'" + option + "')]";
        waits.waitForElementToBeClickableAndClick(personIconAddAssoPartyArrow);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void navigateToTabInCaseDetailsTab(String tabName) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCustomerToCaseArrow() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToCaseArrow);
    }

    public void findCustomerById(String customerId) {
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        searchButton.click();
    }

    public void getFirstAvailableCustomerName() {
        String firstCustomerName = firstAvailableToSelectCustomer.getText();
        String customerName = firstCustomerName.substring(7);
        scenarioDataContainer.putValue("customerName", customerName);
    }

    public void selectFirstAvailableCustomer() {
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCustomer);
    }

    public boolean isRememberedCustomerPresent() {
        String path = "//td[contains(@class,'CUSTOMER_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("customerName") + "')]";
        waits.waitForElementVisibility(firstEntitiesRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectRememberedCustomer() {
        String path = "//td[contains(@class,'CUSTOMER_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("customerName") + "')]";
        waits.waitForElementVisibility(firstEntitiesRow);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickPersonIconToLinkCustomer() {
        waits.waitForElementToBeClickableAndClick(personIconLinkCustomer);
    }

    public void getCaseName() {
        waits.waitForElementVisibility(caseNameField);
        scenarioDataContainer.putValue("caseName", caseNameField.getAttribute("value"));
    }

    public boolean isRememberedAccountPresent() {
        String path = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("accountId") + "')]";
        waits.waitForElementVisibility(firstEntitiesRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectRememberedAccount() {
        String path = "//td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("accountId") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkAccountToCaseArrow() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCaseArrow);
    }

    public void findAccountByName(String accountName) {
        waits.waitForElementVisibility(accountNameField);
        accountNameField.clear();
        accountNameField.sendKeys(accountName);
        searchButton.click();
    }

    public void getFirstAvailableAccountName() {
        String firstAccountName = firstAvailableToSelectAccount.getText();
        String accountName = firstAccountName.substring(7);
        scenarioDataContainer.putValue("accountId", accountName);
    }

    public void selectFirstAvailableAccount() {
        waits.waitForElementVisibility(firstEntitiesRow);
        waits.waitForElementToBeClickableAndClick(firstAvailableToSelectAccount);
    }

    public boolean isRememberedTransactionPresent() {
        String path = "//td[contains(@class,'SOURCE_TXN_NUM')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("transactionId") + "')]";
        waits.waitForElementVisibility(firstEntitiesRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectRememberedTransaction() {
        String path = "//td[contains(@class,'SOURCE_TXN_NUM')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("transactionId") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCardToCaseArrow() {
        waits.waitForElementToBeClickableAndClick(linkCardToCaseArrow);
    }

    public void findCardByName(String cardName) {
        waits.waitForElementVisibility(cardNameField);
        cardNameField.clear();
        cardNameField.sendKeys(cardName);
        searchButton.click();
    }

    public void getFirstCardNumber() {
        String cardNumber = firstCardNumber.getText();
        String selectedCardNumber = cardNumber.substring(7);
        scenarioDataContainer.putValue("cardNumber", selectedCardNumber);
    }

    public void selectFirstCard() {
        waits.waitForElementToBeClickableAndClick(firstCardNumber);
    }

    public void selectRememberedCard() {
        String path = "//td[contains(@class,'CARD_NUMBER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("cardNumber") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkEmployeeToCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeToCaseButton);
    }

    public void findEmployeeById(String employeeId) {
        waits.waitForElementVisibility(employeeIdField);
        employeeIdField.clear();
        employeeIdField.sendKeys(employeeId);
        searchButton.click();
    }

    public void getFirstEmployeeName() {
        String employeeName = firstEmployee.getText();
        String selectedEmployee = employeeName.substring(7);
        scenarioDataContainer.putValue("employeeName", selectedEmployee);
    }

    public void selectFirstEmployee() {
        waits.waitForElementToBeClickableAndClick(firstEmployee);
    }

    public boolean isRememberedEmployeePresent() {
        String path = "//td[contains(@class,'EMPLOYEE_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("employeeName") + "')]";
        waits.waitForElementVisibility(firstEmployeeName);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickPersonIconToLinkEmployee() {
        waits.waitForElementToBeClickableAndClick(personIconLinkEmployee);
    }

    public void selectFirstCheckbox() {
        waits.waitForElementVisibility(firstEntitiesRow);
        waits.waitForElementToBeClickableAndClick(firstAvailableCheckbox);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(createCaseNameField);
        createCaseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickLinkEmployeeToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeToNewCaseIcon);
    }

    public void getFirstAvailableEmployeeNameInSubjectTab() {
        waits.waitForElementVisibility(firstEmployeeName);
        scenarioDataContainer.putValue("employeeName", firstEmployeeName.getText());
    }

    public void selectFirstAvailableEmployee() {
        waits.waitForElementToBeClickableAndClick(firstEmployeeName);
    }

    public void clickLinkEmployeeToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkEmployeeToExistingCaseIcon);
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

    public void clickLinkAssociatedPartyButton() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyButton);
    }

    public void findAssociatedPartyByName(String associatedPartyName) {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.clear();
        associatedPartyNameField.sendKeys(associatedPartyName);
        searchButton.click();
    }

    public void getFirstAssociatedPartyName() {
        scenarioDataContainer.putValue("associatedPartyName", firstAssociatedParty.getText());
    }

    public void selectFirstAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(firstAssociatedParty);
    }

    public void clickMainActionButtonWithOption(String option) {
        String path = "//span[contains(@id,'MainActionButton')][contains(text(),'" + option + "')]";
        waits.waitForElementToBeClickableAndClick(mainActionButton);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickPersonIconToLinkAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(personIconLinkAssoParty);
    }

    public void getFirstSelectAssociatedPartyName() {
        String associatedPartyName = firstAssociatedParty.getText();
        String selectedAssociatedParty = associatedPartyName.substring(7);
        scenarioDataContainer.putValue("associatedPartyName", selectedAssociatedParty);
    }

    public void chooseFirstAssociatedPartyCheckbox() {
        waits.waitForElementVisibility(firstAssociatedParty);
        waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
    }

    public void selectRememberedAssociatedParty() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("associatedPartyName") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }
}