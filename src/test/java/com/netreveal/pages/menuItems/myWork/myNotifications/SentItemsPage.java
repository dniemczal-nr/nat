package com.netreveal.pages.menuItems.myWork.myNotifications;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SentItemsPage extends CommonNetRevealPage<SentItemsPage> {

    @FindBy(xpath = "//span[contains(@id,'SendNewNotification')]/img")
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

    public static SentItemsPage initSentItemsPage() {
        return new SentItemsPage().get();
    }

    public void sendNotificationButton() {
        waits.waitForElementToBeClickableAndClick(sendNotificationButton);
    }

    public void selectUserToWhomNotificationWillBeSent(String user) {
        switch (user) {
            case "admin":
                user = "admin";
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

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void fillNotificationMessage() {
        waits.waitForElementVisibility(notificationMessageField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        notificationMessageField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickSend() {
        waits.waitForElementToBeClickableAndClick(sendButton);
    }

    public boolean isNotificationPresent() {
        String path = "//td[contains(@class,'FirstLineOfNotification')]//span[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isDesribedNotificationPresent(String notificationText) {
        String path = "//td[contains(@class,'FirstLineOfNotification')]//span[contains(text(),'" + notificationText + "')]";
        return utils.isElementPresent(By.xpath(path));
    }
}