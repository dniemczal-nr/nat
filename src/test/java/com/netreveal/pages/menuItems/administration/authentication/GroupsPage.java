package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.GroupToRoleMapping;
import org.assertj.core.api.SoftAssertions;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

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

    public boolean doesGroupExistOnPage(String groupName) {
        waits.waitForProcessingToFinish(processingTable);
        String xpath = "//td[contains(@class,'NAME')]//a[ contains(text(),'" + groupName + "')]";
        return utils.isElementPresent(By.xpath(xpath));
    }

    public String logProblemWithGroup(String groupName) {
        logger.warn("{}", "!!! --- PROBLEM -> There is a problem with group: " + groupName + " --- !!!");
        return "!!! --- PROBLEM -> There is a problem with group: " + groupName + " --- !!!";
    }

    public String logSuccessfulGroupSearch(String groupName) {
        logger.info("SUCCESS -> Group '" + groupName + "' EXISTS and IS ENABLED");
        return "SUCCESS -> Group '" + groupName + "' EXISTS and IS ENABLED";
    }

    public void selectTabInGroupDetails(String tabName) {
        waits.waitForElementToBeClickableAndClick(
                driver.findElement(By.xpath("//a[@data-toggle='tab' and text()='" + tabName + "']"))
        );
    }

    public List<GroupToRoleMapping> getActualGroupToRoleMappings() {
        waits.waitForElementVisibility(groupsTableBody);

        List<GroupToRoleMapping> mappings = new ArrayList<>();
        List<WebElement> rows = groupsTableBody.findElements(By.tagName("tr"));

        for (WebElement row : rows) {
            String role = row.findElement(By.xpath(".//td[contains(@class, 'ROLE_NAME')]")).getText().trim();
            String domain = row.findElement(By.xpath(".//td[contains(@class, 'DOMAIN_NAME')]")).getText().trim();
            String organizationUnit = row.findElement(By.xpath(".//td[contains(@class, 'ORG_NAME')]")).getText().trim();
            mappings.add(new GroupToRoleMapping(role, domain, organizationUnit));
        }
        return mappings;
    }

    public void validateGroupPresenceAndEnablement(List<String> groupNames) {
        SoftAssertions softAssertions = new SoftAssertions();
        for (String group : groupNames) {
            searchGroupWithName(group);
            softAssertions.assertThat(doesGroupExistOnPage(group)).as("Group does not exist: " + group).isTrue();
            selectGroupWithName(group);
            boolean isDisableButtonPresent = utils.isElementPresent(disableButton);
            softAssertions.assertThat(isDisableButtonPresent).as("Following group is expected to be enabled, but is disabled: " + group).isTrue();
            clickBackButton();
        }
        softAssertions.assertAll();
    }
}
