package com.netreveal.pages.menuItems.myWork.myNotifications;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class InboxPage extends CommonNetRevealPage<InboxPage> {

    @FindBy(xpath = "(//td[contains(@class,'FirstLineOfNotification')]/a)[1]")
    private WebElement firstAvailableNotification;

    @FindBy(xpath = "//a[contains(@id,'MarkUnreadCurrentNotification')]")
    private WebElement markNotificationAsUnreadButton;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//span[contains(@id,'SendNewNotification')]")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement nameField;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'UserResults_userName')]/a)[1]")
    private WebElement firstMatchingUser;

    @FindBy(xpath = "//textarea[contains(@id,'Notification')]")
    private WebElement notificationMessageField;

    @FindBy(xpath = "//span[contains(@id,'Send')]")
    private WebElement sendButton;

    public static InboxPage initInboxPage() {
        return new InboxPage().get();
    }

    public boolean isNotificationPresent() {
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'FirstLineOfNotification')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText" + currentThread.getId()) + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void accessFirstAvailableNotification() {
        waits.waitForElementToBeClickableAndClick(firstAvailableNotification);
    }

    public void getFirstAvailableNotificationText() {
        Thread currentThread = Thread.currentThread();
        scenarioDataContainer.putValue("firstNotificationText"
                + currentThread.getId(), firstAvailableNotification.getText());
    }

    public boolean isNotificationReadable() {
        Thread currentThread = Thread.currentThread();
        String path = "//span[contains(@class,'EIM_Notification')][contains(text(),'"
                + scenarioDataContainer.getValue("firstNotificationText" + currentThread.getId()) + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMarkNotificationAsUnreadButton() {
        waits.waitForElementToBeClickableAndClick(markNotificationAsUnreadButton);
    }

    public boolean isFirstNotificationCorrectStatusPresent(String status) {
        String path = "//tr[contains(@id,'NotificationsInboxrow0')]/td[contains(@class,'Status')]"
                + "[contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void makeSureThatThereIsAtLeastOneNotification(String user) {
        if (utils.isElementPresent(noRowsFoundLabel)) {
            waits.waitForElementToBeClickableAndClick(sendNotificationButton);
            selectUserToWhomNotificationWillBeSent(user);
            fillNotificationMessage();
            sendButton.click();
        }
    }

    private void selectUserToWhomNotificationWillBeSent(String user) {
        switch (user) {
            case "admin":
                user = "admin lastname";
                break;
            case "relationship_manager":
                user = "ISP Relationship Manager";
                break;
            case "aml_governance":
                user = "Governance Audit";
                break;
            case "aml_governance2":
                user = "Governance2";
                break;
            case "group_delegate":
                user = "delegate2";
                break;
            default:
                break;
        }
        waits.waitForElementVisibility(nameField);
        nameField.sendKeys("%" + user + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstMatchingUser);
    }

    private void fillNotificationMessage() {
        waits.waitForElementVisibility(notificationMessageField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        notificationMessageField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }
}