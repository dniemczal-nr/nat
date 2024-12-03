package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class NotificationPage {
	
	//text area
	public static By textarea_Notification_Message=By.name("NOTIFICATION");
	//input
	
	//button
	public static By button_Send=By.xpath("//span[text()='Send']");
	public static By button_DeleteCurrent=By.xpath("//span[contains(@id,'DeleteCurrentNotification')]");
    public static By button_DeletedItems=By.xpath("//span[contains(@id,'DeletedNotifications')]");
    public static By button_UnDeleteCurrent=By.xpath("//span[contains(@id,'UndeleteCurrentNotification')]");
	public static By button_DeletePerm=By.xpath("//*[@id='EIM_DetailsNotificationDeletedEIM_DeletePermanentlyCurrentNotification1']");

    public static By button_Inbox = By.xpath("//span[contains(@id,'NotificationsInbox')]");
    public static By button_MarkAsUnreasd = By.xpath("//span[contains(@id,'MarkUnread')]");

	//img button
	//public static By imgbutton_My_Notification=By.xpath("//*[contains(@title,'My Notifications')]");
	public static By imgbutton_My_Notification=By.xpath("//img[contains(@alt,'My Notifications')]"); //xpath modified by BAE
	//table
	public static By table_cell_NotificationText=By.xpath("//td[contains(@class,'Notification')]/a");
	public static By table_cell_Status=By.xpath("//td[contains(@class,'Status')]");
	//checkbox
	//link

	//Delete
	public static By imgbutton_DeleteItems=By.xpath("//*[@title=\"Deleted Items\"]");

	
	

}
