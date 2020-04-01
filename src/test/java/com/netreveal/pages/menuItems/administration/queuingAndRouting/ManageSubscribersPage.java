package com.netreveal.pages.menuItems.administration.queuingAndRouting;

import com.netreveal.glue.AdministrationStepDefs;
import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.User;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;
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
        if (!User.getUsersWithoutQueues().contains(username)) {
            List<String> queuesList = User.getQueuesList(username);

            for (String element : queuesList) {
                By xpath = By.xpath("//table[@id = 'wqr_candidate_queues_section_listTable']//span[text() = '"
                        + element + "']/ancestor::td/preceding-sibling::td/label");
                waits.waitForElementToBeClickableAndClick(xpath);
            }
            waits.waitForElementToBeClickableAndClick(subscribeButton);

        } else {
            Logger logger;
            logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("Skipped. User " + username + " is not supposed to be subscribed to any queues.");
        }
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
        By xpath = By.xpath("//a[text() = '" + queueName + "']/parent::td/following-sibling::td/a");

        waits.waitForElementToBeClickableAndClick(xpath);
        waits.waitForElementToBeClickable(editPriorityInputField);

        editPriorityInputField.clear();
        editPriorityInputField.sendKeys(Integer.toString(number));

        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public List<String> getPriorities() {
        By xpath = By.xpath("//td[@class = 'cell_wqr_list_queue_subscriber_priority_field']");
        List<String> priorities = new ArrayList<>();
        List<WebElement> prioritiesList = driver.findElements(xpath);
        for (WebElement element : prioritiesList) {
            priorities.add(element.getText().trim());
        }
        return priorities;
    }

    public <K, V> Map<K, V> getQueuesAndPrioritiesMap(List<K> queues, List<V> priorities) {
        return IntStream.range(0, queues.size()).boxed()
                .collect(Collectors.toMap(queues::get, priorities::get));
    }

    public <K, V> Map<K, V> getExpectedQueuesAndPrioritiesMap(List<K> expectedQueues, List<V> expectedPriorities) {
        return IntStream.range(0, expectedQueues.size()).boxed()
                .collect(Collectors.toMap(expectedQueues::get, expectedPriorities::get));
    }
}
