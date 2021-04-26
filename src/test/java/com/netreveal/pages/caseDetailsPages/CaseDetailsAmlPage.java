package com.netreveal.pages.caseDetailsPages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CaseDetailsAmlPage extends CaseDetailsPage<CaseDetailsAmlPage> {

    @FindBy(xpath = "//div[contains(@id, 'outerSection')][contains(@id, 'CaseKeyAction')]")
    private WebElement keyActionsSection;

    @FindBy(xpath = "//span[contains(@id,'CaseSummary_Update')]")
    private WebElement updateCaseDetailsButton;

    @FindBy(xpath = "//span[contains(@id,'ChangeCaseType')]")
    private WebElement changeCaseTypeButton;

    @FindBy(xpath = "//a[contains(@id,'List_AddNote')]//img")
    private WebElement attachNewNoteButton;

    @FindBy(xpath = "//a[contains(@id,'Notif')]//img")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//a[contains(@id,'Email')]//img")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//a[contains(@id,'NewTask')]//img")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//a[contains(@id,'Alerts_LinkToCase')]//img")
    private WebElement linkAlertToCaseButton;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCase')]/span/img")
    private WebElement linkAlertToNewCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkAlertToCurrentCase')]//img")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkRelatedCaseToCurrentCase')]")
    private WebElement linkCaseToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkToExistingCase')]//img")
    private WebElement linkAlertToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'CreateMinorGroup')]//img")
    private WebElement createMinorGroupOnCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkExistingMG')]//img")
    private WebElement linkCaseToExistingMinorGroupButton;

    @FindBy(xpath = "//a[contains(@id,'Assign')]/span/img")
    private WebElement assignButton;

    @FindBy(xpath = "//a[contains(@id,'LinkCaseToCase')]//img")
    private WebElement linkAnotherCaseToCaseButton;

    @FindBy(xpath = "//a[contains(@id,'NewCase')]/span/img")
    private WebElement createCaseOnTransactionButton;

    @FindBy(xpath = "//a[contains(@id,'MatchTxnCase')]//img")
    private WebElement linkTransactionToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkToCase')]//img")
    private WebElement linkTransactionToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'NewAlert')]/span/img")
    private WebElement createAlertOnTransactionButton;

    @FindBy(xpath = "//a[contains(@id,'LinkTransactionToCase')]//img")
    private WebElement linkAnotherTransactionToCase;

    @FindBy(xpath = "//a[contains(@id,'LinkEventToNewCase')]/span/img")
    private WebElement createCaseOnEventButton;

    @FindBy(xpath = "//a[contains(@id,'LinkEventToCurrentCase')]//img")
    private WebElement linkEventToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkEventToExistingCase')]//img")
    private WebElement linkEventToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'EventCreateAlert')]/span/img")
    private WebElement createAlertOnEventButton;

    @FindBy(xpath = "//a[contains(@id,'LinkEventToCase')]//img")
    private WebElement linkAnotherEventToCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkCustomer')]")
    private WebElement linkCustomerButton;

    @FindBy(xpath = "//a[contains(@id,'LinkEmployee')]")
    private WebElement linkEmployeeButton;

    @FindBy(xpath = "//a[contains(@id,'AssocParty')][contains(@id,'dd')]//img")
    private WebElement addAssociatedPartyArrowButton;

    @FindBy(xpath = "//span[contains(@id,'CreatePersonal')]")
    private WebElement addPersonalAssociatedPartyButton;

    @FindBy(xpath = "//span[contains(@id,'CreateCorporate')]")
    private WebElement addCorporateAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'LinkExistingAssocParty')]")
    private WebElement linkAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'UpdateNarrative')]")
    private WebElement saveButtonUnderNarrativeTab;

    @FindBy(xpath = "//a[contains(@id,'AddNoteNav')]//img")
    private WebElement addNoteButtonInAssembleAndViewCaseInformationSection;

    @FindBy(xpath = "//a[contains(@id,'AddNotePopup')]//img")
    private WebElement addNoteButtonUnderNotesTab;

    @FindBy(xpath = "//span[contains(@id,'Note_Add')]")
    private WebElement saveButtonInAddNotePopupWindow;

    @FindBy(xpath = "//span[contains(@id,'NoteCancel')]")
    private WebElement cancelButtonInAddNotePopupWindow;

    @FindBy(xpath = "//a[contains(@id,'CreateAP')]")
    private WebElement submitButtonInNewAssociatedPartyPopupWindow;

    @FindBy(xpath = "//a[@id='cancel']")
    private WebElement cancelButtonInNewAssociatedPartyPopupWindow;

    public static CaseDetailsAmlPage initCaseDetailsAmlPage() {
        return new CaseDetailsAmlPage().get();
    }

    @Override
    public String getStatus() {
        waits.waitForElementVisibility(keyActionsSection);
        return keyActionsSection.getText().split(": ")[0];
    }

    public boolean isActionButtonPresent(String actionName) {
        switch (actionName) {
            case "Attach new Note to selected alert(s)": case "Add Note":
                return utils.isElementPresent(attachNewNoteButton);
            case "Send notification":
                return utils.isElementPresent(sendNotificationButton);
            case "Send Email":
                return utils.isElementPresent(sendEmailButton);
            case "Create new task and associate with selected alert(s)": case "Create New Task":
                return utils.isElementPresent(createNewTaskButton);
            case "Link an Alert to the Case":
                return utils.isElementPresent(linkAlertToCaseButton);
            case "Link alert(s) to a new case":
                return utils.isElementPresent(linkAlertToNewCaseButton);
            case "Link selected alert(s) to the current case":
                return utils.isElementPresent(linkAlertToCurrentCaseButton);
            case "Link alert(s) to an existing case":
                return utils.isElementPresent(linkAlertToExistingCaseButton);
            case "Assign":
                return utils.isElementPresent(assignButton);
            case "Create New Minor Group on selected Cases":
                return utils.isElementPresent(createMinorGroupOnCaseButton);
            case "Link to existing Minor Group":
                return utils.isElementPresent(linkCaseToExistingMinorGroupButton);
            case "Link another case to this case":
                return utils.isElementPresent(linkAnotherCaseToCaseButton);
            case "Create a new case on selected Transaction(s)":
                return utils.isElementPresent(createCaseOnTransactionButton);
            case "Link selected Transaction(s) to the current case":
                return utils.isElementPresent(linkTransactionToCurrentCaseButton);
            case "Link selected Transaction(s) to an existing case":
                return utils.isElementPresent(linkTransactionToExistingCaseButton);
            case "Create a new alert on selected Transaction(s)":
                return utils.isElementPresent(createAlertOnTransactionButton);
            case "Link another Transaction to the Case":
                return utils.isElementPresent(linkAnotherTransactionToCase);
            case "Create a new case on selected Event(s)":
                return utils.isElementPresent(createCaseOnEventButton);
            case "Link selected Event(s) to the current case":
                return utils.isElementPresent(linkEventToCurrentCaseButton);
            case "Link selected Event(s) to an existing case":
                return utils.isElementPresent(linkEventToExistingCaseButton);
            case "Create a new alert on selected Event(s)":
                return utils.isElementPresent(createAlertOnEventButton);
            case "Link another event to the Case":
                return utils.isElementPresent(linkAnotherEventToCaseButton);
            case "Update Case Details":
                return utils.isElementPresent(updateCaseDetailsButton);
            case "Change Case Type":
                return utils.isElementPresent(changeCaseTypeButton);
            case "Save [Add Note pop-up window]":
                return utils.isElementPresent(saveButtonInAddNotePopupWindow);
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isActionButtonActive(String actionName) {
        switch (actionName) {
            case "Link selected cases to current case":
                return !linkCaseToCurrentCaseButton.getAttribute("class").contains("disabled");
            case "Link Customer":
                return !linkCustomerButton.getAttribute("class").contains("disabled");
            case "Link Employee":
                return !linkEmployeeButton.getAttribute("class").contains("disabled");
            case "Link Associated Party":
                return !linkAssociatedPartyButton.getAttribute("class").contains("disabled");
            case "Save":
                return !saveButtonUnderNarrativeTab.getAttribute("class").contains("disabled");
            case "Submit":
                return !submitButtonInNewAssociatedPartyPopupWindow.getAttribute("class").contains("disabled");
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    /**
     * Actions with descriptions in [] are intended for use in StepDefs, not directly in FF scenarios
     */
    public void clickOnActionButton(String actionName) {
        switch (actionName) {
            case "Add Note [Assemble and View Case Information section]":
                waits.waitForElementToBeClickableAndClick(addNoteButtonInAssembleAndViewCaseInformationSection);
                break;
            case "Add Note [Notes tab]":
                waits.waitForElementToBeClickableAndClick(addNoteButtonUnderNotesTab);
                break;
            case "Cancel [Add Note pop-up window]":
                waits.waitForElementToBeClickableAndClick(cancelButtonInAddNotePopupWindow);
                break;
            case "Add Personal Associated Party":
                waits.waitForElementToBeClickableAndClick(addAssociatedPartyArrowButton);
                waits.waitForElementToBeClickableAndClick(addPersonalAssociatedPartyButton);
                break;
            case "Add Corporate Associated Party":
                waits.waitForElementToBeClickableAndClick(addAssociatedPartyArrowButton);
                waits.waitForElementToBeClickableAndClick(addCorporateAssociatedPartyButton);
                break;
            case "Cancel [New Associated Party pop-up window]":
                waits.waitForElementToBeClickableAndClick(cancelButtonInNewAssociatedPartyPopupWindow);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }
}