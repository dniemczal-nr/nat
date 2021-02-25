package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionDetailsPage extends CommonNetRevealPage<TransactionDetailsPage> {

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'AddNote')]//img")
    private WebElement attachNewNoteButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'Notif')]//img")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'Email')]//img")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'NewTask')]//img")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//span[not(contains(@class,'disabled'))]/a[contains(@id,'CreateNewCase')]/span/img")
    private WebElement linkAlertToNewCaseButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'LinkAlertsToCurrentCase')]//img")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'LinkCurrCase')]//img")
    private WebElement linkCaseToCurrentCaseButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'LinkToExistingCase')]//img")
    private WebElement linkAlertToExistingCaseButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'CreateMinorGroup')]//img")
    private WebElement createMinorGroupOnCaseButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'LinkToMinorGroup')]//img")
    private WebElement linkCaseToExistingMinorGroupButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'Assign')]//img")
    private WebElement assignButton;

    @FindBy(xpath = "//span[not(contains(@class,'disabled'))]/a[contains(@id,'CreateNewAle')]/span/img")
    private WebElement createAlertOnTransactionButton;

    @FindBy(xpath = "//span[not(contains(@class,'disabled'))]/a[contains(@id,'CreateCase')]/span/img")
    private WebElement createCaseOnTransactionButton;

    public static TransactionDetailsPage initTransactionDetailsPage() {
        return new TransactionDetailsPage().get();
    }

    public void openTab(String tabName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//a[contains(@id,'tab')][text()='" + tabName + "']"));
    }

    public boolean isActionAvailable(String actionName) {
        boolean isAvailable;
        switch (actionName) {
            case "Attach new Note to selected alert(s)": case "Add Note":
                isAvailable = utils.isElementPresent(attachNewNoteButton);
                break;
            case "Send notification":
                isAvailable = utils.isElementPresent(sendNotificationButton);
                break;
            case "Send Email":
                isAvailable = utils.isElementPresent(sendEmailButton);
                break;
            case "Create new task and associate with selected alert(s)": case "Create new task":
                isAvailable = utils.isElementPresent(createNewTaskButton);
                break;
            case "Link alert(s) to a new case":
                isAvailable = utils.isElementPresent(linkAlertToNewCaseButton);
                break;
            case "Link selected Alert(s) to current Case":
                isAvailable = utils.isElementPresent(linkAlertToCurrentCaseButton);
                break;
            case "Link selected cases to current case":
                isAvailable = utils.isElementPresent(linkCaseToCurrentCaseButton);
                break;
            case "Link alert(s) to an existing case":
                isAvailable = utils.isElementPresent(linkAlertToExistingCaseButton);
                break;
            case "Create New Minor Group on selected Cases":
                isAvailable = utils.isElementPresent(createMinorGroupOnCaseButton);
                break;
            case "Link to existing Minor Group":
                isAvailable = utils.isElementPresent(linkCaseToExistingMinorGroupButton);
                break;
            case "Assign":
                isAvailable = utils.isElementPresent(assignButton);
                break;
            case "Create an Alert on Transaction":
                isAvailable = utils.isElementPresent(createAlertOnTransactionButton);
                break;
            case "Create a new Case on this transaction":
                isAvailable = utils.isElementPresent(createCaseOnTransactionButton);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
        return isAvailable;
    }
}