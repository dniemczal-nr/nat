package com.netreveal.pages.caseDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AmlCaseSubjectsPage extends CommonNetRevealPage<AmlCaseSubjectsPage> {

    @FindBy(xpath = "//a[contains(@id,'Party_AddNote')]//img")
    private WebElement attachNoteToAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'CreateCase')]/span/img")
    private WebElement createCaseOnAssociatedPartiesButton;

    @FindBy(xpath = "//a[contains(@id,'CurrentCase')]//img")
    private WebElement linkToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'ExistingCase')]//img")
    private WebElement linkToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'CreateAlert')]/span/img")
    private WebElement createAlertButton;

    @FindBy(xpath = "//a[contains(@id,'CurrentAlert')]//img")
    private WebElement linkToCurrentAlertButton;

    @FindBy(xpath = "//a[contains(@id,'Correspondance')]")
    private WebElement generateCorrespondenceButton;

    @FindBy(xpath = "//a[contains(@id,'NewParty')][contains(@id,'dd')]//img")
    private WebElement createAssociatedPartyArrowButton;

    @FindBy(xpath = "//span[contains(@id,'Personal')][contains(@id,'NewParty')]")
    private WebElement createPersonalAssociatedPartyButton;

    @FindBy(xpath = "//span[contains(@id,'Corporate')][contains(@id,'NewParty')]")
    private WebElement createCorporateAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'AssocParties_Navigate')]//img")
    private WebElement linkAnotherAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'LinkCustomer')]")
    private WebElement linkCustomerButton;

    @FindBy(xpath = "//a[contains(@id,'LinkEmployee')]")
    private WebElement linkEmployeeButton;

    @FindBy(xpath = "//a[contains(@id,'AssocParty')][contains(@id,'dd')]//img")
    private WebElement addAssociatedPartyArrowButton;

    @FindBy(xpath = "//span[contains(@id,'Personal')][contains(@id,'LinkAssocParty')]")
    private WebElement addPersonalAssociatedPartyButton;

    @FindBy(xpath = "//span[contains(@id,'Corporate')][contains(@id,'LinkAssocParty')]")
    private WebElement addCorporateAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'LinkExistingAssocParty')]")
    private WebElement linkAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'CreateAP')]")
    private WebElement submitButtonInNewAssociatedPartyPopupWindow;

    @FindBy(xpath = "//a[@id='cancel']")
    private WebElement cancelButtonInNewAssociatedPartyPopupWindow;

    @FindBy(xpath = "//img[contains(@id,'Unlink')]")
    private WebElement unlinkButton;

    public static AmlCaseSubjectsPage initAmlCaseSubjectsPage() {
        return new AmlCaseSubjectsPage().get();
    }

    public boolean isAnyActiveWorkflowActionButtonPresentInTab(String tabName) {
        switch (tabName) {
            case "Customers":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'Customers')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'Excel'))]"));
            case "Employees":
                return utils.isElementPresent(By.xpath("//div[contains(@id,'topButtons')][contains(@id,'Employees')]"
                        + "//a[not(contains(@class,'disabled'))][not(contains(@id,'Export'))]"));
            default:
                System.out.println("Invalid tab name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isActionButtonPresent(String actionName) {
        switch (actionName) {
            case "Attach new Note to selected Associated Parties":
                return utils.isElementPresent(attachNoteToAssociatedPartyButton);
            case "Create Case on selected Associated Parties":
                return utils.isElementPresent(createCaseOnAssociatedPartiesButton);
            case "Link selected Associated Parties to the Current Case":
                return utils.isElementPresent(linkToCurrentCaseButton);
            case "Link Associated Parties to an existing case":
                return utils.isElementPresent(linkToExistingCaseButton);
            case "Create Alert on selected Associated Parties":
                return utils.isElementPresent(createAlertButton);
            case "Link to Current Alert":
                return utils.isElementPresent(linkToCurrentAlertButton);
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isActionButtonActive(String actionName) {
        switch (actionName) {
            case "Generate Correspondence":
                return !generateCorrespondenceButton.getAttribute("class").contains("disabled");
            case "Link Customer":
                return !linkCustomerButton.getAttribute("class").contains("disabled");
            case "Link Employee":
                return !linkEmployeeButton.getAttribute("class").contains("disabled");
            case "Link Associated Party":
                return !linkAssociatedPartyButton.getAttribute("class").contains("disabled");
            case "Submit":
                return !submitButtonInNewAssociatedPartyPopupWindow.getAttribute("class").contains("disabled");
            case "Unlink":
                return !unlinkButton.getAttribute("class").contains("disabled");
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    /**
     * Available actions: Link another Associated Party, Create Personal Associated Party,
     * Create Corporate Associated Party, Add Personal Associated Party, Add Corporate Associated Party, Cancel
     */
    public void clickOnActionButton(String actionName) {
        switch (actionName) {
            case "Link another Associated Party":
                waits.waitForElementToBeClickableAndClick(linkAnotherAssociatedPartyButton);
                break;
            case "Create Personal Associated Party":
                waits.waitForElementToBeClickableAndClick(createAssociatedPartyArrowButton);
                waits.waitForElementToBeClickableAndClick(createPersonalAssociatedPartyButton);
                break;
            case "Create Corporate Associated Party":
                waits.waitForElementToBeClickableAndClick(createAssociatedPartyArrowButton);
                waits.waitForElementToBeClickableAndClick(createCorporateAssociatedPartyButton);
                break;
            case "Add Personal Associated Party":
                waits.waitForElementToBeClickableAndClick(addAssociatedPartyArrowButton);
                waits.waitForElementToBeClickableAndClick(addPersonalAssociatedPartyButton);
                break;
            case "Add Corporate Associated Party":
                waits.waitForElementToBeClickableAndClick(addAssociatedPartyArrowButton);
                waits.waitForElementToBeClickableAndClick(addCorporateAssociatedPartyButton);
                break;
            case "Cancel":
                waits.waitForElementToBeClickableAndClick(cancelButtonInNewAssociatedPartyPopupWindow);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public void clickOnFirstNameInSubjectsTable(String subjectsTable) {
        switch (subjectsTable) {
            case "Customers":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'CUSTOMER_NAME')]/a)[1]"));
                break;
            case "Employees":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'EMPLOYEE_NAME')]/a)[1]"));
                break;
            case "Other Associated Parties":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'PARTY_NAME')]/a)[1]"));
                break;
            default:
                System.out.println("Invalid subjects table");
                throw new IllegalArgumentException();
        }
    }
}