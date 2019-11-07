package com.netreveal.pages.menuItems.MyWork.MyNotifications;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class InboxPage extends CommonNetRevealPage<InboxPage> {
    public static InboxPage initInboxPage() {
        return new InboxPage().get();
    }

    @FindBy(id = "hrefEIM_ListNotificationMyNotifNotificationsInbox__EIM_FirstLineOfNotification_WA__0")
    private WebElement firstNotificationLink;

    @FindBy(id = "EIM_DetailsNotificationtab")
    private WebElement currentNotificationTab;

    @FindBy(id = "EIM_DetailsNotificationLinkedCasestab")
    private WebElement linkedToCasesTab;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_Notification \"]")
    private WebElement currentNotificationText;

    @FindBy(xpath = "//table[@id=\"EIM_DetailsNotificationLinkedCases_interactiveListTable\"]/tbody")
    private WebElement linkedCasesTable;

    public void selectFirstNotification() {
        waits.waitForElementToBeClickableAndClick(firstNotificationLink);
    }

    public String getCurrentNotification() {
        waits.waitForElementToBeClickableAndClick(currentNotificationTab);
        waits.waitForElementVisibility(currentNotificationText);
        return currentNotificationText.getText();
    }

    public boolean isNotificationCorrect(String notification) {
        return getCurrentNotification().equals(notification);
    }

    //todo, universalization of the method for more/less than 5 cases
    public boolean isAssignedCasesAreCorrect(ArrayList<String> listToCompare) {
        waits.waitForElementToBeClickableAndClick(linkedToCasesTab);
        waits.waitForElementVisibility(linkedCasesTable);
        List<WebElement> caseNameWebElementsList = linkedCasesTable.findElements(
                By.xpath("//td[@class=\"CASE_NAME sorting_1\"]"));
        ArrayList<String> caseNameList = new ArrayList<>();
        for (int i = 0; i < 5; i++) {
            caseNameList.add(caseNameWebElementsList.get(i).getText());
        }
        Collections.sort(caseNameList);
        Collections.sort(listToCompare);
        return listToCompare.equals(caseNameList);
    }
}
