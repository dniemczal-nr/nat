package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class ManageSubscribersPage extends CommonNetRevealPage<ManageSubscribersPage> {

    @FindBy(id = "wqr_search_for_users_section__wqr_user_name_field")
    private WebElement userNameField;

    @FindBy(id = "wqr_search_for_users_section__USER_GROUP")
    private WebElement userGroupField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "wqr_candidate_queues_sectionwqr_queue_subscribe_button1_spanicon")
    private WebElement subscribeButton;

    @FindBy(id = "wqr_user_is_subscribed_sectionwqr_queue_unsubscribe_button1_spanicon")
    private WebElement unsubscribeButton;

    @FindBy(xpath = sSubscribedQueuesTableXpath)
    private WebElement subscribedQueuesTable;

    @FindBy(xpath = sCandidateQueuesTableXpath)
    private WebElement candidateQueuesTable;

    private static final String sSubscribedQueuesTableXpath = "//table[@id=\"wqr_user_is_subscribed_section_"
            + "listTable\"]//tbody";

    private static final String sCandidateQueuesTableXpath = "//table[@id=\"wqr_candidate_queues_section_listTable\"]//"
            + "tbody";

    public static ManageSubscribersPage initManageSubscribersPage() {
        return new ManageSubscribersPage().get();
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void searchForUser(String userName, String userGroup) {
        waits.waitForElementVisibility(userNameField);
        userNameField.sendKeys(userName);
        selectElementByVisibleText(userGroupField, userGroup);
        searchButton.click();
    }

    public void subscribeUserToQueue(String queueName) {
        waits.waitForElementVisibility(candidateQueuesTable);
        List<WebElement> tableRowsList = candidateQueuesTable.findElements(By.tagName("tr"));
        int rowNum = 2;
        int maxRowNum = candidateQueuesTable.findElements(By.xpath(sCandidateQueuesTableXpath + "//tr")).size();
        for (WebElement row : tableRowsList) {
            if (rowNum > maxRowNum++) {
                break;
            } else {
                if (driver.findElement(By.xpath(sCandidateQueuesTableXpath + "//tr[" + rowNum + "]//td[2]")).getText()
                        .equals(queueName)) {
                    driver.findElement(By.xpath(sCandidateQueuesTableXpath + "//tr[" + rowNum + "]//td[1]")).click();
                    subscribeButton.click();
                    break;
                } else {
                    rowNum++;
                }
            }
        }
    }

    public void unsubscribeUserToQueue(String queueName) {
        waits.waitForElementVisibility(subscribedQueuesTable);
        List<WebElement> tableRowsList = subscribedQueuesTable.findElements(By.tagName("tr"));
        int rowNum = 2;
        int maxRowNum = subscribedQueuesTable.findElements(By.xpath(sSubscribedQueuesTableXpath + "//tr")).size();
        for (WebElement row : tableRowsList) {
            if (rowNum > maxRowNum++) {
                break;
            } else {
                if (driver.findElement(By.xpath(sSubscribedQueuesTableXpath + "//tr[" + rowNum + "]//td[2]")).getText()
                        .equals(queueName)) {
                    driver.findElement(By.xpath(sSubscribedQueuesTableXpath + "//tr[" + rowNum + "]//td[1]")).click();
                    unsubscribeButton.click();
                    break;
                } else {
                    rowNum++;
                }
            }
        }
    }

    public boolean isQueueSubscribed(String queueName) {
        boolean isSubscribed = false;
        if (utils.isElementPresent(By.xpath(sSubscribedQueuesTableXpath + "//td[2]/a[contains(text(),\""
                + queueName + "\")]"))) {
            isSubscribed = true;
        }
        return isSubscribed;
    }

    public boolean isQueueInCandidateQueues(String queueName) {
        boolean isSubscribed = false;
        if (utils.isElementPresent(By.xpath(sCandidateQueuesTableXpath + "//td[2]/a[contains(text(),\""
                + queueName + "\")]"))) {
            isSubscribed = true;
        }
        return isSubscribed;
    }
}