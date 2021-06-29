package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;

public class AssociatedPartyDetailsPage extends CommonNetRevealPage<AssociatedPartyDetailsPage> {

    @FindBy(xpath = "//a[contains(@title,'Add New Associated Information Item')]//img")
    private WebElement addItemButton;

    @FindBy(xpath = "//span[contains(@id,'AddArrestDetailItem')]")
    private WebElement arrestDetailsOption;

    @FindBy(xpath = "//span[contains(text(),'Add Arrest Details')]")
    private WebElement addArrestDetailsHeader;

    @FindBy(xpath = "//input[contains(@id,'ArrestDetails_DateCharged')]")
    private WebElement dateChargedField;

    @FindBy(xpath = "//input[contains(@id,'ArrestDetails_ChargeOffence')]")
    private WebElement chargedOffenceField;

    @FindBy(xpath = "//span[contains(@id,'AssociatedInformation')][contains(text(),'Save')]")
    private WebElement saveAssociatedInformationButton;

    @FindBy(xpath = "//span[contains(text(),'Edit Arrest Details')]")
    private WebElement editArrestDetailsHeader;

    @FindBy(xpath = "//span[contains(@id,'ArrestDetailsCopy')]")
    private WebElement copyButton;

    @FindBy(xpath = "//a[contains(@id,'PartyName')]/img")
    private WebElement editNameButton;

    @FindBy(xpath = "//input[contains(@id,'AssocPartyLastName')]")
    private WebElement nameField;

    @FindBy(xpath = "//span[contains(@id,'AssocPartyName_Save')]")
    private WebElement updateButton;

    @FindBy(xpath = "//span[contains(@id,'ContentNotes')]/img")
    private WebElement attachNewToAssociatedPartyNoteButton;

    @FindBy(xpath = "//textarea[contains(@id,'AddNoteText')]")
    private WebElement addNoteTextArea;

    @FindBy(xpath = "//span[contains(@id,'AddNote')][contains(text(),'Save')]")
    private WebElement addNoteButton;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "(//span[contains(@class,'AssociatedPartySummary_SummaryFor')])[2]")
    private WebElement associatedPartySummary;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstAlertRow;

    @FindBy(xpath = "//span[contains(@id,'CreateCaseLink')]/img")
    private WebElement linkAssociatedPartyToNewCaseButton;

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

    @FindBy(xpath = "//a[contains(@title,'Minimise')]")
    private WebElement minimiseButton;

    @FindBy(xpath = "//td[contains(@class,'closed_vertical')]/div[contains(@id,'AlertsSearch')]/ul/li/a")
    private WebElement alertsSearchMinimiseButton;

    @FindBy(xpath = "//a[contains(@title,'Maximise')]")
    private WebElement maximiseButton;

    @FindBy(xpath = "//a[contains(text(),'Date Charged:')]")
    private WebElement arrestDetailsInformation;

    @FindBy(xpath = "//img[contains(@alt,'Attach File')]")
    private WebElement attachFileButton;

    @FindBy(xpath = "//input[contains(@name,'DOCUMENT_NAME')]")
    private WebElement documentNameField;

    @FindBy(xpath = "//input[contains(@name,'DOCUMENT_URL')]")
    private WebElement chooseFileButton;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "(//td[contains(@class,'AttachedFiles_docName')]/a)[1]")
    private WebElement firstAttachedDocumentName;

    @FindBy(xpath = "(//tr[contains(@id,'row')])[1]")
    private WebElement firstAttachedFilesRow;

    @FindBy(xpath = "(//img[contains(@alt,'Remove Document')])[1]")
    private WebElement firstDeleteTrashIcon;

    @FindBy(xpath = "//img[contains(@alt,'Link another customer')]")
    private WebElement linkAnotherCustomerButton;

    @FindBy(xpath = "//input[contains(@id,'CustomerSourceRefID')]")
    private WebElement customerIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CUSTOMER')]/a)[1]")
    private WebElement firstAvailableToSelectCustomer;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntitiesRow;

    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFoundLabel;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstCustomerName;

    @FindBy(xpath = "(//img[contains(@alt,'Unlink')])[1]")
    private WebElement unlinkFirstEntityButton;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Customers')]")
    private WebElement customersSection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'SubjectsAssociatedParties')]")
    private WebElement otherAssociatePartySection;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'OtherAssociatedParties')]")
    private WebElement otherAssociatePartySectionForCaseEntity;

    @FindBy(xpath = "(//img[contains(@alt,'Related As')])[1]")
    private WebElement firstRelatedAsButton;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'LINK_TYPE')][contains(text(),'Business Associate')]")
    private WebElement firstCustomerRecordBusinessAssociateRelationshipStatus;

    @FindBy(xpath = "//span[contains(text(),'is Related to Associated Party')]")
    private WebElement typeOfRelationshipHeader;

    @FindBy(xpath = "//select[contains(@name,'PARENT_LINK_CODE')]")
    private WebElement relationshipTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'PARENT_LINK_CODE')]/option[contains(text(),'Business')]")
    private WebElement businessRelationshipType;

    @FindBy(xpath = "//select[contains(@name,'PARENT_LINK_CODE')]/option[contains(text(),'Other')]")
    private WebElement otherRelationshipType;

    @FindBy(xpath = "//span[contains(@id,'Association')][contains(text(),'Save')]")
    private WebElement saveRelationshipStatusButton;

    @FindBy(xpath = "//img[contains(@alt,'Link another Associated Party')]")
    private WebElement linkAnotherAssociatedPartyButton;

    @FindBy(xpath = "//input[contains(@name,'ASSOCIATED_PARTY_NAME')]")
    private WebElement associatedPartyNameField;

    @FindBy(xpath = "//input[contains(@name,'SOURCE_SYSTEM')]")
    private WebElement associatedPartySourceField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_ASSOC_PARTY')]/a)[1]")
    private WebElement firstAssociatedPartyAvailableToSelect;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]")
    private WebElement firstAssociatedPartyName;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_ASSIGNED_RISK')]")
    private WebElement cddRiskDropdown;

    @FindBy(xpath = "//select[contains(@id,'CDDRiskFactor')]/option[contains(text(),'Low')]")
    private WebElement cddRiskDropdownOptionLow;

    @FindBy(xpath = "//select[contains(@id,'CDDRiskFactor')]/option[contains(text(),'Medium')]")
    private WebElement cddRiskDropdownOptionMedium;

    @FindBy(xpath = "//select[contains(@id,'CDDRiskFactor')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'Low')]")
    private WebElement cddRiskDropdownSelectedOptionLow;

    @FindBy(xpath = "//span[contains(@id,'CDDRiskFactors')][contains(text(),'Save')]")
    private WebElement saveCddRiskButton;

    @FindBy(xpath = "//a[contains(@id,'PEP_Edit')]/img")
    private WebElement editPepButton;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_PEP_FLAG')]")
    private WebElement pepDropdown;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_PEP_FLAG')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'No')]")
    private WebElement pepDropdownSelectedOptionNo;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_PEP_FLAG')]/option[contains(text(),'Yes')]")
    private WebElement pepDropdownOptionYes;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_PEP_FLAG')]/option[contains(text(),'No')]")
    private WebElement pepDropdownOptionNo;

    @FindBy(xpath = "//span[contains(@id,'PEP')][contains(text(),'Save')]")
    private WebElement savePepButton;

    @FindBy(xpath = "//a[contains(@id,'PEPType_Edit')]/img")
    private WebElement editPepTypeButton;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_PEP_TYPE')]")
    private WebElement pepTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_PEP_TYPE')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'Unknown')]")
    private WebElement pepTypeDropdownSelectedOptionUnknown;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_PEP_TYPE')]/option[contains(text(),'Unknown')]")
    private WebElement pepDropdownOptionUnknown;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_PEP_TYPE')]/option[contains(text(),'International')]")
    private WebElement pepDropdownOptionInternational;

    @FindBy(xpath = "//a[contains(@id,'Sanctioned')]/img")
    private WebElement editSanctionedButton;

    @FindBy(xpath = "//a[contains(@id,'OnWatchList')]/img")
    private WebElement editOnOtherWatchListButton;

    @FindBy(xpath = "//a[contains(@id,'RCA')]/img")
    private WebElement editRcaButton;

    @FindBy(xpath = "//select[contains(@name,'CONNECTED_PARTY_SANCTIONED')]")
    private WebElement sanctionedDropdown;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_BLACK_LISTED_FLAG')]")
    private WebElement onOtherWatchListDropdown;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_RCA_FLAG')]")
    private WebElement rcaDropdown;

    @FindBy(xpath = "//select[contains(@name,'CONNECTED_PARTY_SANCTIONED')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'No')]")
    private WebElement sanctionedSelectedOptionNo;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_BLACK_LISTED_FLAG')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'No')]")
    private WebElement onOtherWatchListSelectedOptionNo;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_RCA_FLAG')]/option[contains(@selected,'selected')]"
            + "[contains(text(),'No')]")
    private WebElement rcaSelectedOptionNo;

    @FindBy(xpath = "//select[contains(@name,'CONNECTED_PARTY_SANCTIONED')]/option[contains(text(),'Yes')]")
    private WebElement sanctionedOptionYes;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_BLACK_LISTED_FLAG')]/option[contains(text(),'Yes')]")
    private WebElement onOtherWatchListOptionYes;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_RCA_FLAG')]/option[contains(text(),'Yes')]")
    private WebElement rcaOptionYes;

    @FindBy(xpath = "//select[contains(@name,'CONNECTED_PARTY_SANCTIONED')]/option[contains(text(),'No')]")
    private WebElement sanctionedOptionNo;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_BLACK_LISTED_FLAG')]/option[contains(text(),'No')]")
    private WebElement onOtherWatchListOptionNo;

    @FindBy(xpath = "//select[contains(@name,'ASSOC_PARTY_RCA_FLAG')]/option[contains(text(),'No')]")
    private WebElement rcaOptionNo;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    private WebElement mainActionHover;

    @FindBy(xpath = "//span[contains(@id,'Sanction')][contains(text(),'Save')]")
    private WebElement saveSanctionButton;

    @FindBy(xpath = "//span[contains(@id,'OnWatchList')][contains(text(),'Save')]")
    private WebElement saveOnOtherWatchListButton;

    @FindBy(xpath = "//span[contains(@id,'RCA')][contains(text(),'Save')]")
    private WebElement saveRcaButton;

    @FindBy(xpath = "(//td[contains(@class,'CaseName')]/a)[1]")
    private WebElement firstLinkedCaseName;

    @FindBy(xpath = "//a[contains(@id,'AssembleCaseInformation')]/span[contains(@id,'Subjects')]/img")
    private WebElement subjectsTabCase;

    @FindBy(xpath = "//a[contains(@id,'tab')][contains(text(),'Other Associated Parties')]")
    private WebElement otherAssociatedPartyTabSubjectsCase;

    @FindBy(xpath = "//input[contains(@id,'AssociatedParties_Name_filterCell')]")
    private WebElement searchAssociatedPartyByNameFilterCell;

    @FindBy(xpath = "//a[contains(@title,'Back')]")
    private WebElement backButton;

    @FindBy(xpath = "//input[contains(@id,'AlertSubjectSearch_ID')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "(//input[contains(@id,'SearchAlertCreatedBetween')])[1]")
    private WebElement searchDataFrom;

    @FindBy(xpath = "//span[contains(text(),'Delete')]")
    private WebElement deleteButton;

    @FindBy(xpath = "//span[contains(text(),'Clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//a[contains(@id,'SearchAssocParty')]/img[contains(@src,'plus')]")
    private WebElement supplementaryAttributesSectionPlusIcon;

    @FindBy(xpath = "//img[contains(@alt,'Refresh')]")
    private WebElement refreshButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntityRow;

    @FindBy(xpath = "//input[contains(@title,'Name')]")
    private WebElement associatedPartyNameFilterCell;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;

    public static AssociatedPartyDetailsPage initAssociatedPartyDetailsPage() {
        return new AssociatedPartyDetailsPage().get();
    }

    public void navigateToTab(String tab) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tab + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickAddItemButton() {
        waits.waitForElementVisibility(addItemButton);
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

    public void updateRequiredFields() {
        waits.waitForElementVisibility(editArrestDetailsHeader);
        waits.waitForElementVisibility(chargedOffenceField);
        chargedOffenceField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        chargedOffenceField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void getDataFromChargedOffenceField() {
        waits.waitForElementVisibility(editArrestDetailsHeader);
        String valueOfChargedOffenceField = chargedOffenceField.getAttribute("value");
        scenarioDataContainer.putValue("valueOfChargedOffenceField", valueOfChargedOffenceField);
    }

    public void clickDeleteButton() {
        waits.waitForElementToBeClickableAndClick(deleteButton);
    }

    public boolean isRememberedAssociatedInformationAboutArrestDetailsPresent() {
        String path = "//div[contains(@id,'Arrest Details')]/div/a[contains(text(),'"
                + scenarioDataContainer.getValue("valueOfChargedOffenceField") + "')]";
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(By.xpath(path));
    }

    public void navigateToArrestDetailsEditingSection(Integer number) {
        String path = "(//a[contains(@id,'EditAssociatedInformationArrestDetails')]/img)[" + number + "]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void navigateToRememberedArrestDetailsEditingSection() {
        String path = "(//a[contains(@id,'EditAssociatedInformationArrestDetails')]/img | "
                + "//div[contains(@id,'Arrest Details')]/div/a[contains(text(),'"
                + scenarioDataContainer.getValue("valueOfChargedOffenceField") + "')])[2]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void copyArrestDetailsAssociatedInformation() {
        waits.waitForElementToBeClickableAndClick(copyButton);
    }

    public void clickEditNameButton() {
        waits.waitForElementToBeClickableAndClick(editNameButton);
    }

    public void editName() {
        nameField.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        nameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickUpdate() {
        waits.waitForElementToBeClickableAndClick(updateButton);
        waits.waitForElementInvisibility(By.xpath("//input[contains(@id,'AssocPartyLastName')]"));
    }

    public boolean isCorrectAssociatedPartyNamePresent() {
        String path = "//span[contains(@class,'AssocPartyName')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickAttachNewToAssociatedPartyNoteButton() {
        waits.waitForElementToBeClickableAndClick(attachNewToAssociatedPartyNoteButton);
    }

    public void fillRequiredToAddNoteField() {
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        addNoteTextArea.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickAddNoteButton() {
        waits.waitForElementToBeClickableAndClick(addNoteButton);
    }

    public boolean isCorrectNotePresent() {
        String path = "//textarea[contains(@name,'NOTE_CONTENT')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMainActionButtonWithOption(String option) {
        String path = "//span[contains(@id,'MainActionButton')][contains(text(),'" + option + "')]";
        waits.waitForElementToBeClickableAndClick(mainActionButton);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void getAssociatedPartyName() {
        waits.waitForElementVisibility(associatedPartySummary);
        String associatedPartyName = associatedPartySummary.getText();
        String assoPartyName = associatedPartyName.substring(18);
        scenarioDataContainer.putValue("associatedPartyName", assoPartyName);
    }

    public boolean isRememberedAlertDescriptionPresent() {
        String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(firstAlertRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isRememberedAlertIdPresent() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId" + currentThread.getId()) + "')]";
        waits.waitForElementVisibility(firstAlertRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAssociatedPartyToNewCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyToNewCaseButton);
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

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isRememberedCaseNamePresent() {
        String caseName = scenarioDataContainer.getValue("caseName");
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'CaseName')]/a[contains(text(),'" + displayedCaseName + "')]";
            return utils.isElementPresent(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'CaseName')]/a[contains(text(),'" + caseName + "')]";
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void selectRememberedCase() {
        String caseName = scenarioDataContainer.getValue("caseName");
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'CaseName')]/a[contains(text(),'" + displayedCaseName + "')]";
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'CaseName')]/a[contains(text(),'" + caseName + "')]";
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        }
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

    public void clickAttachFileButton() {
        waits.waitForElementToBeClickableAndClick(attachFileButton);
    }

    public void fillRequiredToAttachFileFields() {
        waits.waitForElementVisibility(documentNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        documentNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("documentName", uniqueText);
        File file = new File("TestFiles/attachments/BEAST.png");
        String absolutePath = file.getAbsolutePath();
        System.out.println(absolutePath);
        WebElement addFile = driver.findElement(By.xpath("//input[contains(@name,'DOCUMENT_URL')]"));
        ((RemoteWebElement) addFile).setFileDetector(new LocalFileDetector());
        addFile.sendKeys(absolutePath);
    }

    public boolean isRememberedDocumentPresent() {
        String path = "//td[contains(@class,'docName')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("documentName") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void attachDocumentIfThereIsNoAttachmentAdded() {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(attachFileButton);
            waits.waitForElementVisibility(documentNameField);
            String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
            documentNameField.sendKeys(uniqueText);
            File file = new File("TestFiles/attachments/BEAST.png");
            String absolutePath = file.getAbsolutePath();
            WebElement addFile = driver.findElement(By.xpath("//input[contains(@name,'DOCUMENT_URL')]"));
            ((RemoteWebElement) addFile).setFileDetector(new LocalFileDetector());
            addFile.sendKeys(absolutePath);
            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public void getFirstAttachedDocumentName() {
        waits.waitForElementVisibility(firstAttachedFilesRow);
        scenarioDataContainer.putValue("documentName", firstAttachedDocumentName.getText());
    }

    public void deleteFirstAttachedDocumentUsingTrashIcon() {
        waits.waitForElementToBeClickableAndClick(firstDeleteTrashIcon);
    }

    public void clickLinkAnotherCustomerButton() {
        waits.waitForElementToBeClickableAndClick(linkAnotherCustomerButton);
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
        waits.waitForElementVisibility(customersSection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'CUSTOMER_NAME')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("customerName") + "')]";
            waits.waitForElementVisibility(firstEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void linkCustomerIfThereIsNoCustomerLinked(String customerId) {
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkAnotherCustomerButton);
            waits.waitForElementVisibility(customerIdField);
            customerIdField.clear();
            customerIdField.sendKeys(customerId);
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstAvailableToSelectCustomer);
        }
    }

    public void getFirstCustomerName() {
        waits.waitForElementVisibility(firstCustomerName);
        scenarioDataContainer.putValue("customerName", firstCustomerName.getText());
    }

    public void removeFirstLinkLinkInSubjectsTab() {
        waits.waitForElementToBeClickableAndClick(unlinkFirstEntityButton);
    }

    public void clickOnFirstRelatedAsIconInSubjectCustomersTab(String tab) {
        if (tab.equals("Other Associated Parties")) {
            tab = "AssociatedParties";
        }
        String path = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'" + tab + "')]";
        waits.waitForElementVisibility(By.xpath(path));
        waits.waitForElementToBeClickableAndClick(firstRelatedAsButton);
    }

    public void changeCustomerRelationshipType() {
        waits.waitForElementVisibility(typeOfRelationshipHeader);
        waits.waitForElementToBeClickableAndClick(relationshipTypeDropdown);
        if (utils.isElementPresent(firstCustomerRecordBusinessAssociateRelationshipStatus)) {
            waits.waitForElementToBeClickableAndClick(otherRelationshipType);
            scenarioDataContainer.putValue("relationshipStatus", otherRelationshipType.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(businessRelationshipType);
            scenarioDataContainer.putValue("relationshipStatus", businessRelationshipType.getText());
        }
    }

    public void clickSaveRelationshipStatusButton() {
        waits.waitForElementToBeClickableAndClick(saveRelationshipStatusButton);
    }

    public boolean isFirstRelationshipTypeInSubjectsTabIsChanged() {
        String value = scenarioDataContainer.getValue("relationshipStatus");
        if (value.equals("Other")) {
            value = "Acquaintance";
        }
        String path = "//tr[1]/td[contains(@class,'LINK_TYPE')][contains(text(),'" + value + "')]";
        waits.waitForElementVisibility(firstEntitiesRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAnotherAssociatedPartyButton() {
        waits.waitForElementToBeClickableAndClick(linkAnotherAssociatedPartyButton);
    }

    public void findAssociatedPartyByName(String associatedPartyName) {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.clear();
        associatedPartyNameField.sendKeys(associatedPartyName);
        searchButton.click();
    }

    public void findAssociatedPartyBySource(String associatedPartySource) {
        waits.waitForElementVisibility(associatedPartySourceField);
        associatedPartySourceField.clear();
        associatedPartySourceField.sendKeys(associatedPartySource);
        searchButton.click();
    }

    public void getFirstAvailableToSelectAssociatedPartyName() {
        String associatedPartyName = firstAssociatedPartyAvailableToSelect.getText();
        String selectedAssociatedParty = associatedPartyName.substring(7);
        scenarioDataContainer.putValue("associatedPartyName", selectedAssociatedParty);
    }

    public void selectFirstAvailableAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(firstAssociatedPartyAvailableToSelect);
    }

    public boolean isRememberedAssociatedPartyPresent() {
        waits.waitForElementVisibility(otherAssociatePartySection);
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            return false;
        } else {
            String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("associatedPartyName") + "')]";
            waits.waitForElementVisibility(firstEntitiesRow);
            return utils.isElementPresent(By.xpath(path));
        }
    }

    public void linkAssociatedPartyIfThereIsNoAssociatedPartyLinked(String associatedPartyName) {
        if (utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(linkAnotherAssociatedPartyButton);
            waits.waitForElementVisibility(associatedPartyNameField);
            associatedPartyNameField.clear();
            associatedPartyNameField.sendKeys(associatedPartyName);
            searchButton.click();
            waits.waitForElementToBeClickableAndClick(firstAssociatedPartyAvailableToSelect);
        }
    }

    public void getFirstAssociatedPartyName() {
        waits.waitForElementVisibility(firstAssociatedPartyName);
        scenarioDataContainer.putValue("associatedPartyName", firstAssociatedPartyName.getText());
    }

    public void updateCddRickFactor() {
        waits.waitForElementToBeClickableAndClick(cddRiskDropdown);
        if (utils.isElementPresent(cddRiskDropdownSelectedOptionLow)) {
            waits.waitForElementToBeClickableAndClick(cddRiskDropdownOptionMedium);
            scenarioDataContainer.putValue("cddRiskSelectedOption", cddRiskDropdownOptionMedium.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(cddRiskDropdownOptionLow);
            scenarioDataContainer.putValue("cddRiskSelectedOption", cddRiskDropdownOptionLow.getText());
        }
    }

    public void clickSaveCddRisk() {
        waits.waitForElementToBeClickableAndClick(saveCddRiskButton);
    }

    public boolean isRememberedCddRiskFactorIsPresent() {
        String path = "//select[contains(@id,'CDDRiskFactor')]/option[contains(@selected,'selected')][contains(text(),'"
                + scenarioDataContainer.getValue("cddRiskSelectedOption") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickEditPepButton() {
        waits.waitForElementToBeClickableAndClick(editPepButton);
    }

    public void updatePepFactor() {
        waits.waitForElementToBeClickableAndClick(pepDropdown);
        if (utils.isElementPresent(pepDropdownSelectedOptionNo)) {
            waits.waitForElementToBeClickableAndClick(pepDropdownOptionYes);
            scenarioDataContainer.putValue("pepSelectedOption", pepDropdownOptionYes.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(pepDropdownOptionNo);
            scenarioDataContainer.putValue("pepSelectedOption", pepDropdownOptionNo.getText());
        }
    }

    public void clickSavePep() {
        waits.waitForElementToBeClickableAndClick(savePepButton);
    }

    public boolean isRememberedPepFactorIsPresent() {
        String path = "//span[contains(@class,'AssocPartyPEP')][contains(text(),'"
                + scenarioDataContainer.getValue("pepSelectedOption") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void makeSureThatPEPFactorIsSetToYes() {
        waits.waitForElementToBeClickableAndClick(editPepButton);
        waits.waitForElementToBeClickableAndClick(pepDropdown);
        if (utils.isElementPresent(pepDropdownSelectedOptionNo)) {
            waits.waitForElementToBeClickableAndClick(pepDropdownOptionYes);
        }
        waits.waitForElementToBeClickableAndClick(savePepButton);
    }

    public void clickEditPepTypeButton() {
        waits.waitForElementToBeClickableAndClick(editPepTypeButton);
    }

    public void updatePepTypeFactor() {
        waits.waitForElementToBeClickableAndClick(pepTypeDropdown);
        if (utils.isElementPresent(pepTypeDropdownSelectedOptionUnknown)) {
            waits.waitForElementToBeClickableAndClick(pepDropdownOptionInternational);
            scenarioDataContainer.putValue("pepSelectedOption", pepDropdownOptionInternational.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(pepDropdownOptionUnknown);
            scenarioDataContainer.putValue("pepSelectedOption", pepDropdownOptionUnknown.getText());
        }
    }

    public boolean isRememberedPepTypeFactorPresent() {
        String path = "//span[contains(@class,'AssocPartyPEP_TYPE')][contains(text(),'"
                + scenarioDataContainer.getValue("pepSelectedOption") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickEditSanctionedButton() {
        waits.waitForElementToBeClickableAndClick(editSanctionedButton);
    }

    public void updateSanctionedFactor() {
        waits.waitForElementToBeClickableAndClick(sanctionedDropdown);
        if (utils.isElementPresent(sanctionedSelectedOptionNo)) {
            waits.waitForElementToBeClickableAndClick(sanctionedOptionYes);
            scenarioDataContainer.putValue("sanctionedOption", sanctionedOptionYes.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(sanctionedOptionNo);
            scenarioDataContainer.putValue("sanctionedOption", sanctionedOptionNo.getText());
        }
    }

    public void clickSaveSanction() {
        waits.waitForElementToBeClickableAndClick(saveSanctionButton);
    }

    public boolean isRememberedSanctionedFactorPresent() {
        String path = "//span[contains(@class,'Sanctioned')][contains(text(),'"
                + scenarioDataContainer.getValue("sanctionedOption") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickEditOnOtherWatchListButton() {
        waits.waitForElementToBeClickableAndClick(editOnOtherWatchListButton);
    }

    public void updateOnOtherWatchListFactor() {
        waits.waitForElementToBeClickableAndClick(onOtherWatchListDropdown);
        if (utils.isElementPresent(onOtherWatchListSelectedOptionNo)) {
            waits.waitForElementToBeClickableAndClick(onOtherWatchListOptionYes);
            scenarioDataContainer.putValue("onOtherWatchListOption", onOtherWatchListOptionYes.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(onOtherWatchListOptionNo);
            scenarioDataContainer.putValue("onOtherWatchListOption", onOtherWatchListOptionNo.getText());
        }
    }

    public void clickSaveOnOtherWatchList() {
        waits.waitForElementToBeClickableAndClick(saveOnOtherWatchListButton);
    }

    public boolean isRememberedOnOtherWatchListFactorPresent() {
        String path = "//span[contains(@class,'OnWatchList')][contains(text(),'"
                + scenarioDataContainer.getValue("onOtherWatchListOption") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickEditRcaButton() {
        waits.waitForElementToBeClickableAndClick(editRcaButton);
    }

    public void updateRcaFactor() {
        waits.waitForElementToBeClickableAndClick(rcaDropdown);
        if (utils.isElementPresent(rcaSelectedOptionNo)) {
            waits.waitForElementToBeClickableAndClick(rcaOptionYes);
            scenarioDataContainer.putValue("rcaOption", rcaOptionYes.getText());
        } else {
            waits.waitForElementToBeClickableAndClick(rcaOptionNo);
            scenarioDataContainer.putValue("rcaOption", rcaOptionNo.getText());
        }
    }

    public void clickSaveRca() {
        waits.waitForElementToBeClickableAndClick(saveRcaButton);
    }

    public boolean isRememberedRcaFactorPresent() {
        String path = "//span[contains(@class,'RCA')][contains(text(),'"
                + scenarioDataContainer.getValue("rcaOption") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void makeSureThereAreNoLinkedCases() {
        while (!utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(firstLinkedCaseName);
            waits.waitForElementToBeClickableAndClick(subjectsTabCase);
            waits.waitForElementToBeClickableAndClick(otherAssociatedPartyTabSubjectsCase);
            waits.waitForElementVisibility(otherAssociatePartySectionForCaseEntity);
            waits.waitForElementVisibility(searchAssociatedPartyByNameFilterCell);
            waits.waitForElementVisibility(firstEntitiesRow);
            searchAssociatedPartyByNameFilterCell.clear();
            searchAssociatedPartyByNameFilterCell.sendKeys(scenarioDataContainer.getValue("associatedPartyName"));
            waits.waitForElementVisibility(firstEntitiesRow);
            waits.waitForElementToBeClickableAndClick(unlinkFirstEntityButton);
            clickBackButton(2);
        }
    }

    private void clickBackButton(Integer counter) {
        for (int i = 0; i < counter; i++) {
            waits.waitForElementToBeClickableAndClick(backButton);
        }
    }

    public void makeSureThereAreNoLinkedAlerts() {
        searchAnyAlert("%A%");
        while (!utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(unlinkFirstEntityButton);
        }
    }

    private void searchAnyAlert(String id) {
        if (utils.isElementPresent(maximiseButton)) {
            waits.waitForElementToBeClickableAndClick(maximiseButton);
        }
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
        searchDataFrom.clear();
        searchDataFrom.sendKeys("01/05/2009");
        searchButton.click();
    }

    public void makeSureThereAreNoLinkedCustomers() {
        while (!utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementVisibility(customersSection);
            waits.waitForElementToBeClickableAndClick(unlinkFirstEntityButton);
        }
    }

    public void makeSureThereAreNoLinkedAssociatedParty() {
        waits.waitForElementVisibility(otherAssociatePartySection);
        while (!utils.isElementPresent(noRecordsFoundLabel)) {
            waits.waitForElementVisibility(firstEntitiesRow);
            waits.waitForElementToBeClickableAndClick(unlinkFirstEntityButton);
        }
    }

    public void deleteAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(deleteButton);
    }

    public void fillSearchAssociatedPartyNameFieldWithRememberedValue() {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.sendKeys(scenarioDataContainer.getValue("associatedPartyName"));
    }

    public void clickClear() {
        waits.waitForElementToBeClickableAndClick(clearButton);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void openSupplementaryAttributesSection() {
        if (utils.isElementPresent(supplementaryAttributesSectionPlusIcon)) {
            supplementaryAttributesSectionPlusIcon.click();
        }
    }

    public void searchRememberedAssociatedPartyNameUsingSubsearcher() {
        waits.waitForElementVisibility(associatedPartyNameFilterCell);
        associatedPartyNameFilterCell.clear();
        waits.waitForElementToBeClickableAndClick(associatedPartyNameFilterCell);
        associatedPartyNameFilterCell.clear();
        associatedPartyNameFilterCell.sendKeys(scenarioDataContainer.getValue("associatedPartyName"));
        refreshButton.click();
        waits.waitForElementVisibility(firstEntityRow);
    }

    public void navigateToThePageOfTheSearchResultsIfItIsPossible(String pageNumber) {
        String path = "//a[contains(@aria-controls,'interactiveListTable')][contains(text(),'" + pageNumber + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void searchForAllAlerts(String id) {
        searchAnyAlert(id);
    }

    public void searchForRememberedAlert() {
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

    public void selectTheFirstNotLockedAssociatedParty() {
        By firstAssociatedParty = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'ASSOCIATED_PARTY_NAME')]/a)[1]");
        By firstNotLockedAssociatedParty = By.xpath("(//tr[not(child::td/child::img)]/td[contains(concat(' ',"
                + "normalize-space(@class),' '),'ASSOCIATED_PARTY_NAME')]/a)[1]");

        waits.waitForElementToBeClickable(firstAssociatedParty);
        while (!utils.isElementPresent(firstNotLockedAssociatedParty)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickableAndClick(firstNotLockedAssociatedParty);
    }

    public boolean isNumberOfRecordsDecreasedByOne(String entity) {

        String customerPath = "//div[contains(@id,'AssociatedParty_AssociatedCustomers')]//tr"
                + "/td[contains(@class,' CUSTOMER_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("customerName") + "')]";
        String assoPartyPath = "//div[contains(@id,'AssociatedParties')]//tr"
                + "/td[contains(@class,'LINKED_ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("associatedPartyName") + "')]";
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
        String stringNumberOfRecords = scenarioDataContainer.getValue("numberOfRecords");
        Integer numberOfRecords = Integer.valueOf(stringNumberOfRecords);
        int counter = 0;
        counter = driver.findElements(By.xpath(path)).size();
        return (counter == numberOfRecords - 1);
    }

    public void countDisplayingRecords(String entity) {
        int counter = 0;
        String customerPath = "//div[contains(@id,'AssociatedParty_AssociatedCustomers')]//tr"
                + "/td[contains(@class,' CUSTOMER_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("customerName") + "')]";
        String assoPartyPath = "//div[contains(@id,'AssociatedParties')]//tr"
                + "/td[contains(@class,'LINKED_ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("associatedPartyName") + "')]";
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
        String stringCounter = String.valueOf(counter);
        scenarioDataContainer.putValue("numberOfRecords", stringCounter);
    }

}