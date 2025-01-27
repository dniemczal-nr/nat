package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public  class NotificationPage extends CommonNetRevealPage<HomePage> {
        // text area
        @FindBy(name = "NOTIFICATION")
        public static WebElement textarea_Notification_Message;

        // button
        @FindBy(xpath = "//span[text()='Send']")
        public static WebElement button_Send;

        @FindBy(xpath = "//span[contains(@id,'DeleteCurrentNotification')]")
        public static WebElement button_DeleteCurrent;

        @FindBy(xpath = "//span[contains(@id,'DeletedNotifications')]")
        public static WebElement button_DeletedItems;

        @FindBy(xpath = "//span[contains(@id,'UndeleteCurrentNotification')]")
        public static WebElement button_UnDeleteCurrent;

        @FindBy(id = "EIM_DetailsNotificationDeletedEIM_DeletePermanentlyCurrentNotification1")
        public static WebElement button_DeletePerm;

        @FindBy(xpath = "//span[contains(@id,'NotificationsInbox')]")
        public static WebElement button_Inbox;

        @FindBy(xpath = "//span[contains(@id,'MarkUnread')]")
        public static WebElement button_MarkAsUnreasd;

        // img button
        @FindBy(xpath = "//img[contains(@alt,'My Notifications')]")
        public static WebElement imgbutton_My_Notification;

        // table
        @FindBy(xpath = "//td[contains(@class,'Notification')]/a")
        public static WebElement table_cell_NotificationText;

        @FindBy(xpath = "//td[contains(@class,'Status')]")
        public static WebElement table_cell_Status;

        // Delete
        @FindBy(xpath = "//*[@title=\"Deleted Items\"]")
        public static WebElement imgbutton_DeleteItems;

        public static By table_cell_NotificationText1 =
                By.xpath("//td[contains(@class,'Notification')]/a");

    }
