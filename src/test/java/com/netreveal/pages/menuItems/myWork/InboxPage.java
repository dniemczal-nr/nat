package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

import static com.netreveal.support.Utils.getMapsFromTable;

public class InboxPage extends CommonNetRevealPage<InboxPage> {

    @FindBy(xpath = "//table[contains(@id, 'Notification')]//tbody")
    private WebElement notificationTable;

    public static InboxPage initInboxPage() {
        return new InboxPage().get();
    }

    public List<Map<String, String>> getCommonRowsInInbox(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(notificationTable);
        List<Map<String, String>> table = getMapsFromTable(notificationTable,
                notificationTable.findElement(By.xpath("//tr[contains(@id, 'Header')]")));
        return utils.getCommonRowsFromTwoMapLists(table, expected);
    }
}
