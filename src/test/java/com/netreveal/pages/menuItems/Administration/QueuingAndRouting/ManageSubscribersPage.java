package com.netreveal.pages.menuItems.Administration.QueuingAndRouting;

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
                + "//a[text() = '" + userCredentials + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    private void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void subscribeUserToQueues(String username) {
        User user = new User();
        if (!username.equals("qatestuser_AT") && !username.equals("test_coe_supervisor_l2_AT")
                && !username.equals("test_entity_alert_supervisor_AT")) {
            List<String> queuesList = user.getUserQueues();

            for (String element : queuesList) {
                By xpath = By.xpath("//table[@id = 'wqr_candidate_queues_section_listTable']"
                        + "//a[text() = '" + element + "']/parent::td/preceding-sibling::td/input");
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
                + "//td[@class = 'cell_wqr_list_queue_name_field']/a");
        List<WebElement> listOfSubscribedQueues = driver.findElements(xpath);
        List<String> listOfStrings = new ArrayList<>();

        for (WebElement element : listOfSubscribedQueues) {
            listOfStrings.add(element.getText());
        }
        return listOfStrings;
    }

    public List<String> getExpectedSubscriptions(String username) {
        User user = new User();
        return user.getUserQueues();
    }

    public void setPriorityForSubscribedQueues() {
        for (String queueName : getSubscriptions()) {
            switch (queueName) {
                case "AXA GC WLM Sanctions Alert Analyst L1 Spain":
                case "AXA GC WLM Sanctions Investigator L2 Spain":
                    setPriority(queueName, 1);
                    break;
                case "AXA GC WLM Sanctions Alert Analyst L1 Italy":
                case "AXA GC WLM Sanctions Investigator L2 Italy":
                    setPriority(queueName, 2);
                    break;
                case "AXA GC WLM Sanctions Alert Analyst L1 AXA France (excl. CLP)":
                case "AXA GC WLM Sanctions Investigator L2 AXA France (excl. CLP)":
                    setPriority(queueName, 3);
                    break;
                case "AXA GC WLM PEP Alert Analyst L1 Spain":
                case "AXA GC WLM PEP Investigator L2 Spain":
                    setPriority(queueName, 4);
                    break;
                case "AXA GC WLM PEP Alert Analyst L1 Italy":
                case "AXA GC WLM PEP Investigator L2 Italy":
                    setPriority(queueName, 5);
                    break;
                case "AXA GC WLM PEP Alert Analyst L1 AXA France (excl. CLP)":
                case "AXA GC WLM PEP Investigator L2 AXA France (excl. CLP)":
                    setPriority(queueName, 6);
                    break;
                case "AXA GC WLM Other Alert Analyst L1 Spain":
                case "AXA GC WLM Other Investigator L2 Spain":
                    setPriority(queueName, 7);
                    break;
                case "AXA GC WLM Other Alert Analyst L1 Italy":
                case "AXA GC WLM Other Investigator L2 Italy":
                    setPriority(queueName, 8);
                    break;
                case "AXA GC WLM Other Alert Analyst L1 AXA France (excl. CLP)":
                case "AXA GC WLM Other Investigator L2 AXA France (excl. CLP)":
                    setPriority(queueName, 9);
                    break;
                default:
                    break;
            }
        }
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

    public List<String> getExpectedPriorities(String username) {
        return User.getExpectedPriorities(username);
    }
}
