package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.User;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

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

    public String isActionSuccessPresent() {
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
        moveGroupsToMemberOfColumnAndSave(userGroups);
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
}
