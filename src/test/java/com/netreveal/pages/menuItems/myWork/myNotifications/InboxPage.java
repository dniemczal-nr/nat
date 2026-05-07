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

    @FindBy(xpath = "//a[contains(@title, 'Go To Next Page')]")
    private WebElement goToNextPage;

    @FindBy(xpath = "//span[@class= 'pairLeft captionspan_EIM_HomePageSummary_NewNotifications']//following-sibling::span//a//b//span")
    private WebElement newNotificationText;

    @FindBy(xpath = "//a[@type='button' and @title='Delete']")
    private WebElement deleteButtonWithoutTrashIcon;

    public static InboxPage initInboxPage() {
        return new InboxPage().get();
    }

    public boolean isNotificationPresent() {
        String path = "//td[contains(@class,'FirstLineOfNotification')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        boolean isNextPagePresent = utils.isElementPresent(goToNextPage);
        while (isNextPagePresent) {
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            goToNextPage.click();
            try {
                Thread.sleep(3000);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }

            isNextPagePresent = utils.isElementPresent(goToNextPage);
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public void accessFirstAvailableNotification() {
        waits.waitForElementToBeClickableAndClick(firstAvailableNotification);
    }

    public void getFirstAvailableNotificationText() {
        scenarioDataContainer.putValue("firstNotificationText", firstAvailableNotification.getText());
    }

    public void clickDeleteButtonWithoutTrashIcon() {
        waits.waitForElementToBeClickableAndClick(deleteButtonWithoutTrashIcon);
    }

    public boolean isNotificationReadable() {
        String path = "//span[contains(@class,'EIM_Notification')][contains(text(),'"
                + scenarioDataContainer.getValue("firstNotificationText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickMarkNotificationAsUnreadButton() {
        waits.waitForElementToBeClickableAndClick(markNotificationAsUnreadButton);
    }

    public boolean isFirstNotificationCorrectStatusPresent(String status) {
        String path = "//tr[contains(@id,'NotificationsInboxrow0')]/td[contains(@class,'Status')]"
                + "/span[contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void newNotificationReceived() {
        waits.waitForElementToBeClickableAndClick(newNotificationText);
    }

    public void clickOnNewNotificationInbox() {
        waits.waitForElementToBeClickableAndClick(By.xpath("//a[contains(text(),'testNotification')]"));
        driver.findElement(By.xpath("//a[contains(text(),'testNotification')]")).click();
    }

    public String getNotificationText() {
        return driver.findElement(By.xpath(String.format("//tbody/tr/td/a[text()='%s']//parent::td//following-sibling::td[3]", "testNotification"))).getText();
    }
}