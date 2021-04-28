package com.netreveal.pages.alertDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AmlAlertEntitiesPage extends CommonNetRevealPage<AmlAlertEntitiesPage> {

    @FindBy(xpath = "//a[contains(@id,'AddNote')]//img")
    private WebElement addNoteButton;

    @FindBy(xpath = "//a[contains(@id,'Notif')]//img")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//a[contains(@id,'Email')]//img")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//a[contains(@id,'NewTask')]//img")
    private WebElement newTaskButton;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCase')]/span/img")
    private WebElement linkAlertToNewCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkRelatedAlertToCurrentCase')]//img")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkToExistingCase')]//img")
    private WebElement linkAlertToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'Assign')]/span/img")
    private WebElement assignButton;

    @FindBy(xpath = "//a[contains(@id,'AddToMinorGroup')]//img")
    private WebElement linkToNewMinorGroupButton;

    @FindBy(xpath = "//a[contains(@id,'LinkCasesToCurrentCase')]//img")
    private WebElement linkCaseToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'LinkToMinorGroup')]//img")
    private WebElement linkToExistingMinorGroupButton;

    @FindBy(xpath = "//a[contains(@id,'CreateCase')]/span/img")
    private WebElement createCaseOnAccountButton;

    @FindBy(xpath = "//a[contains(@id,'NewCase')]/span/img")
    private WebElement createCaseButton;

    @FindBy(xpath = "//a[contains(@id,'CurrentCase')]//img")
    private WebElement linkToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id,'ExistingCase')]//img")
    private WebElement linkToExistingCaseButton;

    @FindBy(xpath = "//a[contains(@id,'CreateAlert')]/span/img")
    private WebElement createAlertOnAccountButton;

    @FindBy(xpath = "//a[contains(@id,'CreateNewAlert')]/span/img")
    private WebElement createAlertOnCardButton;

    @FindBy(xpath = "//a[contains(@id,'NewAlert')]/span/img")
    private WebElement createAlertOnTransactionButton;

    @FindBy(xpath = "//a[contains(@id,'EventCreateAlert')]/span/img")
    private WebElement createAlertOnEventButton;

    @FindBy(xpath = "//a[contains(@id,'ToAlert')]")
    private WebElement linkToAlertButton;

    @FindBy(xpath = "//span[contains(@id,'AddNote_Save')]")
    private WebElement saveButtonInAddNotePopupWindow;

    @FindBy(xpath = "//span[contains(@id,'AddNote_Cancel')]")
    private WebElement cancelButtonInAddNotePopupWindow;

    @FindBy(xpath = "//img[contains(@id,'Unlink')]")
    private WebElement unlinkButton;

    public static AmlAlertEntitiesPage initAmlAlertEntitiesPage() {
        return new AmlAlertEntitiesPage().get();
    }

    public boolean isActionButtonPresent(String actionName) {
        switch (actionName) {
            case "Add Note":
                return utils.isElementPresent(addNoteButton);
            case "Send notification":
                return utils.isElementPresent(sendNotificationButton);
            case "Send Email":
                return utils.isElementPresent(sendEmailButton);
            case "Create new task and associate with selected alert(s)":
            case "Create New Task":
                return utils.isElementPresent(newTaskButton);
            case "Link alert(s) to a new case":
                return utils.isElementPresent(linkAlertToNewCaseButton);
            case "Link selected alert(s) to the current case":
                return utils.isElementPresent(linkAlertToCurrentCaseButton);
            case "Link alert(s) to an existing case":
                return utils.isElementPresent(linkAlertToExistingCaseButton);
            case "Assign":
                return utils.isElementPresent(assignButton);
            case "Link to a New Minor Group":
                return utils.isElementPresent(linkToNewMinorGroupButton);
            case "Link selected cases to current case":
                return utils.isElementPresent(linkCaseToCurrentCaseButton);
            case "Link to an Existing Minor Group":
                return utils.isElementPresent(linkToExistingMinorGroupButton);
            case "Create case on selected account(s)":
                return utils.isElementPresent(createCaseOnAccountButton);
            case "Create a new case on selected card(s)":
            case "Create a new case on selected Transaction(s)":
            case "Create a new case on selected Event(s)":
                return utils.isElementPresent(createCaseButton);
            case "Link selected account(s) to the current case":
            case "Link selected card(s) to the current case":
            case "Link selected Transaction(s) to the current case":
            case "Link selected Event(s) to the current case":
                return utils.isElementPresent(linkToCurrentCaseButton);
            case "Link selected account(s) to an existing case":
            case "Link selected card(s) to an existing case":
            case "Link selected Transaction(s) to an existing case":
            case "Link selected Event(s) to an existing case":
                return utils.isElementPresent(linkToExistingCaseButton);
            case "Create new alert on selected account(s)":
                return utils.isElementPresent(createAlertOnAccountButton);
            case "Create a new alert on selected card(s)":
                return utils.isElementPresent(createAlertOnCardButton);
            case "Create a new alert on selected Transaction(s)":
                return utils.isElementPresent(createAlertOnTransactionButton);
            case "Create a new alert on selected Event(s)":
                return utils.isElementPresent(createAlertOnEventButton);
            case "Link an account to the Alert":
            case "Link a card to the Alert":
            case "Link another transaction to the Alert":
                return utils.isElementPresent(linkToAlertButton);
            case "Save":
                return utils.isElementPresent(saveButtonInAddNotePopupWindow);
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isActionButtonActive(String actionName) {
        switch (actionName) {
            case "Unlink":
                return !unlinkButton.getAttribute("class").contains("disabled");
            case "Link another event to the Alert":
                return !linkToAlertButton.getAttribute("class").contains("disabled");
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public void clickOnActionButton(String actionName) {
        switch (actionName) {
            case "Add Note":
                waits.waitForElementToBeClickableAndClick(addNoteButton);
                break;
            case "Cancel":
                waits.waitForElementToBeClickableAndClick(cancelButtonInAddNotePopupWindow);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public void selectFirstAlertInRelatedAlertsTable() {
        waits.waitForElementToBeClickableAndClick(By.xpath("(//td/input[@type='checkbox'])[1]"));
    }

    public void clickOnFirstValueInResultsTable(String value) {
        switch (value) {
            case "Alert Identifier":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"));
                break;
            case "Case Name":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'CASE_NAME')]/a)[1]"));
                break;
            case "Account ID":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'REF_ID')]/a)[1]"));
                break;
            case "Transaction ID":
                waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'TXN_NUM')]/a)[1]"));
                break;
            default:
                System.out.println("Invalid value");
                throw new IllegalArgumentException();
        }
    }
}