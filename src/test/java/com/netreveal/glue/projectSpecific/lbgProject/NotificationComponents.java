package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.fail;

import java.util.List;

//import cucumber.api.java.en.And;
import io.qameta.allure.Allure;
import org.openqa.selenium.WebElement;

//import com.cucumber.listener.Reporter;
//import com.netreveal.pageobjects.AllAlertsPage;
//import com.netreveal.pageobjects.NotificationPage;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;

import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

//import SupportLibraries.CRAFT_DB;
//import SupportLibraries.CRAFT_Report;
//import SupportLibraries.CRAFT_Report.Status;

public class NotificationComponents {

    @When("^DeleteNotification \"([^\\\"]*)\"$")
    public void deleteNotification(String SuccessMessage) {
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Constants.notificationMessage = Element.getText(NotificationPage.table_cell_NotificationText);
        Element.click(NotificationPage.table_cell_NotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.button_DeleteCurrent, "Click delete button");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", SuccessMessage);
        Element.click(NotificationPage.button_DeletedItems, "Go to deleted items");
        //need to verify notification appears in deleted items.
    }

    @When("^PermanetlyDeleteNotification \"([^\\\"]*)\"$")
    public void permanetlyDeleteNotification(String SuccessMessage) {
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Element.click(NotificationPage.button_DeletedItems, "Go to deleted items");
        Constants.notificationMessage = Element.getText(NotificationPage.table_cell_NotificationText);
        Element.click(NotificationPage.table_cell_NotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.button_DeletePerm, "delete Permentely");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", SuccessMessage);

    }


    @When("^UnDeleteNotification \"([^\\\"]*)\"$")
    public void unDeleteNotification(String SuccessMessage) {
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Element.click(NotificationPage.button_DeletedItems, "Go to deleted items");
        Constants.notificationMessage = Element.getText(NotificationPage.table_cell_NotificationText);
        Element.click(NotificationPage.table_cell_NotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.button_UnDeleteCurrent, "Undelete Current Notification");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", SuccessMessage);
        Element.click(NotificationPage.button_Inbox, "Click on Inbox");
        //need to verify undeleted notification appears in inbox.
    }

    @Then("^ReadNotification$")
    public void readNotification() {
        List<WebElement> notifilationTexts = Element.getListOfAllElements(NotificationPage.table_cell_NotificationText);
        List<WebElement> notifilationStatus = Element.getListOfAllElements(NotificationPage.table_cell_Status);

        for (int i = 0; i < notifilationTexts.size(); i++) {
            String text = notifilationTexts.get(i).getText();

            if (Constants.notificationMessage.equals(text)) {
                Element.javaScriptClickWebElement(notifilationTexts.get(i), "Notification text:" + text);
                notifilationStatus = Element.getListOfAllElements(NotificationPage.table_cell_Status);
                String status = notifilationStatus.get(i).getText();
                if (status.equals("Read")) {

                    Allure.step("Notification Marked as Read");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification Marked as Read", Status.PASS);
                } else {
                    fail("Notification not Marked as Read");

                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification not Marked as Read", Status.FAIL);
                }
                break;
            }
        }
    }

    @Then("^MarkNotificationAsUnRead$")
    public void markNotificationAsUnRead() {
        List<WebElement> notifilationTexts = Element.getListOfAllElements(NotificationPage.table_cell_NotificationText);
        List<WebElement> notifilationStatus = Element.getListOfAllElements(NotificationPage.table_cell_Status);

        for (int i = 0; i < notifilationTexts.size(); i++) {
            String text = notifilationTexts.get(i).getText();

            if (Constants.notificationMessage.equals(text)) {
                Element.javaScriptClickWebElement(notifilationTexts.get(i), "Notification text:" + text);
                notifilationStatus = Element.getListOfAllElements(NotificationPage.table_cell_Status);
                String status = notifilationStatus.get(i).getText();
                if (status.equals("Read")) {
                    Allure.step("Notification Marked as Read");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification Marked as Read", Status.PASS);
                } else {

                    fail("Notification not Marked as Read");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification not Marked as Read", Status.FAIL);
                }
                Element.click(NotificationPage.button_MarkAsUnreasd, "Mark As Unread");
                notifilationStatus = Element.getListOfAllElements(NotificationPage.table_cell_Status);
                status = notifilationStatus.get(i).getText();
                if (status.equals("Unread")) {

                    Allure.step("Notification Marked as Unread");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification Marked as Unread", Status.PASS);
                } else {

                    fail("Notification not Marked as Unread");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification not Marked as Unread", Status.FAIL);
                }
                break;
            }
        }
    }

}
