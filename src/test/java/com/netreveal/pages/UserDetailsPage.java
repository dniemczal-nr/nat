package com.netreveal.pages;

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

    @FindBy(css = "input[alt='Move option to the right select list']")
    private WebElement moveToRightButton;

    public String isActionSuccessPresent() {
        utils.isElementPresent(statusOfAction);
        return statusOfAction.getAttribute("class");
    }

    public void goToTab(String tabName) {
        By xpath = By.xpath("//ul[contains(concat(' ',normalize-space(@class),' '),'tabs multipleTabs')]"
                + "//a[text() = '" + tabName + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void assignGroupsToUser(String userLogin) {
        List<String> userGroups = new ArrayList<>();

        switch (userLogin) {
            case "qatestuserX":
                break;
            case "test_coe_analystX7":
                //TODO: move the group names to different class
                userGroups.add("A");
                userGroups.add("AAM Report Group");
                break;
            default:
                break;
        }
        moveGroupsToMemberOfColumnAndSave(userGroups);
    }

    private void moveGroupsToMemberOfColumnAndSave(List<String> listOfStrings) {
        Actions action = new Actions(driver);

        action.keyDown(Keys.LEFT_CONTROL);
        for (String element : listOfStrings) {
            By xpath = By.xpath(
                    "//select[@id = 'base_UserDetailGroups__fromListField']/option[text() = '" + element + "']");
            driver.findElement(xpath).click();
        }
        action.keyUp(Keys.LEFT_CONTROL);

        waits.waitForElementToBeClickableAndClick(moveToRightButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
