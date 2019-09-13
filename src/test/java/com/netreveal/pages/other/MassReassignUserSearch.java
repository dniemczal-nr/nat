package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class MassReassignUserSearch extends CommonNetRevealPage<MassReassignUserSearch> {
    public static MassReassignUserSearch initMassReassignUserSearch() {
        return new MassReassignUserSearch().get();
    }

    @FindBy(id = "F_EIM_searchEIMUser__GROUP_ID")
    private WebElement groupUserDropdown;

    @FindBy(id = "F_EIM_searchEIMUser__F_EIM_searchEIMUser_userName")
    private WebElement nameTextArea;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[@id=\"F_EIM_AssignUserResults_listTable\"]/tbody")
    private WebElement matchingUsersTable;

    public void provideNameAndUserGroup(String userName, String userGroup) {
        waits.waitForElementVisibility(groupUserDropdown);
        new Select(groupUserDropdown).selectByVisibleText(userGroup);
        waits.waitForElementVisibility(nameTextArea);
        nameTextArea.sendKeys(userName);
    }

    public void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectUser(String userName) {
        waits.waitForElementVisibility(matchingUsersTable);
        waits.waitForElementToBeClickableAndClick(matchingUsersTable.findElement(
                By.xpath("//a[contains(text(),'" + userName + "')]")));
    }
}
