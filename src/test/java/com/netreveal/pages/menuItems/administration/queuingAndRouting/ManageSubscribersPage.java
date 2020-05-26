package com.netreveal.pages.menuItems.administration.queuingAndRouting;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.User;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

public class ManageSubscribersPage extends CommonNetRevealPage<ManageSubscribersPage> {
    public static ManageSubscribersPage initManageSubscribersPage() {
        return new ManageSubscribersPage().get();
    }

    @FindBy(id = "wqr_search_for_users_section__wqr_user_name_field")
    private WebElement userNameField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "wqr_candidate_queues_sectionwqr_queue_subscribe_button1_spanicon")
    private WebElement subscribeButton;

    @FindBy(id = "wqr_edit_subscription_priority_section__wqr_subscription_priority_field")
    private WebElement editPriorityInputField;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    public void searchForUser(String firstName, String lastName) {
        waits.waitForElementToBeClickable(userNameField);
        String userCredentials = firstName + " " + lastName;
        userNameField.sendKeys(userCredentials);
        clickSearchButton();

        By xpath = By.xpath("//table[@id = 'wqr_matching_users_section_listTable']"
                + "//span[text() = '" + userCredentials + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    private void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void subscribeUserToQueues(String username) {
        List<String> queuesList = User.getQueuesList(username);

        for (String element : queuesList) {
            By firstRowXpath = By.xpath("(//table[contains(@id, 'queues')]/tbody/tr[1]"
                    + " | //table[contains(@id, 'subscribed')]/tbody/tr[1])[1]");
            waits.waitForElementVisibility(firstRowXpath);

            By xpath = By.xpath("//table[@id = 'wqr_candidate_queues_section_listTable']//span[contains(text(), '"
                    + element + "')]/ancestor::td/preceding-sibling::td/label");
            if (utils.isElementPresent(xpath)) {
                waits.waitForElementToBeClickableAndClick(xpath);
            }
        }
        waits.waitForElementToBeClickableAndClick(subscribeButton);
    }

    public List<String> getSubscriptions() {
        By xpath = By.xpath("//table[@id = 'wqr_user_is_subscribed_section_listTable']"
                + "//td[@class = 'cell_wqr_list_queue_name_field']/a/span");
        List<WebElement> listOfSubscribedQueues = driver.findElements(xpath);
        List<String> listOfStrings = new ArrayList<>();

        for (WebElement element : listOfSubscribedQueues) {
            listOfStrings.add(element.getText());
        }
        return listOfStrings;
    }

    public List<String> getExpectedSubscriptions(String username) {
        return User.getQueuesList(username);
    }

    private void setPriority(String queueName, int number) {
        By xpath = By.xpath("//span[text() = '" + queueName + "']/ancestor::td/following-sibling::td/a");
        By priorityXpath = By.xpath("//span[text() = '" + queueName + "']"
                + "/ancestor::td/following-sibling::td[contains(@class, 'priority')]/span");
        WebElement priority = driver.findElement(priorityXpath);

        if (Integer.parseInt(priority.getText()) != number) {
            waits.waitForElementToBeClickableAndClick(xpath);
            waits.waitForElementToBeClickable(editPriorityInputField);

            editPriorityInputField.clear();
            editPriorityInputField.sendKeys(Integer.toString(number));

            waits.waitForElementToBeClickableAndClick(saveButton);
        }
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

    public Map<String, Integer> getQueuesAndPrioritiesMap() {
        List<String> queues = getSubscriptions();
        List<Integer> priorities = getPriorities();
        return IntStream.range(0, queues.size()).boxed()
                .collect(Collectors.toMap(queues::get, priorities::get));
    }

    public Map<String, Integer> getExpectedQueuesAndPrioritiesMap(String username) {
        List<String> subscriptions = getExpectedSubscriptions(username);
        Map<String, Integer> queuesAndPriorities = new HashMap<>();
        switch (username) {
            case "test_cdd_investigator_AT":
                for (String subscription : subscriptions) {
                    switch (subscription) {
                        case "AXA GC CDD Investigators France":
                            queuesAndPriorities.put(subscription, 1);
                            break;
                        case "AXA GC CDD Investigators Indonesia":
                            queuesAndPriorities.put(subscription, 2);
                            break;
                        case "AXA GC CDD Investigators Italy":
                            queuesAndPriorities.put(subscription, 3);
                            break;
                        case "AXA GC CDD Investigators Spain":
                            queuesAndPriorities.put(subscription, 4);
                            break;
                        case "AXA GC ODD Investigators France":
                            queuesAndPriorities.put(subscription, 5);
                            break;
                        case "AXA GC ODD Investigators Indonesia":
                            queuesAndPriorities.put(subscription, 6);
                            break;
                        case "AXA GC ODD Investigators Italy":
                            queuesAndPriorities.put(subscription, 7);
                            break;
                        case "AXA GC ODD Investigators Spain":
                            queuesAndPriorities.put(subscription, 8);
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

    public void setPriorities() {
        List<String> subscriptionsList = getSubscriptions();
        for (String subscription : subscriptionsList) {
            switch (subscription) {
                case "AXA GC CDD Investigators France":
                    setPriority(subscription, 1);
                    break;
                case "AXA GC CDD Investigators Indonesia":
                    setPriority(subscription, 2);
                    break;
                case "AXA GC CDD Investigators Italy":
                    setPriority(subscription, 3);
                    break;
                case "AXA GC CDD Investigators Spain":
                    setPriority(subscription, 4);
                    break;
                case "AXA GC ODD Investigators France":
                    setPriority(subscription, 5);
                    break;
                case "AXA GC ODD Investigators Indonesia":
                    setPriority(subscription, 6);
                    break;
                case "AXA GC ODD Investigators Italy":
                    setPriority(subscription, 7);
                    break;
                case "AXA GC ODD Investigators Spain":
                    setPriority(subscription, 8);
                    break;
                default:
                    break;
            }
        }
    }
}
