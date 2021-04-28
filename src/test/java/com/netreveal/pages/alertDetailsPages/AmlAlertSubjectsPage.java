package com.netreveal.pages.alertDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AmlAlertSubjectsPage extends CommonNetRevealPage<AmlAlertSubjectsPage> {

    @FindBy(xpath = "//a[contains(@id,'AddNote')]//img")
    private WebElement attachNewNoteButton;

    @FindBy(xpath = "//a[contains(@id,'NewCase')]/span/img")
    private WebElement createCaseButton;

    @FindBy(xpath = "//a[contains(@id,'CreateCase')]/span/img")
    private WebElement createCaseOnAssociatedPartiesButton;

    @FindBy(xpath = "//a[contains(@id,'CurrentCase')]//img")
    private WebElement linkToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'ExistingCase')]//img")
    private WebElement linkToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'AddAlert')]/span/img")
    private WebElement createAlertOnCustomerButton;

    @FindBy(xpath = "//a[contains(@id,'CreateAlert')]/span/img")
    private WebElement createAlertButton;

    @FindBy(xpath = "//a[contains(@id,'CurrentAlert')]//img")
    private WebElement linkToCurrentAlertButton;

    @FindBy(xpath = "//a[contains(@id,'Subjects_LinkCustomer')]//img")
    private WebElement linkCustomerToAlertButton;

    @FindBy(xpath = "//a[contains(@id,'LinkEmployeeToAlert')]//img")
    private WebElement linkEmployeeToAlertButton;

    @FindBy(xpath = "//a[contains(@id,'NewParty')]/span/img")
    private WebElement createAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'AssocParties_Navigate')]//img")
    private WebElement linkAnotherAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'LinkCustomer')]")
    private WebElement linkCustomerButton;

    @FindBy(xpath = "//a[contains(@id,'AlertLinkEmployee')]")
    private WebElement linkEmployeeButton;

    @FindBy(xpath = "//a[contains(@id,'AssocParty')][contains(@id,'dd')]//img")
    private WebElement addAssociatedPartyArrowButton;

    @FindBy(xpath = "//span[contains(@id,'SubjectTree_AddPersonal')]")
    private WebElement addPersonalAssociatedPartyButton;

    @FindBy(xpath = "//span[contains(@id,'SubjectTree_AddCorporate')]")
    private WebElement addCorporateAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'LinkExistingAssocParty')]")
    private WebElement linkAssociatedPartyButton;

    @FindBy(xpath = "//a[contains(@id,'CreateAP')]")
    private WebElement submitButtonInNewAssociatedPartyPopupWindow;

    @FindBy(xpath = "//a[@id='cancel']")
    private WebElement cancelButtonInNewAssociatedPartyPopupWindow;

    @FindBy(xpath = "//img[contains(@id,'Unlink')]")
    private WebElement unlinkButton;

    public static AmlAlertSubjectsPage initAmlAlertSubjectsPage() {
        return new AmlAlertSubjectsPage().get();
    }

    public boolean isActionButtonPresent(String actionName) {
        switch (actionName) {
            case "Attach new Note to selected customer(s)":
            case "Attach new Note to selected employee(s)":
            case "Attach new Note to selected Associated Parties":
                return utils.isElementPresent(attachNewNoteButton);
            case "Create case on selected customer(s)":
            case "Create case on selected employee(s)":
                return utils.isElementPresent(createCaseButton);
            case "Create Case on selected Associated Parties":
                return utils.isElementPresent(createCaseOnAssociatedPartiesButton);
            case "Link selected customer(s) to the current case":
            case "Link selected employee(s) to the current case":
            case "Link selected Associated Parties to the Current Case":
                return utils.isElementPresent(linkToCurrentCaseButton);
            case "Link customer(s) to an existing case":
            case "Link employee(s) to an existing case":
            case "Link Associated Parties to an existing case":
                return utils.isElementPresent(linkToExistingCaseButton);
            case "Create Alert on selected customer(s)":
                return utils.isElementPresent(createAlertOnCustomerButton);
            case "Create alert on selected employee(s)":
            case "Create Alert on selected Associated Parties":
                return utils.isElementPresent(createAlertButton);
            case "Link to Current Alert":
                return utils.isElementPresent(linkToCurrentAlertButton);
            case "Link Customer To Alert":
                return utils.isElementPresent(linkCustomerToAlertButton);
            case "Link Employee":
                return utils.isElementPresent(linkEmployeeToAlertButton);
            case "Create Associated Party":
                return utils.isElementPresent(createAssociatedPartyButton);
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isActionButtonActive(String actionName) {
        switch (actionName) {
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

    public void clickOnActionButton(String actionName) {
        switch (actionName) {
            case "Link another Associated Party":
                waits.waitForElementToBeClickableAndClick(linkAnotherAssociatedPartyButton);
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