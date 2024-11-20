package com.netreveal.pages.menuItems.backOffice.subjects;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.*;

public class AssociatedPartiesPage extends CommonNetRevealPage<AssociatedPartiesPage> {

    @FindBy(xpath = "//input[contains(@name,'ASSOCIATED_PARTY_NAME')]")
    private WebElement associatedPartyNameField;

    @FindBy(xpath = "//input[contains(@id,'EIM_CreateAssociatedParty_CompanyName')]")
    private WebElement associatedPartyCompanyNameField;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')][not(preceding-sibling::td"
            + "[contains(@class,'ROW_LOCK')]/img)]/a)[1]")
    private WebElement firstAssociatedParty;

    @FindBy(xpath = "//span[contains(@class, 'right iconButtonDropdown')]")
    private WebElement createNewAssociatedPartyArrow;

    @FindBy(xpath = "//span[contains(@id,'CreateAssociatedParty')][contains(text(),'Personal')]")
    private WebElement personalOptionOfNewAssociatedParty;

    @FindBy(xpath = "//span[contains(@id,'CreateAssociatedParty')][contains(text(),'Corporate')]")
    private WebElement corporateOptionOfNewAssociatedParty;

    @FindBy(xpath = "//span[contains(text(),'New Associated Party')]")
    private WebElement newAssociatedPartyHeader;

    @FindBy(xpath = "//input[contains(@id,'AssociatedParty_LastName')]")
    private WebElement associatedPartyLastNameField;

    @FindBy(xpath = "//span[contains(@id,'Create')][contains(text(),'Save')]")
    private WebElement createAssoPartyButton;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable')][contains(text(),'Showing')]")
    private WebElement endOfResultTable;

    @FindBy(xpath = "//a[contains(@id,'SearchAssocPartyAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//input[contains(@name,'SOURCE_SYSTEM')]")
    private WebElement sourceSearchField;

    @FindBy(xpath = "//select[contains(@id,'PARTY_TYPE_CODE')]")
    private WebElement associatedPartyTypeField;

    @FindBy(xpath = "(//td[contains(@class,'check')][not(following-sibling::td/img[@alt='Row locked'])]/label)[1]")
    private WebElement firstCheckboxButton;

    @FindBy(xpath = "//span[contains(@id,'LinkCurrentAlert')]/img")
    private WebElement linkAssociatedPartyToCurrentAlertIcon;

    @FindBy(xpath = "//span[contains(@id,'AssociatedParty_CreateAlert')]/img")
    private WebElement linkAssociatedPartyToNewAlertIcon;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//a[contains(@id,'AssociatedParties_Create')]")
    private WebElement createPartyButton;

    @FindBy(xpath = "//input[contains(@name,'ALERT_SCORE')]")
    private WebElement scoreField;

    @FindBy(xpath = "//input[contains(@name,'DUE_DATE')]")
    private WebElement dueDate;

    @FindBy(xpath = "//span[contains(@id,'AssociatedParty_CreateCase')]/img")
    private WebElement linkAssociatedPartyToNewCaseIcon;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement createCaseNameField;

    @FindBy(xpath = "//span[contains(@id,'LinkCurrentCase')]/img")
    private WebElement linkAssociatedPartyToCurrentCaseIcon;

    @FindBy(xpath = "//span[contains(@id,'LinkExistingCase')]/img")
    private WebElement linkAssociatedPartyToExistingCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//select[contains(@name,'PARTY_CATEGORY_CODE')]")
    private WebElement categoryDropdown;

    @FindBy(xpath = "//ul[li/a[contains(@title, 'Personal') or contains(@title, 'Corporate')]]")
    private WebElement createAssociatedPartyDropdown;

    @FindBy(xpath = "//a[contains(@id, 'CreateAssociatedParty2_dd_icon')]")
    private WebElement createAssociationPartyList;

    @FindBy(xpath = "//a[contains(@id, 'AddPersonalEIM_AssociatedParty')]")
    private WebElement createPersonalAssociatedParty;

    @FindBy(xpath = "//a[contains(@id, 'AddCorporateEIM_AssociatedParty_CreateAssociatedParty')]")
    private WebElement createCorporateAssociatedParty;

    @FindBy(xpath = "//div[contains(@id, 'screenPopupContainer')]")
    private WebElement newAssociatedPartyPopUpWindow;

    @FindBy(xpath = "//input[contains(@id, 'Party_Title')]")
    private WebElement newPartyTitleInput;

    @FindBy(xpath = "//input[contains(@id, 'Party_FirstName')]")
    private WebElement newPersonalPartyFirstName;

    @FindBy(xpath = "//input[contains(@id, 'Party_MiddleName')]")
    private WebElement newPersonalPartyMiddleName;

    @FindBy(xpath = "//input[contains(@id, 'Party_LastName')]")
    private WebElement newPersonalPartyLastName;

    @FindBy(xpath = "//input[contains(@id, 'Party_Profession')]")
    private WebElement newPersonalPartyOccupation;

    @FindBy(xpath = "//input[contains(@id, 'Party_CompanyName')]")
    private WebElement corporateNameInput;

    public static AssociatedPartiesPage initAssociatedPartiesPage() {
        return new AssociatedPartiesPage().get();
    }

    public void fillSearchAssociatedPartyNameField(String name) {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.sendKeys(name);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectTheFirstAvailableAssociatedParty() {
        driver.navigate().refresh();
        waits.waitForElementVisibility(firstAssociatedParty);
        firstAssociatedParty.click();
    }

    public void clickCreateNewAssociatedPartyArrow() {
        utils.hoverActionForElement(createNewAssociatedPartyArrow, createAssociatedPartyDropdown);
    }

    public void choosePersonalOptionOfNewAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(personalOptionOfNewAssociatedParty);
    }

    public void chooseCorporateOptionOfNewAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(corporateOptionOfNewAssociatedParty);
    }

    public void fillRequiredField() {
        waits.waitForElementVisibility(newAssociatedPartyHeader);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        associatedPartyLastNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void fillRequiredFieldForCorporateAssociatedParty() {
        waits.waitForElementVisibility(newAssociatedPartyHeader);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test Corp");
        associatedPartyCompanyNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickCreateAssociatedPartyButton() {
        waits.waitForElementToBeClickableAndClick(createAssoPartyButton);
    }

    public void fillSearchAssociatedPartyNameFieldWithSpecificName() {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.click();
        associatedPartyNameField.sendKeys(scenarioDataContainer.getValue("sampleText"));
    }

    public boolean isAssociatedPartyContainsDataEnteredDuringCreating() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]"
                + "/a[contains(text(),'" + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(endOfResultTable);
        return utils.isElementPresent(By.xpath(path));
    }

    public void openSupplementaryAttributesSection() {
        if (!associatedPartyTypeField.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    public void fillSourceAssociatedPartyField(String source) {
        waits.waitForElementVisibility(sourceSearchField);
        sourceSearchField.clear();
        sourceSearchField.sendKeys(source);
    }

    public void getFirstAssociatedPartyName() {
        waits.waitForElementVisibility(firstAssociatedParty);
        scenarioDataContainer.putValue("associatedPartyName", firstAssociatedParty.getText());
    }

    public void chooseFirstAssociatedPartyCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
    }

    public void clickLinkAssociatedPartyToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyToCurrentAlertIcon);
    }

    public void clickLinkAssociatedPartyToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyToNewAlertIcon);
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

    public void clickLinkAssociatedPartyToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyToNewCaseIcon);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(createCaseNameField);
        createCaseNameField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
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

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkAssociatedPartyToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyToCurrentCaseIcon);
    }

    public void clickLinkAssociatedPartyToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAssociatedPartyToExistingCaseIcon);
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

    public void selectCategory(String category) {
        String path = "//select[contains(@name,'PARTY_CATEGORY_CODE')]/option[contains(text(),'" + category + "')]";
        waits.waitForElementToBeClickableAndClick(categoryDropdown);
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isRememberedAssociatedPartyPresent() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("associatedPartyName") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void createAssociationParty(String type) {
        Actions action = new Actions(driver);
        action.moveToElement(createAssociationPartyList).perform();
        switch (type) {
            case "Personal":
                createPersonalAssociatedParty.click();
                break;
            case "Corporate":
                createCorporateAssociatedParty.click();
                break;
            default:
                break;
        }
    }

    public void fillTheAssociatedPartyPopUp(String type) {
        waits.waitForElementVisibility(newAssociatedPartyPopUpWindow);
        switch (type) {
            case ("Personal"):
                fillTheAssociatedPartyTitle();
                fillTheAssociatedPersonNameLastname();
                selectPersonAssociationPartyNationality();
                createPartyButton.click();
                break;
            case ("Corporate"):
                fillTheCorporateAssociationPartyPopUp();
                createPartyButton.click();
                break;
            default:
                break;
        }
    }

    public void fillTheAssociatedPartyTitle() {
        newPartyTitleInput.click();
        newPartyTitleInput.clear();
        newPartyTitleInput.sendKeys("Auto Test Party Title");
    }

    public void fillTheAssociatedPersonNameLastname() {
        newPersonalPartyFirstName.clear();
        newPersonalPartyFirstName.sendKeys("Auto Person First Name");
        newPersonalPartyLastName.clear();
        newPersonalPartyLastName.sendKeys("Auto Person Last Name");
    }

    public void fillTheCorporateAssociationPartyPopUp() {
        corporateNameInput.click();
        corporateNameInput.clear();
        corporateNameInput.sendKeys("Auto Test Corp");
    }

    public void selectPersonAssociationPartyNationality() {
        Select nationalityDropDown = new Select((driver.findElement(By.name("NATIONALITY"))));
        nationalityDropDown.selectByVisibleText("Afghanistan");
    }
}