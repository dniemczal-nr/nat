package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;


public class GroupsPage extends CommonNetRevealPage<GroupsPage> {
    @FindBy(xpath = "//table[contains(@id, 'interactiveListTable')]")
    private WebElement groupsTable;

    @FindBy(xpath = "//table[contains(@id, 'interactiveListTable')]//tbody")
    private WebElement groupsTableBody;

    @FindBy(xpath = "//input[contains(@id, 'GroupName')]")
    private WebElement groupNameTextbox;

    @FindBy(xpath = "//table[contains(@id, 'interactiveListTable')]/tbody/tr[1]/td[contains(@class, 'NAME')]/a")
    private WebElement firstGroupNameOnGroupsList;

    @FindBy(xpath = "//span[text()='Disable']")
    private WebElement disableButton;

    public static GroupsPage initGroupsPage() {
        return new GroupsPage().get();
    }

    public WebElement getDisableButton() {
        return disableButton;
    }

    public void selectFirstGroupFromGroupsList() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(firstGroupNameOnGroupsList);
    }

    public void selectGroupWithName(String groupName) {
        groupsTable.findElement(By.xpath("//td[contains(@class, 'NAME')]/a[text()='" + groupName
                + "']")).click();
    }

    public void waitForDisableButtonToBeClickable() {
        waits.waitForElementToBeClickable(disableButton);
    }

    public void searchGroupWithName(String groupName) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickable(groupNameTextbox);
        groupNameTextbox.clear();
        utils.fillTextField(groupNameTextbox, groupName);
        utils.waitForTableProcessingToFinish();
    }

    public List<String> getListOfNamesOfAvailableGroups() {
        waits.waitForElementVisibility(groupsTable);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(groupsTableBody);
        return groupsTable.findElements(By.xpath(".//tr/td[contains(@class,'NAME')]/a"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public boolean doesGroupExistOnPage(String groupName) {
        waits.waitForProcessingToFinish(processingTable);
        String xpath = "//td[contains(@class,'NAME')]//a[ contains(text(),'" + groupName + "')]";
        return utils.isElementPresent(By.xpath(xpath));
    }

    public String logProblemWithGroup(String groupName, Exception e) {
        String problemDescription = "!!! --- PROBLEM -> There is a problem with group: " + groupName + " --- !!!\n"
                + "Error Message: " + e.getMessage();
        logger.warn("{}", problemDescription);
        return problemDescription;
    }

    public String logSuccessfulGroupSearch(String groupName) {
        String successDescription = "SUCCESS -> Group '" + groupName + "' EXISTS and IS ENABLED";
        logger.info(successDescription);
        return successDescription;
    }

    public void goToUserGroupExpectForDisableButtonAndBack(String groupName) {
        searchGroupWithName(groupName);
        selectGroupWithName(groupName);
        waitForDisableButtonToBeClickable();
        clickBackButton();
    }
}
