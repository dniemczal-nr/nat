package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.User;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

public class UserDetailsPage extends CommonNetRevealPage<UserDetailsPage> {
    public static UserDetailsPage initUserDetailPage() {
        return new UserDetailsPage().get();
    }

    @FindBy(xpath = "//div[contains(text(), 'Action')]")
    private WebElement statusOfAction;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "base_UserDetailGroups__fromListField")
    private WebElement allGroupsList;

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),'ab-icon ab-icon-next')]")
    private WebElement moveToRightButton;

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),'ab-icon ab-icon-previous')]")
    private WebElement moveToLeftButton;

    public String getStatusOfAction() {
        utils.isElementPresent(statusOfAction);
        return statusOfAction.getAttribute("class");
    }

    public void goToTab(String tabName) {
        By xpath = By.xpath("//ul[contains(concat(' ',normalize-space(@class),' '),'tabs multipleTabs')]"
                + "//a[text() = '" + tabName + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void assignGroupsToUser(String username) {
        List<String> userGroups = User.getGroupsList(username);
        unassignAllGroups();
        moveGroupsToMemberOfColumnAndSave(userGroups);
    }

    private void unassignAllGroups() {
        waits.waitForElementVisibility(By.xpath("(//select[@name = 'LIST_FROM']/option)[1] |"
                + "(//select[@name = 'LIST_TO']/option)[1]"));

        By xpath = By.xpath("//select[@name = 'LIST_TO']/option");
        List<WebElement> assignedGroups = driver.findElements(xpath);

        List<String> listOfGroups = new ArrayList<>();
        assignedGroups.forEach(webElement -> listOfGroups.add(webElement.getText()));

        Actions action = new Actions(driver);
        action.keyDown(Keys.LEFT_CONTROL);
        for (String element : listOfGroups) {
            By groupXpath = By.xpath(
                    "//select[@name = 'LIST_TO']/option[text() = '" + element + "']");
            waits.waitForElementToBeClickableAndClick(groupXpath);
        }
        action.keyUp(Keys.LEFT_CONTROL);

        waits.waitForElementToBeClickableAndClick(moveToLeftButton);
    }

    private void moveGroupsToMemberOfColumnAndSave(List<String> listOfStrings) {
        Actions action = new Actions(driver);

        action.keyDown(Keys.LEFT_CONTROL);
        for (String element : listOfStrings) {
            By xpath = By.xpath(
                    "//select[@id = 'base_UserDetailGroups__fromListField']/option[text() = '" + element + "']");
            waits.waitForElementToBeClickableAndClick(xpath);
        }
        action.keyUp(Keys.LEFT_CONTROL);

        waits.waitForElementToBeClickableAndClick(moveToRightButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public String getLoginErrorMessage() {
        By xpath = By.xpath("//span[contains(@class, 'validationError')]");
        WebElement loginError = driver.findElement(xpath);
        return loginError.getText();
    }
}
