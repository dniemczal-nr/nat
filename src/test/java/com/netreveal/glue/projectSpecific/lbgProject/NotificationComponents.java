package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.fail;

import java.util.List;

import io.qameta.allure.Allure;
import org.openqa.selenium.WebElement;

import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class NotificationComponents {

    @When("^Delete notification and verify response message \"([^\\\"]*)\"$")
    public void deleteNotification(String successMessage) {
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Constants.notificationMessage = Element.getText(NotificationPage.tableCellNotificationText);
        Element.click(NotificationPage.tableCellNotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.buttonDeleteCurrent, "Click delete button");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
        Element.click(NotificationPage.buttonDeletedItems, "Go to deleted items");
    }

    @When("^Permanently delete notification and verify response message \"([^\\\"]*)\"$")
    public void permanentlyDeleteNotification(String successMessage) {
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Element.click(NotificationPage.buttonDeletedItems, "Go to deleted items");
        Constants.notificationMessage = Element.getText(NotificationPage.tableCellNotificationText);
        Element.click(NotificationPage.tableCellNotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.buttonDeletePerm, "delete Permanently");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
    }

    @When("^Undelete notification and verify response message \"([^\\\"]*)\"$")
    public void undeleteNotification(String successMessage) {
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Element.click(NotificationPage.buttonDeletedItems, "Go to deleted items");
        Constants.notificationMessage = Element.getText(NotificationPage.tableCellNotificationText);
        Element.click(NotificationPage.tableCellNotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.buttonUndeleteCurrent, "Undelete Current Notification");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
        Element.click(NotificationPage.buttonInbox, "Click on Inbox");
    }

    @Then("^Read notification$")
    public void readNotification() {
        List<WebElement> notificationTexts = Element.getListOfAllElements(NotificationPage.tableCellNotificationText);
        List<WebElement> notificationStatus = Element.getListOfAllElements(NotificationPage.tableCellStatus);
        for (int i = 0; i < notificationTexts.size(); i++)
        {
            String text = notificationTexts.get(i).getText();
            if (Constants.notificationMessage.equals(text))
            {
                Element.javaScriptClickWebElement(notificationTexts.get(i), "Notification text:" + text);
                notificationStatus = Element.getListOfAllElements(NotificationPage.tableCellStatus);
                String status = notificationStatus.get(i).getText();
                if (status.equals("Read"))
                {
                    Allure.step("Notification Marked as Read");
                } else {
                    fail("Notification not Marked as Read");
                }
                break;
            }
        }
    }

    @Then("^Mark notification as unread$")
    public void markNotificationAsUnread()
    {
        List<WebElement> notificationTexts = Element.getListOfAllElements(NotificationPage.tableCellNotificationText);
        List<WebElement> notificationStatus = Element.getListOfAllElements(NotificationPage.tableCellStatus);
        for (int i = 0; i < notificationTexts.size(); i++)
        {
            String text = notificationTexts.get(i).getText();
            if (Constants.notificationMessage.equals(text))
            {
                Element.javaScriptClickWebElement(notificationTexts.get(i), "Notification text:" + text);
                notificationStatus = Element.getListOfAllElements(NotificationPage.tableCellStatus);
                String status = notificationStatus.get(i).getText();
                if (status.equals("Read"))
                {
                    Allure.step("Notification Marked as Read");
                } else {
                    fail("Notification not Marked as Read");
                }
                Element.click(NotificationPage.buttonMarkAsUnread, "Mark As Unread");
                notificationStatus = Element.getListOfAllElements(NotificationPage.tableCellStatus);
                status = notificationStatus.get(i).getText();
                if (status.equals("Unread"))
                {
                    Allure.step("Notification Marked as Unread");
                } else {
                    fail("Notification not Marked as Unread");
                }
                break;
            }
        }
    }
}