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
    public void DeleteNotification(String SuccessMessage){
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Constants.notificationMessage =Element.getText(NotificationPage.table_cell_NotificationText);
        Element.click(NotificationPage.table_cell_NotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.button_DeleteCurrent, "Click delete button");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", SuccessMessage);
        Element.click(NotificationPage.button_DeletedItems, "Go to deleted items");
        //need to verify notification appears in deleted items.
        }

    @When("^PermanetlyDeleteNotification \"([^\\\"]*)\"$")
    public void PermanetlyDeleteNotification(String SuccessMessage){
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Element.click(NotificationPage.button_DeletedItems, "Go to deleted items");
        Constants.notificationMessage =Element.getText(NotificationPage.table_cell_NotificationText);
        Element.click(NotificationPage.table_cell_NotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.button_DeletePerm, "delete Permentely");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", SuccessMessage);

    }


    @When("^UnDeleteNotification \"([^\\\"]*)\"$")
    public void UnDeleteNotification(String SuccessMessage){
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        Element.click(NotificationPage.button_DeletedItems, "Go to deleted items");
        Constants.notificationMessage =Element.getText(NotificationPage.table_cell_NotificationText);
        Element.click(NotificationPage.table_cell_NotificationText, "Notification " + Constants.notificationMessage);
        Element.click(NotificationPage.button_UnDeleteCurrent, "Undelete Current Notification");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", SuccessMessage);
        Element.click(NotificationPage.button_Inbox, "Click on Inbox");
        //need to verify undeleted notification appears in inbox.
 }

    @Then("^ReadNotification$")
    public void ReadNotification()
    {
        List<WebElement> notifilation_texts=Element.GetListOfAllElements(NotificationPage.table_cell_NotificationText);
        List<WebElement> notifilation_Status=Element.GetListOfAllElements(NotificationPage.table_cell_Status);

        for(int i=0;i<notifilation_texts.size();i++)
        {
            String text=notifilation_texts.get(i).getText();

            if(Constants.notificationMessage.equals(text))
            {
                Element.javaScriptClickWebElement(notifilation_texts.get(i), "Notification text:"+text);
                notifilation_Status=Element.GetListOfAllElements(NotificationPage.table_cell_Status);
                String status=notifilation_Status.get(i).getText();
                if(status.equals("Read"))
                {

                    Allure.step("Notification Marked as Read");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification Marked as Read", Status.PASS);
                }
                else
                {
                    fail("Notification not Marked as Read");

                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification not Marked as Read", Status.FAIL);
                }
                break;
            }
        }
    }

    @Then("^MarkNotificationAsUnRead$")
    public void MarkNotificationAsUnRead()
    {
        List<WebElement> notifilation_texts=Element.GetListOfAllElements(NotificationPage.table_cell_NotificationText);
        List<WebElement> notifilation_Status=Element.GetListOfAllElements(NotificationPage.table_cell_Status);

        for(int i=0;i<notifilation_texts.size();i++)
        {
            String text=notifilation_texts.get(i).getText();

            if(Constants.notificationMessage.equals(text))
            {
                Element.javaScriptClickWebElement(notifilation_texts.get(i), "Notification text:"+text);
                notifilation_Status=Element.GetListOfAllElements(NotificationPage.table_cell_Status);
                String status=notifilation_Status.get(i).getText();
                if(status.equals("Read"))
                {
                    Allure.step("Notification Marked as Read");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification Marked as Read", Status.PASS);
                }
                else
                {

                    fail("Notification not Marked as Read");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification not Marked as Read", Status.FAIL);
                }
                Element.click(NotificationPage.button_MarkAsUnreasd, "Mark As Unread");
                notifilation_Status=Element.GetListOfAllElements(NotificationPage.table_cell_Status);
                 status=notifilation_Status.get(i).getText();
                if(status.equals("Unread"))
                {

                    Allure.step("Notification Marked as Unread");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification Marked as Unread", Status.PASS);
                }
                else
                {

                    fail("Notification not Marked as Unread");
                    //CRAFT_Report.LogInfo("Verify the Notification status", "Notification not Marked as Unread", Status.FAIL);
                }
                break;
            }
        }
    }

}
