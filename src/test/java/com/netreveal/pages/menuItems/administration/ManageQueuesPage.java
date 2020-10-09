package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.queueSize;
import static com.netreveal.support.ScenarioDataContainer.Property.subscribersAmount;

public class ManageQueuesPage extends CommonNetRevealPage<ManageQueuesPage> {

    @FindBy(xpath = "//select[contains(@id, \"ORGANIZATION_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//select[contains(@name, 'ENTITY')]")
    private WebElement entityDropdown;

    @FindBy(xpath = "//input[@name = 'QUEUE_NAME']")
    private WebElement queueNameField;

    @FindBy(xpath = "//tr[contains(@id, 'list')]")
    private List<WebElement> listOfMatches;

    @FindBy(xpath = "//table[contains(@id, 'match_queues')]"
            + "//tr[not(contains(@id, 'Limiter')) and not(contains(@id, 'HeaderRow'))]")
    private WebElement firstRow;

    @FindBy(xpath = "//span[contains(@class, 'queue_size_pop')]")
    private WebElement queueSizeInsidePopup;

    @FindBy(xpath = "(//tr//a[contains(@id, 'popup')])[1]")
    private WebElement queueSizePopupButton;

    @FindBy(xpath = "//button[text() = 'Close']")
    private WebElement closeQueueSizePopupButton;

    @FindBy(xpath = "//td[contains(@class, 'queue_subscribers')]")
    private WebElement amountOfSubscribers;

    @FindBy(xpath = "//table[contains(@id, 'match_queues')]//td[contains(@class, 'queue_name')]/a")
    private WebElement matchingQueuesWithHyperlinks;

    public static ManageQueuesPage initManageQueuesPage() {
        return new ManageQueuesPage().get();
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void selectOptionFromEntityDropdown(String option) {
        waits.waitForElementToBeClickable(entityDropdown);
        utils.selectElementByVisibleText(entityDropdown, option);
    }

    public void enterTextInQueueNameField(String text) {
        waits.waitForElementToBeClickable(queueNameField);
        utils.fillTextField(queueNameField, text);
    }

    public List<String> getListOfMatchingQueues() {
        waits.waitForElementVisibility(firstRow);
        return listOfMatches.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public int getSizeOfFirstMatchingQueue() {
        waits.waitForElementVisibility(queueSizeInsidePopup);
        return Integer.parseInt(queueSizeInsidePopup.getText());
    }

    public void clickOnQueueSizeHyperlinkForFirstMatch() {
        waits.waitForElementToBeClickableAndClick(queueSizePopupButton);
    }

    public void saveFirstQueueSize() {
        waits.waitForElementVisibility(queueSizeInsidePopup);
        ScenarioDataContainer.getInstance().putValue(queueSize, queueSizeInsidePopup.getText());
        waits.waitForElementToBeClickableAndClick(closeQueueSizePopupButton);
    }

    public void closeQueueSizePopup() {
        waits.waitForElementToBeClickableAndClick(closeQueueSizePopupButton);
    }

    public void saveAmountOfSubscribers() {
        waits.waitForElementVisibility(amountOfSubscribers);
        ScenarioDataContainer.getInstance().putValue(subscribersAmount, amountOfSubscribers.getText());
    }

    public int getAmountOfSubscribersForFirstMatchingQueue() {
        waits.waitForElementVisibility(amountOfSubscribers);
        return Integer.parseInt(amountOfSubscribers.getText());
    }

    public boolean areMatchingQueuesContainHyperlinks() {
        waits.waitForElementVisibility(firstRow);
        return utils.isElementPresent(matchingQueuesWithHyperlinks);
    }
}
