package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.User;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

public class ManageSubscribersPage extends CommonNetRevealPage<ManageSubscribersPage> {

    @FindBy(id = "wqr_search_for_users_section__wqr_user_name_field")
    private WebElement userNameField;

    @FindBy(id = "wqr_search_for_users_section__USER_GROUP")
    private WebElement userGroupField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//span[contains(@id,'queue_subscribe')]")
    private WebElement subscribeButton;

    @FindBy(xpath = "//span[contains(@id,'queue_unsubscribe')]")
    private WebElement unsubscribeButton;

    @FindBy(xpath = sSubscribedQueuesTableXpath)
    private WebElement subscribedQueuesTable;

    @FindBy(xpath = sCandidateQueuesTableXpath)
    private WebElement candidateQueuesTable;

    @FindBy(id = "wqr_edit_subscription_priority_section__wqr_subscription_priority_field")
    private WebElement editPriorityInputField;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//div[@id = 'wqr_candidate_queues_section']//tr[contains(@id, 'HeaderRow')]")
    private WebElement candidateQueuesHeaderRow;

    @FindBy(xpath = "(//table[contains(@id, 'candidate_queues')]//td[contains(@class, 'queue_name')])[1]")
    private WebElement firstCandidateQueueHyperlink;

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

    public void searchForUsersCredentials(String firstName, String lastName) {
        waits.waitForElementToBeClickable(userNameField);
        String userCredentials = firstName + " " + lastName;
        userNameField.sendKeys(userCredentials);
        clickSearchButton();

        By xpath = By.xpath("//a[text() = '" + userCredentials + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void searchForUsersCredentials(String credentials) {
        waits.waitForElementToBeClickable(userNameField);
        userNameField.sendKeys(credentials);
        clickSearchButton();

        By xpath = By.xpath("//a[text() = '" + credentials + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    private void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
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
                    driver.findElement(By.xpath(sCandidateQueuesTableXpath + "//tr[" + rowNum + "]//td[1]//input"))
                            .click();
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
                    driver.findElement(By.xpath(sSubscribedQueuesTableXpath + "//tr[" + rowNum + "]//td[1]//input"))
                            .click();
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

    private void setPriority(String queueName, int number) {
        By xpath = By.xpath("//a[text() = '" + queueName + "']/ancestor::td/following-sibling::td/a");
        By priorityXpath = By.xpath("//a[text() = '" + queueName + "']"
                + "/ancestor::td/following-sibling::td[contains(@class, 'priority')]");
        WebElement priority = driver.findElement(priorityXpath);

        if (Integer.parseInt(priority.getText().trim()) != number) {
            waits.waitForElementToBeClickableAndClick(xpath);
            waits.waitForElementToBeClickable(editPriorityInputField);

            editPriorityInputField.clear();
            editPriorityInputField.sendKeys(Integer.toString(number));

            waits.waitForElementToBeClickableAndClick(saveButton);
        }
    }

    public List<String> getSubscriptions() {
        By xpath = By.xpath("//table[@id = 'wqr_user_is_subscribed_section_listTable']"
                + "//td[@class = 'cell_wqr_list_queue_name_field']/a");
        List<WebElement> listOfSubscribedQueues = driver.findElements(xpath);
        List<String> listOfStrings = new ArrayList<>();

        for (WebElement element : listOfSubscribedQueues) {
            listOfStrings.add(element.getText());
        }
        return listOfStrings;
    }

    public void setPriorities() {
        List<String> subscriptionsList = getSubscriptions();
        for (String subscription : subscriptionsList) {
            switch (subscription) {
                case "TF Real time Supervisor Queue":
                    setPriority(subscription, 1);
                    break;
                case "High-Risk AML Alerts":
                    setPriority(subscription, 2);
                    break;
                default:
                    break;
            }
        }
    }

    public List<String> getExpectedSubscriptions(String username) {
        return User.getQueuesList(username);
    }

    public Map<String, Integer> getQueuesAndPrioritiesMap() {
        List<String> queues = getSubscriptions();
        List<Integer> priorities = getPriorities();
        return IntStream.range(0, queues.size()).boxed()
                .collect(Collectors.toMap(queues::get, priorities::get));
    }

    private List<Integer> getPriorities() {
        By xpath = By.xpath("//td[@class = 'cell_wqr_list_queue_subscriber_priority_field']");
        List<Integer> priorities = new ArrayList<>();
        List<WebElement> prioritiesList = driver.findElements(xpath);
        for (WebElement element : prioritiesList) {
            priorities.add(Integer.parseInt(element.getText().trim()));
        }
        return priorities;
    }

    public Map<String, Integer> getExpectedQueuesAndPrioritiesMap(String username) {
        List<String> subscriptions = getExpectedSubscriptions(username);
        Map<String, Integer> queuesAndPriorities = new HashMap<>();
        switch (username) {
            case "example_user":
                for (String subscription : subscriptions) {
                    switch (subscription) {
                        case "TF Real time Supervisor Queue":
                            queuesAndPriorities.put(subscription, 1);
                            break;
                        case "High-Risk AML Alerts":
                            queuesAndPriorities.put(subscription, 2);
                            break;
                        default:
                            break;
                    }
                }
                break;
            default:
                break;
        }
        return queuesAndPriorities;
    }

    public void subscribeUserToQueues(String username) {
        List<String> queuesList = User.getQueuesList(username);

        for (String element : queuesList) {
            By firstRowXpath = By.xpath("(//table[contains(@id, 'queues')]/tbody/tr[1]"
                    + " | //table[contains(@id, 'subscribed')]/tbody/tr[1])[1]");
            waits.waitForElementVisibility(firstRowXpath);

            By xpath = By.xpath("//table[@id = 'wqr_candidate_queues_section_listTable']//a[contains(text(), '"
                    + element + "')]/ancestor::td/preceding-sibling::td/input");
            if (utils.isElementPresent(xpath)) {
                waits.waitForElementToBeClickableAndClick(xpath);
            }
        }
        waits.waitForElementToBeClickableAndClick(subscribeButton);
    }

    public void sortQueueNameColumnAscending() {
        waits.waitForElementVisibility(candidateQueuesHeaderRow);
        By queueNameDescendingOrder = By.xpath("//div[@id = 'wqr_candidate_queues_section']"
                + "//tr[contains(@id, 'HeaderRow')]//img[@alt = 'Descending']");
        By queueName = By.xpath("//a[text() = 'Queue Name']");
        if (utils.isElementPresent(queueNameDescendingOrder)) {
            waits.waitForElementToBeClickableAndClick(queueName);
        }
    }

    public void selectQueueToSubscribe(String queueName) {
        By notSubscribedCheckboxXpath = By.xpath("//table[@id = 'wqr_candidate_queues_section_listTable']//a[text() = '"
                + queueName + "']/parent::td/preceding-sibling::td");
        By subscribedQueueXpath = By.xpath("//table[@id = 'wqr_user_is_subscribed_section_listTable']//a[text() = '"
                + queueName + "']");
        if (!utils.isElementPresent(subscribedQueueXpath)) {
            waits.waitForElementToBeClickableAndClick(notSubscribedCheckboxXpath);
        }
    }

    public void clickFirstLinkFromMatchingUsersSection() {
        By xpath = By.xpath("(//tr[contains(@id, 'wqr_matching_users_section')]//a)[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void clickFirstLinkFromCandidateQueuesSection() {
        waits.waitForElementToBeClickableAndClick(firstCandidateQueueHyperlink);
    }

    public boolean doSubscribedOrCandidateQueuesContainHyperlinks() {
        waits.waitForElementVisibility(firstCandidateQueueHyperlink);
        By xpath = By.xpath("//table[contains(@id, 'candidate_queues')]//td[contains(@class, 'queue_name')]/a"
                + " | //table[contains(@id, 'subscribed')]//td[contains(@class, 'queue_name')]/a");
        return utils.isElementPresent(xpath);
    }

    public boolean isSubscribedQueuesSectionEmpty() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(unsubscribeButton);
        return utils.isElementPresent(By.xpath("//div[contains(@id,'subscribed')]//div[text()='no rows found']"));
    }

    public boolean isCandidateQueuesSectionEmpty() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(subscribeButton);
        return utils.isElementPresent(By.xpath("//div[contains(@id,'candidate')]//div[text()='no rows found']"));
    }
}