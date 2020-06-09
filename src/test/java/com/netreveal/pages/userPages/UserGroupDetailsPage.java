package com.netreveal.pages.userPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class UserGroupDetailsPage extends CommonNetRevealPage<UserGroupDetailsPage> {

    @FindBy(xpath = "//select[contains(@id, '_fromList')]")
    private WebElement groupMembersFromList;

    @FindBy(xpath = "//select[contains(@id, '_toList')]")
    private WebElement groupMembersOfList;

    @FindBy(xpath = "//input[@type='image' and contains(@src, 'right')]")
    private WebElement addUserToGroupArrow;

    @FindBy(xpath = "//span[contains(@id, 'Save')]")
    private WebElement saveButton;

    public static UserGroupDetailsPage initUserGroupDetailsPage() {
        return new UserGroupDetailsPage().get();
    }

    public void addUserToGroup(String userName) {
        waits.waitForElementVisibility(groupMembersFromList);
        utils.selectElementByVisibleText(groupMembersFromList, userName);
        addUserToGroupArrow.click();
        saveButton.click();
    }

    public List<String> getMembersOfGroup() {
        waits.waitForElementVisibility(groupMembersOfList);
        return groupMembersOfList.findElements(By.tagName("option")).stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }
}
